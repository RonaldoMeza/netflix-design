import 'package:flutter/material.dart';

class AppColors {
  static const Color black = Color(0xFF000000);
  static const Color netflixRed = Color(0xFFE50914);
  static const Color darkGray = Color(0xFF141414);
  static const Color gray = Color(0xFF333333);
  static const Color lightGray = Color(0xFFB3B3B3);
  static const Color white = Color(0xFFFFFFFF);
  
  static const LinearGradient netflixGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      Colors.black87,
      Colors.black,
    ],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF232323),
      Color(0xFF0F0F0F),
    ],
  );
}
