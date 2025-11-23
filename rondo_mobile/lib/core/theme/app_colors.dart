import 'package:flutter/material.dart';

class AppColors {
  // Base Colors
  static const Color black = Color(0xFF000000); // Noir absolu
  static const Color white = Color(0xFFFFFFFF);
  
  // Primary Brand Color (Neon Steel Blue)
  static const Color primary = Color(0xFF4682B4);
  
  // Neon Glow Effects
  static List<BoxShadow> get neonGlow => [
    BoxShadow(
      color: primary.withOpacity(0.6),
      blurRadius: 20,
      spreadRadius: -5,
    ),
    BoxShadow(
      color: primary.withOpacity(0.3),
      blurRadius: 40,
      spreadRadius: 10,
    ),
  ];

  // Glassmorphism Colors
  static const Color glassWhite = Color(0x1AFFFFFF); // 10% White
  static const Color glassBorder = Color(0x0DFFFFFF); // 5% White
  
  // Semantic Colors
  static const Color error = Color(0xFFFF453A);
  static const Color success = Color(0xFF32D74B);
  static const Color warning = Color(0xFFFFD60A);
}
