import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryBlue = Color(0xFF1E5EFF);
  static const Color darkBlue = Color(0xFF0A2A6A);
  static const Color shineBlue = Color(0xFF4FA3FF);
  static const Color white = Colors.white;
  static const Color borderColor = Color(0xFFEEEEEE);

  static const LinearGradient lightBlueGradient = LinearGradient(
    colors: [
      Color(0xFF63AFFF), // very light sky blue
      shineBlue, // theme blue
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient drawerGradient = LinearGradient(
    colors: [Color(0xFF9FD4FF), shineBlue],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
