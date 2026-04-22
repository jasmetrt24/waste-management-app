import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RequestHandlePage extends StatelessWidget {
  const RequestHandlePage({super.key});

  /// Accept a dump request
  void acceptRequest(String docId) {
    FirebaseFirestore.instance.collection("dump_requests").doc(docId).update({
      "status": "Accepted",
      "acceptedAt": Timestamp.now(),
    });
  }

  /// Firestore stream: admin sees all requests
  Stream<QuerySnapshot> getRequestsStream() {
    return FirebaseFirestore.instance
        .collection("dump_requests")
        // Use orderBy with nullsLast to show docs even if createdAt missing
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Dump Requests"),
        backgroundColor: Colors.green,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: getRequestsStream(),
        builder: (context, snapshot) {
          // Error handling
          if (snapshot.hasError) {
            return Center(
              child: Text("Error: ${snapshot.error}"),
            );
          }

          // Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final requests = snapshot.data?.docs ?? [];

          if (requests.isEmpty) {
            return const Center(child: Text("No dump requests found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final request = requests[index];
              final data = request.data() as Map<String, dynamic>;

              // Safe extraction of fields
              final String userName = data["userName"] ??
                  (data["email"] != null
                      ? data["email"].split("@")[0]
                      : "User");
              final String timeSlot = data["timeSlot"] ?? "Not selected";
              final String wasteType = data["wasteType"] ?? "Dry Waste";
              final String status = data["status"] ?? "Pending";
              final String address = data["address"] ?? "Not set";

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.person, color: Colors.green),
                  title: Text(userName),
                  subtitle: Text(
                    "Address: $address\n"
                    "Waste Type: $wasteType\n"
                    "Time Slot: $timeSlot\n"
                    "Status: $status",
                  ),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          status == "Accepted" ? Colors.grey : Colors.green,
                    ),
                    onPressed: status == "Accepted"
                        ? null
                        : () {
                            acceptRequest(request.id);
                          },
                    child: Text(status == "Accepted" ? "Accepted" : "Accept"),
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
