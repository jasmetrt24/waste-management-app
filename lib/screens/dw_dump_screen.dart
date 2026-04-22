import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DWDumpScreen extends StatefulWidget {
  const DWDumpScreen({super.key});

  @override
  State<DWDumpScreen> createState() => _DWDumpScreenState();
}

class _DWDumpScreenState extends State<DWDumpScreen> {
  String? selectedSlot;
  final TextEditingController addressController = TextEditingController();

  final List<String> timeSlots = [
    "8:00 AM - 10:00 AM",
    "10:00 AM - 12:00 PM",
    "12:00 PM - 2:00 PM",
    "2:00 PM - 4:00 PM",
    "4:00 PM - 6:00 PM",
    "6:00 PM - 8:00 PM",
  ];

  String? editingDocId;

  void confirmSchedule() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    if (selectedSlot == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Select time slot")),
      );
      return;
    }

    if (addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter address")),
      );
      return;
    }

    final data = {
      "userId": currentUser.uid,
      "userName": currentUser.email!.split('@')[0],
      "wasteType": "Dry Waste",
      "timeSlot": selectedSlot,
      "address": addressController.text.trim(),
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
    final currentUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dry Waste Dump Schedule"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Address
            const Text("Enter Address",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter your address",
              ),
            ),

            const SizedBox(height: 20),

            // Time slots
            const Text("Select Time Slot",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            Expanded(
              child: ListView.builder(
                itemCount: timeSlots.length,
                itemBuilder: (context, index) {
                  return RadioListTile(
                    title: Text(timeSlots[index]),
                    value: timeSlots[index],
                    groupValue: selectedSlot,
                    onChanged: (val) => setState(() => selectedSlot = val),
                  );
                },
              ),
            ),

            ElevatedButton(
              onPressed: confirmSchedule,
              child: Text(editingDocId != null
                  ? "Update Schedule"
                  : "Confirm Schedule"),
            ),

            const Divider(),

            const Text("My Scheduled Dumps",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            // 🔥 FIXED STREAM (no filter issue)
            Expanded(
              child: currentUser == null
                  ? const Center(child: Text("Login required"))
                  : StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection("dump_requests")
                          .orderBy("createdAt", descending: true)
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const CircularProgressIndicator();
                        }

                        final allDocs = snapshot.data!.docs;

                        // 🔥 Filter locally (NO EMPTY BUG)
                        final userDocs = allDocs.where((doc) {
                          final data = doc.data() as Map<String, dynamic>;
                          return data["userId"] == currentUser.uid &&
                              data["wasteType"] ==
                                  "Dry Waste"; // 🔹 Only Dry Waste
                        }).toList();

                        if (userDocs.isEmpty) {
                          return const Center(child: Text("No schedules yet"));
                        }

                        return ListView(
                          children: userDocs.map((doc) {
                            final data = doc.data() as Map<String, dynamic>;

                            final status = data["status"] ?? "Pending";

                            // 🎨 Status color
                            Color statusColor;
                            switch (status) {
                              case "Accepted":
                                statusColor = Colors.green;
                                break;
                              case "Rejected":
                                statusColor = Colors.red;
                                break;
                              default:
                                statusColor = Colors.orange;
                            }

                            return Card(
                              child: ListTile(
                                title: Text(data["wasteType"] ?? "Dry Waste"),
                                subtitle: Text(
                                  "Time: ${data["timeSlot"] ?? "N/A"}\n"
                                  "Address: ${data["address"] ?? "N/A"}",
                                ),

                                // 🎨 Status Chip
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Chip(
                                      label: Text(status),
                                      backgroundColor:
                                          statusColor.withOpacity(0.2),
                                      labelStyle: TextStyle(color: statusColor),
                                    ),

                                    // ✏️ Edit
                                    IconButton(
                                      icon: const Icon(Icons.edit,
                                          color: Colors.blue),
                                      onPressed: () {
                                        setState(() {
                                          selectedSlot = data["timeSlot"];
                                          addressController.text =
                                              data["address"] ?? "";
                                          editingDocId = doc.id;
                                        });
                                      },
                                    ),

                                    // 🗑 Delete
                                    IconButton(
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red),
                                      onPressed: () async {
                                        await FirebaseFirestore.instance
                                            .collection("dump_requests")
                                            .doc(doc.id)
                                            .delete();
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
