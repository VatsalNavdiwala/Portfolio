import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF03030A);
  static const surface = Color(0xFF0C0C16);
  static const surfaceLight = Color(0xFF14141F);
  static const primary = Color(0xFF00D4FF);
  static const secondary = Color(0xFFA855F7);
  static const accent = Color(0xFF22D3EE);
  static const pink = Color(0xFFF472B6);
  static const green = Color(0xFF34D399);
  static const textPrimary = Color(0xFFF1F5F9);
  static const textSecondary = Color(0xFF94A3B8);
  static const textMuted = Color(0xFF64748B);
  static const glassBorder = Color(0x1AFFFFFF);
  static const glassFill = Color(0xB30C0C16);
  static const cardShadow = Color(0x66000000);

  static const auroraColors = [
    Color(0xFF00D4FF),
    Color(0xFFA855F7),
    Color(0xFFF472B6),
    Color(0xFF22D3EE),
    Color(0xFF34D399),
  ];

  static const prismGradient = [
    Color(0xFF00D4FF),
    Color(0xFFA855F7),
    Color(0xFFF472B6),
  ];
}

class AppTheme {
  static ThemeData get lightTheme => darkTheme;

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.syne(
          fontSize: 72,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
          height: 0.95,
          letterSpacing: -2,
        ),
        displayMedium: GoogleFonts.syne(
          fontSize: 52,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          height: 1.0,
          letterSpacing: -1.5,
        ),
        displaySmall: GoogleFonts.syne(
          fontSize: 40,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -1,
        ),
        headlineLarge: GoogleFonts.syne(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        headlineMedium: GoogleFonts.syne(
          fontSize: 30,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        headlineSmall: GoogleFonts.syne(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleLarge: GoogleFonts.dmSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleMedium: GoogleFonts.dmSans(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
        bodyLarge: GoogleFonts.dmSans(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.textSecondary,
          height: 1.75,
        ),
        bodyMedium: GoogleFonts.dmSans(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.textSecondary,
          height: 1.65,
        ),
        labelLarge: GoogleFonts.dmSans(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}
