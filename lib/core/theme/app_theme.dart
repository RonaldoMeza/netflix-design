import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_design/core/constants/app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.netflixRed,
      scaffoldBackgroundColor: AppColors.black,
      textTheme: GoogleFonts.poppinsTextTheme(
        TextTheme(
          displayLarge: GoogleFonts.aclonica(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
          displayMedium: GoogleFonts.aclonica(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
          titleLarge: GoogleFonts.aclonica(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
          bodyLarge: const TextStyle(
            fontSize: 18,
            color: AppColors.white,
          ),
          bodyMedium: const TextStyle(
            fontSize: 16,
            color: AppColors.lightGray,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.netflixRed,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.black.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: AppColors.lightGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: AppColors.lightGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: AppColors.white, width: 2),
        ),
        hintStyle: const TextStyle(color: AppColors.lightGray),
      ),
    );
  }
}
