import 'package:flutter/material.dart';
import 'waste_detail_page.dart';

class CollectorContactInfoPage extends StatelessWidget {
  const CollectorContactInfoPage({super.key});

  Widget wasteTile(
      BuildContext context, String title, IconData icon, Color color) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),

        // IMPORTANT PART
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WasteDetailPage(wasteType: title),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Collector Contact Info"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          wasteTile(
            context,
            "Dry Waste",
            Icons.delete,
            Colors.blue,
          ),
          wasteTile(
            context,
            "Wet Waste",
            Icons.eco,
            Colors.green,
          ),
          wasteTile(
            context,
            "Medical Waste",
            Icons.local_hospital,
            Colors.red,
          ),
          wasteTile(
            context,
            "E-Waste",
            Icons.devices,
            Colors.orange,
          ),
          wasteTile(
            context,
            "Hazardous Waste",
            Icons.warning,
            Colors.purple,
          ),
          wasteTile(
            context,
            "Sanitary Waste",
            Icons.health_and_safety,
            Colors.pink,
          ),
        ],
      ),
    );
  }
}
