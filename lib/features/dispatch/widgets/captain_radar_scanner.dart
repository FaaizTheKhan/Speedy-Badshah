import 'package:flutter/material.dart';

import 'radar_core.dart';
import 'radar_rings.dart';
import 'radar_status_text.dart';

class CaptainRadarScanner extends StatelessWidget {
  const CaptainRadarScanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // The radar animation assembly
          SizedBox(
            width: 250,
            height: 250,
            child: Stack(
              alignment: Alignment.center,
              children: const [
                // 1. Expanding rings
                RadarRings(),

                // 2. Central Core
                RadarCore(),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Shimmering Status Text
          const RadarStatusText(),
        ],
      ),
    );
  }
}
