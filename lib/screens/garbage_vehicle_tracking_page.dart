import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'fake_vehicle_updater.dart';

class GarbageVehicleTrackingPage extends StatefulWidget {
  const GarbageVehicleTrackingPage({super.key});

  @override
  State<GarbageVehicleTrackingPage> createState() =>
      _GarbageVehicleTrackingPageState();
}

class _GarbageVehicleTrackingPageState
    extends State<GarbageVehicleTrackingPage> {
  @override
  void initState() {
    super.initState();

    FirebaseFirestore.instance
        .collection('control')
        .doc('truck_movement')
        .set({'isMoving': false}, SetOptions(merge: true));

    FakeVehicleUpdater.startListening();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin - All Trucks")),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream:
                  FirebaseFirestore.instance.collection('trucks').snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                Set<Marker> markers = {};
                Set<Polyline> polylines = {};

                for (var doc in snapshot.data!.docs) {
                  final data = doc.data() as Map<String, dynamic>;

                  if (!data.containsKey('lat') || !data.containsKey('lng')) {
                    continue;
                  }

                  final LatLng truckPos = LatLng(
                    (data['lat'] as num).toDouble(),
                    (data['lng'] as num).toDouble(),
                  );

                  /// 🚚 Truck marker
                  markers.add(
                    Marker(
                      markerId: MarkerId(doc.id),
                      position: truckPos,
                      infoWindow: InfoWindow(
                        title: data['truckId'] ?? doc.id,
                        snippet:
                            "${data['driver'] ?? ''} | ${data['contact'] ?? ''}",
                      ),
                    ),
                  );

                  /// 🗺️ Full route path
                  if (FakeVehicleUpdater.routes.containsKey(doc.id)) {
                    final routePoints = FakeVehicleUpdater.routes[doc.id]!;

                    List<LatLng> polyPoints = routePoints.map((p) {
                      return LatLng(
                        (p['lat'] as num).toDouble(),
                        (p['lng'] as num).toDouble(),
                      );
                    }).toList();

                    polylines.add(
                      Polyline(
                        polylineId: PolylineId(doc.id),
                        color: Colors.blue,
                        width: 5,
                        points: polyPoints,
                      ),
                    );
                  }
                }

                return GoogleMap(
                  initialCameraPosition: const CameraPosition(
                    target: LatLng(19.043, 73.024),
                    zoom: 14,
                  ),
                  markers: markers,
                  polylines: polylines,
                );
              },
            ),
          ),

          /// ▶️ Start / Stop Button
          Padding(
            padding: const EdgeInsets.all(12),
            child: StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('control')
                  .doc('truck_movement')
                  .snapshots(),
              builder: (context, snapshot) {
                bool isMoving =
                    (snapshot.data?.data() as Map?)?['isMoving'] ?? false;

                return ElevatedButton(
                  onPressed: () async {
                    await FirebaseFirestore.instance
                        .collection('control')
                        .doc('truck_movement')
                        .set({'isMoving': !isMoving}, SetOptions(merge: true));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isMoving ? Colors.red : Colors.green,
                  ),
                  child: Text(isMoving ? "STOP Trucks" : "START Trucks"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
