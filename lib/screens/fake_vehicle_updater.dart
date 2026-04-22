import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';

class FakeVehicleUpdater {
  static Timer? _timer;

  /// Route points (your exact path — unchanged)
  static final Map<String, List<Map<String, double>>> routes = {
    "TRUCK001": [
      {"lat": 19.041833, "lng": 73.0269065},
      {"lat": 19.044500, "lng": 73.024500},
      {"lat": 19.045000, "lng": 73.025000},
      {"lat": 19.0441867, "lng": 73.023933},
    ],
    "TRUCK002": [
      {"lat": 19.0415329, "lng": 73.0246591},
      {"lat": 19.045821, "lng": 73.024488},
      {"lat": 19.045242, "lng": 73.024160},
      {"lat": 19.0417743, "lng": 73.0237267},
    ],
  };

  static final Map<String, int> currentIndex = {
    "TRUCK001": 0,
    "TRUCK002": 0,
  };

  static final Map<String, double> progress = {
    "TRUCK001": 0.0,
    "TRUCK002": 0.0,
  };

  static final Map<String, bool> waiting = {
    "TRUCK001": false,
    "TRUCK002": false,
  };

  /// 🔥 Direction control
  static final Map<String, bool> isForward = {
    "TRUCK001": true,
    "TRUCK002": true,
  };

  // 🔁 Firestore control listener
  static void startListening() {
    FirebaseFirestore.instance
        .collection('control')
        .doc('truck_movement')
        .snapshots()
        .listen((doc) {
      bool isMoving = doc.data()?['isMoving'] ?? false;

      if (isMoving) {
        _startMovement();
      } else {
        _stopMovement();
      }
    });
  }

  // ▶️ Start movement
  static void _startMovement() {
    if (_timer != null) return;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      for (var truckId in routes.keys) {
        if (waiting[truckId] == true) continue;

        int index = currentIndex[truckId]!;
        double prog = progress[truckId]!;
        bool forward = isForward[truckId]!;

        // Determine next index based on direction
        int nextIndex = forward ? index + 1 : index - 1;

        // Safety check
        if (nextIndex < 0 || nextIndex >= routes[truckId]!.length) continue;

        var start = routes[truckId]![index];
        var end = routes[truckId]![nextIndex];

        // 🔥 Smooth interpolation
        double lat = start["lat"]! + (end["lat"]! - start["lat"]!) * prog;
        double lng = start["lng"]! + (end["lng"]! - start["lng"]!) * prog;

        await FirebaseFirestore.instance
            .collection('trucks')
            .doc(truckId)
            .update({
          'lat': lat,
          'lng': lng,
        });

        prog += 0.05;

        if (prog >= 1) {
          prog = 0;
          currentIndex[truckId] = nextIndex;

          // 🚧 Reached destination
          if (forward && currentIndex[truckId] == routes[truckId]!.length - 1) {
            waiting[truckId] = true;

            Timer(const Duration(seconds: 10), () {
              isForward[truckId] = false; // reverse
              waiting[truckId] = false;
            });
          }

          // 🚧 Reached source again
          else if (!forward && currentIndex[truckId] == 0) {
            waiting[truckId] = true;

            Timer(const Duration(seconds: 10), () {
              isForward[truckId] = true; // forward again
              waiting[truckId] = false;
            });
          }
        }

        progress[truckId] = prog;
      }
    });

    print("▶️ Forward ↔ Reverse looping started");
  }

  // 🛑 Stop movement
  static void _stopMovement() {
    _timer?.cancel();
    _timer = null;
    print("🛑 Movement stopped");
  }
}
