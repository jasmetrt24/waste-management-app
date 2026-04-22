import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TestFirestorePage extends StatefulWidget {
  const TestFirestorePage({super.key});

  @override
  State<TestFirestorePage> createState() => _TestFirestorePageState();
}

class _TestFirestorePageState extends State<TestFirestorePage> {
  bool _isUpdating = false;
  String _message = '';

  Future<void> updateLocation() async {
    setState(() {
      _isUpdating = true;
      _message = '';
    });

    try {
      await FirebaseFirestore.instance
          .collection('vehicle_location')
          .doc('vehicle_1')
          .set({
        'lat': 12.9716,
        'lng': 77.5946,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      setState(() {
        _message = 'Location updated successfully!';
      });
    } catch (e) {
      setState(() {
        _message = 'Failed to update location: $e';
      });
    } finally {
      setState(() {
        _isUpdating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Firestore Update'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: _isUpdating ? null : updateLocation,
                child: _isUpdating
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Update Vehicle Location'),
              ),
              const SizedBox(height: 20),
              Text(
                _message,
                style: TextStyle(
                  color:
                      _message.startsWith('Failed') ? Colors.red : Colors.green,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
