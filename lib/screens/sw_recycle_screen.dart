import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SWRecycleScreen extends StatelessWidget {
  const SWRecycleScreen({super.key});

  final List<Map<String, String>> recyclingCenters = const [
    {"name": "Clean Sanitary Hub", "phone": "+919111223344", "area": "Nerul"},
    {
      "name": "Hygiene Waste Collection",
      "phone": "+919222334455",
      "area": "Ghansoli"
    },
    {
      "name": "Sanitary Waste Solutions",
      "phone": "+919333445566",
      "area": "Vashi"
    },
    {
      "name": "Urban Hygiene Center",
      "phone": "+919444556677",
      "area": "Airoli"
    },
  ];

  Future<void> makeCall(String phone) async {
    final Uri url = Uri.parse("tel:$phone");
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sanitary Waste Centers")),
      body: ListView.builder(
        itemCount: recyclingCenters.length,
        itemBuilder: (context, index) {
          final center = recyclingCenters[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.delete, color: Colors.pink, size: 30),
              title: Text(center["name"]!,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(center["phone"]!),
                  const SizedBox(height: 4),
                  Text(center["area"]!,
                      style: const TextStyle(color: Colors.grey)),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.call, color: Colors.blue),
                onPressed: () => makeCall(center["phone"]!),
              ),
            ),
          );
        },
      ),
    );
  }
}
