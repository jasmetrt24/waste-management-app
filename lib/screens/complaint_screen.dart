import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'chatbot_screen.dart';
import 'complaint_form_page.dart';
import 'user_complaint_status.dart';

class ComplaintScreen extends StatelessWidget {
  const ComplaintScreen({super.key});

  // Method to make a phone call
  Future<void> makeCall(String phone) async {
    final Uri url = Uri.parse("tel:$phone");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      // Optional: Show error if unable to launch
      throw 'Could not launch $phone';
    }
  }

  @override
  Widget build(BuildContext context) {
    const helplineNumber = "1800000111"; // No dashes in dial string

    return Scaffold(
      appBar: AppBar(title: const Text("Complaint Section")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChatbotScreen(),
                  ),
                );
              },
              child: const Text("Chat with Support"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                makeCall(helplineNumber); // Launch dialer
              },
              child: const Text("Call Helpline: 1800-000-111"),
            ),
            const SizedBox(height: 20),
            // 🔹 Complaint Form Card
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.description, color: Colors.orange),
                title: const Text("Complaint Form"),
                subtitle: const Text("Submit detailed complaint"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ComplaintFormPage(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            // 🔹 View My Complaints Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UserComplaintStatus(),
                  ),
                );
              },
              child: const Text("View My Complaints"),
            ),
          ],
        ),
      ),
    );
  }
}
