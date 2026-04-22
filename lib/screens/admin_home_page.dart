import 'package:flutter/material.dart';
import 'garbage_dump_schedule_page.dart';
import 'collector_contact_info_page.dart';
import 'request_handle_page.dart';
import 'complaint_page.dart';
import 'garbage_vehicle_tracking_page.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  Widget dashboardButton(
    BuildContext context,
    String title,
    IconData icon,
    Widget page,
  ) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: ListTile(
        leading: Icon(icon, size: 30, color: Colors.green),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          dashboardButton(
            context,
            "Garbage Dump Schedule",
            Icons.schedule,
            const GarbageDumpSchedulePage(),
          ),
          dashboardButton(
            context,
            "Garbage Vehicle Tracking",
            Icons.local_shipping,
            GarbageVehicleTrackingPage(),
          ),
          dashboardButton(
            context,
            "Collector Contact Info",
            Icons.delete,
            const CollectorContactInfoPage(),
          ),
          dashboardButton(
            context,
            "Request Handle",
            Icons.assignment,
            const RequestHandlePage(),
          ),
          dashboardButton(
            context,
            "Complaint",
            Icons.report_problem,
            const ComplaintPage(),
          ),
        ],
      ),
    );
  }
}
