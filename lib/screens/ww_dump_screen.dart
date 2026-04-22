import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class WWDumpScreen extends StatefulWidget {
  const WWDumpScreen({super.key});

  @override
  State<WWDumpScreen> createState() => _WWDumpScreenState();
}

class _WWDumpScreenState extends State<WWDumpScreen> {
  String? selectedSlot;
  final TextEditingController addressController = TextEditingController();
  String? editingDocId;

  final List<String> timeSlots = [
    "8:00 AM - 10:00 AM",
    "10:00 AM - 12:00 PM",
    "12:00 PM - 2:00 PM",
    "2:00 PM - 4:00 PM",
    "4:00 PM - 6:00 PM",
    "6:00 PM - 8:00 PM",
  ];

  void confirmSchedule() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    if (selectedSlot == null || addressController.text.isEmpty) return;

    final data = {
      "userId": user.uid,
      "userName": user.email!.split('@')[0],
      "wasteType": "Wet Waste",
      "timeSlot": selectedSlot,
      "address": addressController.text,
      "status": "Pending",
      "createdAt": Timestamp.now(),
    };

    if (editingDocId != null) {
      await FirebaseFirestore.instance
          .collection("dump_requests")
          .doc(editingDocId)
          .update(data);
    } else {
      await FirebaseFirestore.instance.collection("dump_requests").add(data);
    }

    setState(() {
      selectedSlot = null;
      addressController.clear();
      editingDocId = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wet Waste Dump Schedule"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                  border: OutlineInputBorder(), hintText: "Enter address"),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: timeSlots.map((slot) {
                  return RadioListTile(
                    title: Text(slot),
                    value: slot,
                    groupValue: selectedSlot,
                    onChanged: (val) => setState(() => selectedSlot = val),
                  );
                }).toList(),
              ),
            ),
            ElevatedButton(
              onPressed: confirmSchedule,
              child: const Text("Confirm"),
            ),
            const Divider(),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection("dump_requests")
                    .orderBy("createdAt", descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const CircularProgressIndicator();
                  }

                  final docs = snapshot.data!.docs.where((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return data["userId"] == user!.uid &&
                        data["wasteType"] == "Wet Waste";
                  }).toList();

                  if (docs.isEmpty) {
                    return const Text("No schedules");
                  }

                  return ListView(
                    children: docs.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;

                      return ListTile(
                        title: const Text("Wet Waste"),
                        subtitle:
                            Text("${data["timeSlot"]}\n${data["address"]}"),
                      );
                    }).toList(),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
