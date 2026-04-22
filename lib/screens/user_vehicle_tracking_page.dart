import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'fake_vehicle_updater.dart';

class UserVehicleTrackingPage extends StatefulWidget {
  final String truckId;
  const UserVehicleTrackingPage({super.key, required this.truckId});

  @override
  State<UserVehicleTrackingPage> createState() =>
      _UserVehicleTrackingPageState();
}

class _UserVehicleTrackingPageState extends State<UserVehicleTrackingPage> {
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    FakeVehicleUpdater.startListening();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Track Truck ${widget.truckId}")),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('trucks')
            .doc(widget.truckId)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.data!.exists) {
            return const Center(child: Text("Truck not found"));
          }

          var data = snapshot.data!.data() as Map<String, dynamic>;

          if (!data.containsKey('lat') || !data.containsKey('lng')) {
            return const Center(child: Text("Location not available"));
          }

          final LatLng truckPos = LatLng(
            (data['lat'] as num).toDouble(),
            (data['lng'] as num).toDouble(),
          );

          /// 🗺️ Route path
          Set<Polyline> polylines = {};

          if (FakeVehicleUpdater.routes.containsKey(widget.truckId)) {
            final routePoints = FakeVehicleUpdater.routes[widget.truckId]!;

            List<LatLng> polyPoints = routePoints.map((p) {
              return LatLng(
                (p['lat'] as num).toDouble(),
                (p['lng'] as num).toDouble(),
              );
            }).toList();

            polylines.add(
              Polyline(
                polylineId: const PolylineId("route"),
                color: Colors.blue,
                width: 5,
                points: polyPoints,
              ),
            );
          }

          /// 🚚 Only truck marker
          Set<Marker> markers = {
            Marker(
              markerId: const MarkerId("truck"),
              position: truckPos,
            ),
          };

          /// 🎥 Follow truck
          if (_mapController != null) {
            _mapController!.animateCamera(
              CameraUpdate.newLatLng(truckPos),
            );
          }

          return GoogleMap(
            initialCameraPosition: CameraPosition(target: truckPos, zoom: 15),
            onMapCreated: (c) => _mapController = c,
            markers: markers,
            polylines: polylines,
          );
        },
      ),
    );
  }
}
