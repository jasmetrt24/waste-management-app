import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:wastem_app/screens/garbage_vehicle_tracking_page.dart';
import 'firebase_options.dart';

// Screens
import 'screens/splash_screen.dart';
import 'screens/user_vehicle_tracking_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase (common for both codes)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const WasteManagementApp());
}

class WasteManagementApp extends StatelessWidget {
  const WasteManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Waste Management App',

      theme: ThemeData(
        primarySwatch: Colors.green,
      ),

      // Start with Splash Screen (from Code 2)
      home: const SplashScreen(),

      // Routes (combined)
      routes: {
        // User tracking page
        '/vehicleTracking': (context) =>
            UserVehicleTrackingPage(truckId: 'TRUCK001'),

        // Admin tracking page (from Code 1)
        '/adminTracking': (context) => GarbageVehicleTrackingPage(),
      },
    );
  }
}
