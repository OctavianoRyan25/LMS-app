// lib/core/theme/app_theme.dart
// Design system berdasarkan mobile.md spec

import 'package:flutter/material.dart';

// ── Color Tokens ─────────────────────────────────────────────────────────────
const kPrimary      = Color(0xFFF4A460); // Orange — buttons, CTA
const kLightPrimary = Color(0xFFFFE4C4); // Bisque — highlights
const kBackground   = Color(0xFFFFFBF5); // Cream — warm white bg
const kTextPrimary  = Color(0xFF3D3D3D); // Dark gray — headings
const kTextAlt      = Color(0xFF8B7355); // Brown — secondary text
const kSuccess      = Color(0xFF6BB6A0); // Teal — completed
const kDanger       = Color(0xFFD67C7C); // Red — errors
const kWarning      = Color(0xFFE8A87C); // Orange — pending
const kNeutral      = Color(0xFFE8D5C4); // Beige — borders / dividers
const kSurface      = Color(0xFFFFFFFF); // White — cards

// ── Spacing tokens ────────────────────────────────────────────────────────────
const double kXs  = 4;
const double kSm  = 8;
const double kMd  = 16;
const double kLg  = 24;
const double kXl  = 32;
const double k2Xl = 48;

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: kBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: kPrimary,
      brightness: Brightness.light,
      primary: kPrimary,
      surface: kSurface,
      error: kDanger,
    ),

    // ── Typography (Poppins headlines, Inter body) ──────────────────────────
    fontFamily: 'Inter',
    textTheme: const TextTheme(
      // Big Headline: Poppins 32 Bold
      displayLarge: TextStyle(
        fontFamily: 'Poppins', fontSize: 32, fontWeight: FontWeight.w700,
        color: kTextPrimary,
      ),
      // Medium Title: Poppins 24 SemiBold
      displayMedium: TextStyle(
        fontFamily: 'Poppins', fontSize: 24, fontWeight: FontWeight.w600,
        color: kTextPrimary,
      ),
      // Small Title: Poppins 18 SemiBold
      titleLarge: TextStyle(
        fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w600,
        color: kTextPrimary,
      ),
      // Body 14 Regular
      bodyMedium: TextStyle(fontSize: 14, color: kTextPrimary),
      // Caption 12 Regular
      bodySmall: TextStyle(fontSize: 12, color: kTextAlt),
      // Label 12 Medium
      labelSmall: TextStyle(
        fontSize: 12, fontWeight: FontWeight.w500, color: kTextAlt,
      ),
    ),

    // ── AppBar ────────────────────────────────────────────────────────────────
    appBarTheme: const AppBarTheme(
      backgroundColor: kBackground,
      foregroundColor: kTextPrimary,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: kTextPrimary,
      ),
    ),

    // ── Card ──────────────────────────────────────────────────────────────────
    cardTheme: CardThemeData(
      elevation: 0,
      color: kSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: kNeutral),
      ),
    ),

    // ── ElevatedButton ────────────────────────────────────────────────────────
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(48), // medium height
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
        textStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    // ── Input ─────────────────────────────────────────────────────────────────
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: kNeutral),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: kNeutral),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: kPrimary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: kMd, vertical: 14),
    ),

    // ── BottomNav — height managed in widget ─────────────────────────────────
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: kSurface,
      selectedItemColor: kPrimary,
      unselectedItemColor: kTextAlt,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),

    dividerTheme: const DividerThemeData(color: kNeutral, thickness: 1),
  );
}
