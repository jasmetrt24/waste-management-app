import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserComplaintStatus extends StatelessWidget {
  const UserComplaintStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Complaints"),
        backgroundColor: Colors.green,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("complaints")
            // Remove this filter if name is dynamic or unknown
            //.where("name", isEqualTo: "User")
            .orderBy("time", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No complaints submitted yet"));
          }

          final complaints = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: complaints.length,
            itemBuilder: (context, index) {
              final complaint = complaints[index];

              return Card(
                child: ListTile(
                  title: Text(complaint["issue"] ?? "No issue description"),
                  subtitle: Text("Status: ${complaint["status"] ?? "Pending"}"),
                  trailing: complaint["status"] == "Resolved"
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.pending, color: Colors.orange),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
