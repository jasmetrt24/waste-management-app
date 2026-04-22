import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ComplaintPage extends StatelessWidget {
  const ComplaintPage({super.key});

  // Update complaint status
  void resolveComplaint(String id) async {
    await FirebaseFirestore.instance.collection("complaints").doc(id).update({
      "status": "Resolved",
      "resolvedTime": Timestamp.now(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complaint Section"),
        backgroundColor: Colors.green,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("complaints")
            .orderBy("time", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final complaints = snapshot.data!.docs;

          if (complaints.isEmpty) {
            return const Center(
              child: Text("No complaints found"),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: complaints.length,
            itemBuilder: (context, index) {
              final complaint = complaints[index];
              final status = complaint["status"];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Icon(
                    status == "Resolved"
                        ? Icons.check_circle
                        : Icons.report_problem,
                    color: status == "Resolved" ? Colors.green : Colors.red,
                  ),
                  title: Text(
                    complaint["name"] ?? "User",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "Issue: ${complaint["issue"]}\nStatus: $status",
                  ),

                  // Resolve Button
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          status == "Resolved" ? Colors.grey : Colors.green,
                    ),
                    onPressed: status == "Resolved"
                        ? null
                        : () {
                            resolveComplaint(complaint.id);
                          },
                    child: Text(
                      status == "Resolved" ? "Resolved" : "Resolve",
                    ),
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
