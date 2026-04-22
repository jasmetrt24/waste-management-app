import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final schedulesStream =
        FirebaseFirestore.instance.collection('schedules').snapshots();

    return Scaffold(
      appBar: AppBar(
          title: const Text("Garbage Schedule"), backgroundColor: Colors.green),
      body: StreamBuilder<QuerySnapshot>(
        stream: schedulesStream,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No schedules available"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data["location"] ?? "",
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text("Day: ${data["day"] ?? ""}"),
                      Text("Waste: ${data["waste"] ?? ""}"),
                      Text("Time: ${data["time"] ?? ""}"),
                      Text("Vehicle: ${data["vehicle"] ?? ""}"),
                      Text("Driver: ${data["driver"] ?? ""}"),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
