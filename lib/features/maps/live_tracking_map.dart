import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LiveTrackingMap extends StatelessWidget {
  const LiveTrackingMap({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(34.0151, 71.5249),
          zoom: 12.0,
        ),
      ),
    );
  }
}
