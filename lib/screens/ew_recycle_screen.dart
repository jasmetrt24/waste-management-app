import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EWRecycleScreen extends StatelessWidget {
  const EWRecycleScreen({super.key});

  final List<Map<String, String>> recyclingCenters = const [
    {
      "name": "E-Waste Collection Hub",
      "phone": "+919555112233",
      "area": "Nerul"
    },
    {
      "name": "Electronic Recycling Center",
      "phone": "+919666223344",
      "area": "Ghansoli"
    },
    {
      "name": "Urban E-Waste Facility",
      "phone": "+919777334455",
      "area": "Vashi"
    },
    {"name": "Eco E-Waste Hub", "phone": "+919888445566", "area": "Airoli"},
  ];

  Future<void> makeCall(String phone) async {
    final Uri url = Uri.parse("tel:$phone");
    if (await canLaunchUrl(url)) await launchUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E-Waste Centers")),
      body: ListView.builder(
        itemCount: recyclingCenters.length,
        itemBuilder: (context, index) {
          final center = recyclingCenters[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.electrical_services,
                  color: Colors.orange, size: 30),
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
