import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// =======================================================
// ==         PUSAT KONTROL TAMPILAN APLIKASI           ==
// =======================================================

class AppColors {
  // --- Warna Utama ---
  static const Color primaryGreen = Color(0xFF1ED760);
  static const Color darkGreen = Color(0xFF128A3E);
  static const Color background = Colors.white;
  static const Color lightGreenBackground = Colors.white;

  // --- Warna Teks ---
  static const Color textPrimary = Color(0xFF191414);
  static const Color textSecondary = Color(0xFF535353);
  static const Color textWhite = Colors.white;

  // --- Warna Kartu & Komponen Lain ---
  static const Color cardBackground = Colors.white;
  static const Color statsCardStart = Color(0xFF1ED760);
  static const Color statsCardEnd = Color(0xFF26A955);
  static const Color scanButton = Color(0xFF191414);

  // --- Warna Status & Tag ---
  static const Color achievement = Color(0xFFFFA000);
  static const Color milestone = Color(0xFFFFC107);
  static const Color plastic = Color(0xFF4FC3F7);
  static const Color glass = Color(0xFFBDBDBD);
  static const Color paper = Color(0xFF81C784);
  static const Color metal = Color(0xFF90A4AE);

  // --- Warna Progress Bar ---
  static const Color progressIndicator = Color(0xFFFFA000);
  static const Color progressBackground = Color(0xFFE0E0E0);
}

class AppTextStyles {
  static TextStyle headline1 = GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle headline2 = GoogleFonts.inter(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle cardTitle = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle bodyText = GoogleFonts.inter(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static TextStyle statsValue = GoogleFonts.inter(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textWhite,
  );

  static TextStyle statsLabel = GoogleFonts.inter(
    fontSize: 14,
    color: AppColors.textWhite.withOpacity(0.9),
  );

  static TextStyle buttonText = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.textWhite,
  );
}

class AppSpacing {
  static const double screenPadding = 20.0;
  static const double cardPadding = 16.0;
  static const double elementSpacing = 12.0;
}
