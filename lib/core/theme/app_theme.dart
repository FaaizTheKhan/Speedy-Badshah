import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: const Color(0xFF121212),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFFFCC00),
        surface: Color(0xFF1E1E1E),
        background: Color(0xFF0A0A0A),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        foregroundColor: Color(0xFFFFCC00),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontFamily: 'sans-serif', fontWeight: FontWeight.bold),
        bodyMedium: TextStyle(fontFamily: 'sans-serif'),
      ),
    );
  }
}

class PrimaryActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const PrimaryActionButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFFCC00),
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    ).animate(target: 1).scale(begin: const Offset(1.0, 1.0), end: const Offset(0.95, 0.95));
  }
}
