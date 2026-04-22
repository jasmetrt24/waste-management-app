import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MWRecycleScreen extends StatelessWidget {
  const MWRecycleScreen({super.key});

  final List<Map<String, String>> recyclingCenters = const [
    {"name": "Medical Waste Hub", "phone": "+919999001122", "area": "Nerul"},
    {
      "name": "HealthCare Waste Collection",
      "phone": "+919888112233",
      "area": "Ghansoli"
    },
    {
      "name": "Bio-Medical Waste Center",
      "phone": "+919777223344",
      "area": "Vashi"
    },
    {
      "name": "Urban Medical Waste Facility",
      "phone": "+919666334455",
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
      appBar: AppBar(title: const Text("Medical Waste Centers")),
      body: ListView.builder(
        itemCount: recyclingCenters.length,
        itemBuilder: (context, index) {
          final center = recyclingCenters[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.medical_services,
                  color: Colors.red, size: 30),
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
