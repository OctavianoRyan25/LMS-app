// lib/core/constants/app_constants.dart
//
// Semua konstanta global: URL API, nama storage key, dll.

class AppConstants {
  AppConstants._(); // Tidak bisa diinstansiasi

  // ── Base URL ────────────────────────────────────────────────────────────────
  // Ganti dengan IP komputer kamu saat testing di device fisik.
  // Jika pakai emulator Android: gunakan 10.0.2.2 (alias localhost emulator)
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  // ── Storage keys ─────────────────────────────────────────────────────────
  static const String tokenKey    = 'auth_token';
  static const String userKey     = 'auth_user';

  // ── API Endpoints ─────────────────────────────────────────────────────────
  static const String loginEndpoint        = '/auth/login';
  static const String logoutEndpoint       = '/auth/logout';
  static const String profileEndpoint      = '/auth/me';
  static const String coursesEndpoint      = '/courses';
  static const String notificationsEndpoint = '/notifications';
}
