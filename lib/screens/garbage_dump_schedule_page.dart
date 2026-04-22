import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GarbageDumpSchedulePage extends StatefulWidget {
  const GarbageDumpSchedulePage({super.key});

  @override
  State<GarbageDumpSchedulePage> createState() =>
      _GarbageDumpSchedulePageState();
}

class _GarbageDumpSchedulePageState extends State<GarbageDumpSchedulePage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final TextEditingController locationController = TextEditingController();
  final TextEditingController dayController = TextEditingController();
  final TextEditingController wasteController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController vehicleController = TextEditingController();
  final TextEditingController driverController = TextEditingController();

  void addSchedule() async {
    if (locationController.text.isEmpty ||
        dayController.text.isEmpty ||
        wasteController.text.isEmpty ||
        timeController.text.isEmpty ||
        vehicleController.text.isEmpty ||
        driverController.text.isEmpty) {
      return;
    }

    await _firestore.collection('schedules').add({
      "location": locationController.text,
      "day": dayController.text,
      "waste": wasteController.text,
      "time": timeController.text,
      "vehicle": vehicleController.text,
      "driver": driverController.text,
    });

    // Clear inputs
    locationController.clear();
    dayController.clear();
    wasteController.clear();
    timeController.clear();
    vehicleController.clear();
    driverController.clear();
  }

  void deleteSchedule(String docId) async {
    await _firestore.collection('schedules').doc(docId).delete();
  }

  void showDeleteDialog(String docId) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Schedule"),
          content: const Text("Are you sure you want to delete this schedule?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                deleteSchedule(docId);
                Navigator.pop(context);
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Admin Schedule"), backgroundColor: Colors.green),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore.collection('schedules').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              final docId = docs[index].id;

              return GestureDetector(
                onTap: () => showDeleteDialog(docId),
                child: Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data["location"] ?? "",
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        Text("Day: ${data["day"] ?? ""}"),
                        Text("Waste: ${data["waste"] ?? ""}"),
                        Text("Time: ${data["time"] ?? ""}"),
                        Text("Vehicle: ${data["vehicle"] ?? ""}"),
                        Text("Driver: ${data["driver"] ?? ""}"),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show a dialog to add schedule
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text("Add Schedule"),
                content: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextField(
                          controller: locationController,
                          decoration:
                              const InputDecoration(labelText: "Location")),
                      TextField(
                          controller: dayController,
                          decoration: const InputDecoration(labelText: "Day")),
                      TextField(
                          controller: wasteController,
                          decoration:
                              const InputDecoration(labelText: "Waste")),
                      TextField(
                          controller: timeController,
                          decoration: const InputDecoration(labelText: "Time")),
                      TextField(
                          controller: vehicleController,
                          decoration:
                              const InputDecoration(labelText: "Vehicle")),
                      TextField(
                          controller: driverController,
                          decoration:
                              const InputDecoration(labelText: "Driver")),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel")),
                  TextButton(
                    onPressed: () {
                      addSchedule();
                      Navigator.pop(context);
                    },
                    child: const Text("Add"),
                  ),
                ],
              );
            },
          );
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}
