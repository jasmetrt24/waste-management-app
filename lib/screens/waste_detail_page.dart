import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class WasteDetailPage extends StatelessWidget {
  final String wasteType;

  const WasteDetailPage({super.key, required this.wasteType});

  // Function to make phone call
  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      throw 'Could not launch $phoneUri';
    }
  }

  List<Map<String, String>> getContacts() {
    switch (wasteType) {
      case "Dry Waste":
        return [
          {"name": "Ramesh Kumar", "phone": "9876543210"},
          {"name": "Suresh Patel", "phone": "9123456780"},
        ];

      case "Wet Waste":
        return [
          {"name": "Anita Sharma", "phone": "9876501234"},
          {"name": "Rahul Singh", "phone": "9012345678"},
        ];

      case "Medical Waste":
        return [
          {"name": "Medical Waste Hub", "phone": "9888776655"},
          {"name": "HealthCare Center", "phone": "9776655443"},
        ];

      case "E-Waste":
        return [
          {"name": "Green Tech Recycling", "phone": "9001122334"},
        ];

      case "Hazardous Waste":
        return [
          {"name": "HazSafe Disposal", "phone": "9009988776"},
        ];

      case "Sanitary Waste":
        return [
          {"name": "CleanCare Services", "phone": "9887766554"},
        ];

      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final contacts = getContacts();

    return Scaffold(
      appBar: AppBar(
        title: Text("$wasteType Contacts"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final person = contacts[index];

          return Card(
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.person, color: Colors.green),
              title: Text(person["name"]!),
              subtitle: Text("Phone: ${person["phone"]}"),

              // Updated call button
              trailing: IconButton(
                icon: const Icon(Icons.call, color: Colors.green),
                onPressed: () {
                  makePhoneCall(person["phone"]!);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
