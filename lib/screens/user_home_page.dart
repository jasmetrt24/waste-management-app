import 'package:flutter/material.dart';
import 'package:wastem_app/screens/user_vehicle_tracking_page.dart';
import 'schedule_screen.dart';
import 'segregation_screen.dart';
import 'complaint_screen.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Waste Management App"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "Welcome, User!",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Garbage Dump Schedule
            buildCard(
              context,
              title: "Garbage Dump Schedule",
              subtitle: "Scheduled by Authority\nNext Pickup: 4 May, 8:00 AM",
              icon: Icons.calendar_today,
              color: Colors.blue.shade100,
              page: const ScheduleScreen(),
            ),

            // Vehicle Tracking
            buildCard(
              context,
              title: "Garbage Vehicle Tracking",
              subtitle: "Track live location of garbage vehicle",
              icon: Icons.local_shipping,
              color: Colors.green.shade100,
              page: UserVehicleTrackingPage(truckId: 'TRUCK001'),
            ),

            // Waste Segregation Guide
            buildCard(
              context,
              title: "Waste Segregation Guide",
              subtitle: "Learn dry, wet, e-waste & medical waste disposal",
              icon: Icons.recycling,
              color: Colors.orange.shade100,
              page: const SegregationScreen(),
            ),

            // Complaint Section
            buildCard(
              context,
              title: "Complaint Section",
              subtitle: "Report issues via chat or helpline",
              icon: Icons.support_agent,
              color: Colors.red.shade100,
              page: const ComplaintScreen(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "Track",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Guide",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.report),
            label: "Report",
          ),
        ],
      ),
    );
  }

  Widget buildCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget page,
  }) {
    return Card(
      color: color,
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: Icon(icon, size: 35),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}
