import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'schedule_screen.dart';
import 'segregation_screen.dart';
import 'complaint_screen.dart';
import 'user_vehicle_tracking_page.dart'; // <-- Added this import

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get current logged-in user
    final currentUser = FirebaseAuth.instance.currentUser;
    final displayName = currentUser != null
        ? currentUser.email!.split('@')[0] // Take part before '@'
        : "User";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Waste Management App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            // Welcome user dynamically
            Text(
              "Welcome, $displayName!",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Garbage Dump Schedule card
            buildCard(
              context,
              title: "Garbage Dump Schedule",
              subtitle:
                  "Scheduled by Garbage Collection Authority.\nNext Pickup: 4 May, 8:00 AM",
              icon: Icons.calendar_today,
              color: Colors.blue.shade100,
              page: const ScheduleScreen(),
            ),

            // Garbage Vehicle Tracking card
            buildCard(
              context,
              title: "Garbage Vehicle Tracking",
              subtitle: "Track live location of garbage vehicle.",
              icon: Icons.local_shipping,
              color: Colors.green.shade100,
              page: const UserVehicleTrackingPage(
                  truckId: 'TRUCK001'), // <-- Changed here
            ),
            // Waste Segregation Guide card
            buildCard(
              context,
              title: "Waste Segregation Guide",
              subtitle: "Learn dry, wet, e-waste and medical waste disposal.",
              icon: Icons.recycling,
              color: Colors.orange.shade100,
              page: const SegregationScreen(),
            ),

            // Complaint Section card
            buildCard(
              context,
              title: "Complaint Section",
              subtitle: "Report issues via chat or helpline.",
              icon: Icons.support_agent,
              color: Colors.red.shade100,
              page: const ComplaintScreen(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.location_on), label: "Track"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Guide"),
          BottomNavigationBarItem(icon: Icon(Icons.report), label: "Report"),
        ],
      ),
    );
  }

  // Helper to build each card
  Widget buildCard(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      required Widget page}) {
    return Card(
      color: color,
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: Icon(icon, size: 35),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        onTap: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => page));
        },
      ),
    );
  }
}
