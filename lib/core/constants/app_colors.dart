import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF0C2A43);      // Deep Navy
  static const Color primaryBlue = Color(0xFF0C2A43);  // Defined directly to avoid constant resolution issues
  static const Color primaryLight = Color(0xFF1E5680); // Slate Blue
  static const Color primarySoftBlue = Color(0xFFE1F5FE); // Light Blue for backgrounds/secondary text
  static const Color accent = Color(0xFFF5A523);       // Amber/Orange

  // Background & Surface
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF121826);  // Dark Navy
  static const Color surfaceDark = Color(0xFF1E2533);     // Dark Surface

  // Text Colors
  static const Color textDark = Color(0xFF0C2A43);
  static const Color textNearBlack = Color(0xFF0C0C0C);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textOffWhite = Color(0xFFE0E0E0);
  static const Color textGrey = Color(0xFF78849E);

  // Status Colors
  static const Color correctGreen = Color(0xFF2E7D32);
  static const Color wrongRed = Color(0xFFD32F2F);
}
