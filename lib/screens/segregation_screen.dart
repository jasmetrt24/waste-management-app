import 'package:flutter/material.dart';
import 'waste_detail_screen.dart';
import 'ww_dump_screen.dart';
import 'ww_recycle_screen.dart';
import 'ew_dump_screen.dart';
import 'ew_recycle_screen.dart';
import 'dw_dump_screen.dart';
import 'dw_recycle_screen.dart';
import 'sw_dump_screen.dart';
import 'sw_recycle_screen.dart';
import 'mw_dump_screen.dart';
import 'mw_recycle_screen.dart';

class SegregationScreen extends StatelessWidget {
  const SegregationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Waste Segregation"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "♻️ What Is Waste Segregation?",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Waste segregation means dividing the waste into different categories like dry and wet.\n\n",
              style: TextStyle(fontSize: 16),
            ),
            Center(
              child: Image.asset(
                'assets/image/waste_seg.png',
                height: 220,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                "Figure 1: Waste Segregation Categories and Bin Colors",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "🌍 Why Should I Segregate My Waste?",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Waste segregation is important because it protects our environment and keeps our surroundings clean and healthy.\n\n",
              style: TextStyle(fontSize: 16),
            ),
            Center(
              child: Image.asset(
                'assets/image/WSimp.jpeg',
                height: 300,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                "Figure 2: Importance of Waste Segregation",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "📂 Waste Categories",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            buildCategoryTile(
              context,
              "🟢 Wet Waste",
              wetWasteContent,
              () => WWRecycleScreen(),
              () => WWDumpScreen(),
            ),
            buildCategoryTile(
              context,
              "🔵 Dry Waste",
              dryWasteContent,
              () => DWRecycleScreen(),
              () => DWDumpScreen(),
            ),
            buildCategoryTile(
              context,
              "🔌 E-Waste",
              eWasteContent,
              () => EWRecycleScreen(),
              () => EWDumpScreen(),
            ),
            buildCategoryTile(
              context,
              "🩸 Sanitary Waste",
              sanitaryContent,
              () => SWRecycleScreen(),
              () => SWDumpScreen(),
            ),
            buildCategoryTile(
              context,
              "🏥 Medical Waste",
              medicalContent,
              () => MWRecycleScreen(),
              () => MWDumpScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCategoryTile(
    BuildContext context,
    String title,
    String content,
    Widget Function() recycleScreenBuilder,
    Widget Function() dumpScreenBuilder,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WasteDetailScreen(
                title: title,
                content: content,
                recycleScreenBuilder: recycleScreenBuilder,
                dumpScreenBuilder: dumpScreenBuilder,
              ),
            ),
          );
        },
      ),
    );
  }

  final String wetWasteContent =
      "Wet waste is organic, biodegradable material, primarily kitchen scraps like vegetable peels, leftovers, tea bags, and garden waste, which decays rapidly.\n\n"
      "It should be disposed of in green bins for composting or bio-methanation to create nutrient-rich manure and biogas, minimizing landfill odors and methane emissions.\n\n"
      "Examples:\n"
      "• Vegetable & fruit peels\n"
      "• Leftover food\n"
      "• Tea leaves\n"
      "• Egg shells\n"
      "• Flowers & garden waste.\n\n"
      "Recyclable: YES ✅\n"
      "Can be converted into compost or biogas.\n"
      "Bin Color: Green";

  final String dryWasteContent = "Dry waste does not decompose easily.\n\n"
      "Examples:\n"
      "• Paper & newspapers\n"
      "• Plastic bottles\n"
      "• Glass bottles\n"
      "• Metal cans\n\n"
      "Recyclable: YES ✅\n"
      "Bin Color: Blue";

  final String eWasteContent = "E-Waste includes electronic items.\n\n"
      "Examples:\n"
      "• Mobile phones\n"
      "• Chargers\n"
      "• Batteries\n"
      "• Laptops\n\n"
      "Recyclable: YES ✅ (Authorized centers only)\n"
      "Do NOT throw in normal dustbin.";

  final String sanitaryContent =
      "Sanitary waste includes personal hygiene products.\n\n"
      "Examples:\n"
      "• Sanitary pads\n"
      "• Diapers\n"
      "• Tampons\n\n"
      "Recyclable: NO ❌\n"
      "Dispose separately (Usually Red bin).";

  final String medicalContent =
      "Medical waste is generated during treatment.\n\n"
      "Examples:\n"
      "• Syringes\n"
      "• Needles\n"
      "• Expired medicines\n"
      "• Gloves & masks\n\n"
      "Recyclable: Mostly NO ❌\n"
      "Disposed in Yellow bin (Hospitals).";
}
