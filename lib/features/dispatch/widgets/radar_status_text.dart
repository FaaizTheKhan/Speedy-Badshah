import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class RadarStatusText extends StatelessWidget {
  final String text;

  const RadarStatusText({
    super.key,
    this.text = 'Broadcasting coordinates...',
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.greenAccent,
        letterSpacing: 1.2,
      ),
    )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .shimmer(
          duration: const Duration(seconds: 2),
          color: Colors.white,
          angle: 1, // Sweep angle
        )
        .fade(
          begin: 0.6,
          end: 1.0,
          duration: const Duration(seconds: 1),
        );
  }
}
