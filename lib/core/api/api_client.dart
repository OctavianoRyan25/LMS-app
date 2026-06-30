// lib/core/api/api_client.dart
//
// HTTP Client terpusat menggunakan Dio.
// Semua request ke Laravel API melewati class ini.
// Otomatis menyisipkan token Bearer, dan handle error global.

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';

class ApiClient {
  // ── Singleton ─────────────────────────────────────────────────────────────
  // Kita pakai singleton agar hanya ada 1 instance Dio di seluruh app.
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  final _storage = const FlutterSecureStorage();
  late final Dio _dio;
  bool _initialized = false;

  /// Wajib dipanggil sekali di main() sebelum app dijalankan.
  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ));

    // ── Interceptor: otomatis tambah Authorization header ──────────────────
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.read(key: AppConstants.tokenKey);
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          // 401 = token expired / tidak valid
          if (error.response?.statusCode == 401) {
            // Akan ditangani oleh AuthProvider
          }
          return handler.next(error);
        },
      ),
    );
  }

  // ── Public methods ────────────────────────────────────────────────────────

  Future<Response> get(String path, {Map<String, dynamic>? params}) =>
      _dio.get(path, queryParameters: params);

  Future<Response> post(String path, {dynamic data}) =>
      _dio.post(path, data: data);

  Future<Response> put(String path, {dynamic data}) =>
      _dio.put(path, data: data);

  Future<Response> delete(String path) => _dio.delete(path);
}
