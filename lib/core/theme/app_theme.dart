// lib/core/theme/app_theme.dart
//
// Mendefinisikan warna, font, dan style visual seluruh aplikasi.
// Mirip dengan design system di admin panel (brand color ungu).

import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // ── Brand colors ─────────────────────────────────────────────────────────
  static const Color primary   = Color(0xFF6366F1); // indigo-500
  static const Color primary50 = Color(0xFFEEF2FF); // indigo-50 (background ringan)
  static const Color secondary = Color(0xFF8B5CF6); // violet-500
  static const Color success   = Color(0xFF10B981); // emerald-500
  static const Color warning   = Color(0xFFF59E0B); // amber-500
  static const Color error     = Color(0xFFEF4444); // red-500
  static const Color info      = Color(0xFF3B82F6); // blue-500

  // ── Neutrals ──────────────────────────────────────────────────────────────
  static const Color slate800  = Color(0xFF1E293B);
  static const Color slate700  = Color(0xFF334155);
  static const Color slate500  = Color(0xFF64748B);
  static const Color slate400  = Color(0xFF94A3B8);
  static const Color slate200  = Color(0xFFE2E8F0);
  static const Color slate100  = Color(0xFFF1F5F9);
  static const Color slate50   = Color(0xFFF8FAFC);

  // ── Light Theme ───────────────────────────────────────────────────────────
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
      primary: primary,
      secondary: secondary,
      surface: Colors.white,
      error: error,
    ),
    scaffoldBackgroundColor: slate50,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: slate800,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: slate800,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        fontFamily: 'Inter',
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: slate200, width: 1),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: slate50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: slate200),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: slate200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: primary),
    ),
    dividerTheme: const DividerThemeData(color: slate200, thickness: 1),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: primary,
      unselectedItemColor: slate400,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
  );
}
