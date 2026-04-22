import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class WWRecycleScreen extends StatelessWidget {
  const WWRecycleScreen({super.key});

  // Recycling centers with specific Navi Mumbai stations
  final List<Map<String, String>> recyclingCenters = const [
    {
      "name": "Green Earth Compost Center",
      "phone": "+919876543210",
      "area": "Nerul"
    },
    {
      "name": "Eco Organic Recycling Hub",
      "phone": "+919123456789",
      "area": "Ghansoli"
    },
    {
      "name": "Nature Compost Facility",
      "phone": "+918888777666",
      "area": "Vashi"
    },
    {
      "name": "Urban Wet Waste Recycling Plant",
      "phone": "+917654321098",
      "area": "Airoli"
    },
  ];

  Future<void> makeCall(String phone) async {
    final Uri url = Uri.parse("tel:$phone");

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wet Waste Recycling Centers"),
      ),
      body: ListView.builder(
        itemCount: recyclingCenters.length,
        itemBuilder: (context, index) {
          final center = recyclingCenters[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(
                Icons.recycling,
                color: Colors.green,
                size: 30,
              ),
              title: Text(
                center["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(center["phone"]!),
                  const SizedBox(height: 4),
                  Text(
                    center["area"]!,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.call, color: Colors.blue),
                onPressed: () {
                  makeCall(center["phone"]!);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
