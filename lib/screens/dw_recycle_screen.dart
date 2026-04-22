import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DWRecycleScreen extends StatelessWidget {
  const DWRecycleScreen({super.key});

  final List<Map<String, String>> recyclingCenters = const [
    {"name": "Dry Waste Hub", "phone": "+919555667788", "area": "Nerul"},
    {
      "name": "Eco Dry Waste Center",
      "phone": "+919666778899",
      "area": "Ghansoli"
    },
    {"name": "Recycling Point", "phone": "+919777889900", "area": "Vashi"},
    {
      "name": "Urban Dry Waste Facility",
      "phone": "+919888990011",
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
      appBar: AppBar(title: const Text("Dry Waste Centers")),
      body: ListView.builder(
        itemCount: recyclingCenters.length,
        itemBuilder: (context, index) {
          final center = recyclingCenters[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading:
                  const Icon(Icons.delete_sweep, color: Colors.brown, size: 30),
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
