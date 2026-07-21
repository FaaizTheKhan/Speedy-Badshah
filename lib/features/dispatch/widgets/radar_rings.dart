import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class RadarRings extends StatelessWidget {
  const RadarRings({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: List.generate(3, (index) {
        // Stagger the delay so they look like expanding waves
        final delay = Duration(milliseconds: index * 800);
        return Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.greenAccent,
              width: 1.5,
            ),
          ),
        )
            .animate(onPlay: (controller) => controller.repeat(), delay: delay)
            .scale(
              begin: const Offset(1.0, 1.0),
              end: const Offset(3.5, 3.5),
              duration: const Duration(milliseconds: 2400),
              curve: Curves.easeOutCubic,
            )
            .fade(
              begin: 0.8,
              end: 0.0,
              duration: const Duration(milliseconds: 2400),
              curve: Curves.easeOutCubic,
            );
      }),
    );
  }
}
