// lib/data/providers/auth_provider.dart
//
// AuthProvider mengelola state login/logout di seluruh aplikasi.
// Menggunakan Provider (ChangeNotifier) — semua widget yang "listen"
// akan rebuild otomatis saat state berubah.

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';
import '../../core/api/api_client.dart';
import '../../core/constants/app_constants.dart';

/// Status proses login
enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  final _api     = ApiClient();
  final _storage = const FlutterSecureStorage();

  AuthStatus _status = AuthStatus.unknown;
  UserModel? _user;
  String?    _errorMessage;
  bool       _isLoading = false;

  // ── Getters (dibaca oleh widget) ──────────────────────────────────────────
  AuthStatus  get status       => _status;
  UserModel?  get user         => _user;
  String?     get errorMessage => _errorMessage;
  bool        get isLoading    => _isLoading;
  bool        get isLoggedIn   => _status == AuthStatus.authenticated;

  // ── Init: cek apakah ada token tersimpan ──────────────────────────────────
  Future<void> checkAuthStatus() async {
    final token = await _storage.read(key: AppConstants.tokenKey);

    if (token == null) {
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return;
    }

    // Verifikasi token ke server
    try {
      final response = await _api.get(AppConstants.profileEndpoint);
      _user   = UserModel.fromJson(response.data['user'] ?? response.data);
      _status = AuthStatus.authenticated;
    } catch (_) {
      // Token sudah tidak valid
      await _storage.deleteAll();
      _status = AuthStatus.unauthenticated;
    }

    notifyListeners();
  }

  // ── Login ─────────────────────────────────────────────────────────────────
  Future<bool> login(String email, String password) async {
    _isLoading    = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _api.post(
        AppConstants.loginEndpoint,
        data: {'email': email, 'password': password},
      );

      final token = response.data['token'] as String?;
      final userData = response.data['user'];

      if(userData['role'] == 'admin'){
        throw Exception('Anda tidak memiliki akses untuk login sebagai user.');
      }

      if (token == null) throw Exception('Token tidak diterima dari server.');

      // Simpan token secara aman
      await _storage.write(key: AppConstants.tokenKey, value: token);

      _user   = UserModel.fromJson(userData);
      _status = AuthStatus.authenticated;
      _isLoading = false;
      notifyListeners();
      return true;

    } on Exception catch (e) {
      _errorMessage = _parseError(e);
      _status    = AuthStatus.unauthenticated;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ── Logout ────────────────────────────────────────────────────────────────
  Future<void> logout() async {
    try {
      await _api.post(AppConstants.logoutEndpoint);
    } catch (_) {
      // Tetap logout meskipun request gagal
    }
    await _storage.deleteAll();
    _user   = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────
  String _parseError(Exception e) {
    final msg = e.toString();
    if (msg.contains('401') || msg.contains('Unauthenticated')) {
      return 'Email atau kata sandi salah.';
    }
    if (msg.contains('SocketException') || msg.contains('Connection')) {
      return 'Tidak dapat terhubung ke server. Periksa koneksi internet.';
    }
    return 'Terjadi kesalahan. Silakan coba lagi.';
  }
}
