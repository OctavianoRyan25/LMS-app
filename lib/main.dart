// lib/main.dart
//
// Entry point aplikasi Flutter.
// Di sini kita inisialisasi semua yang dibutuhkan sebelum app jalan.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/api/api_client.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/providers/auth_provider.dart';

void main() async {
  // Pastikan Flutter sudah siap sebelum kita panggil kode native
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi HTTP client
  await ApiClient().init();

  // Paksa orientasi potrait saja
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Ubah warna status bar agar terlihat bersih
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const LmsApp());
}

class LmsApp extends StatefulWidget {
  const LmsApp({super.key});

  @override
  State<LmsApp> createState() => _LmsAppState();
}

class _LmsAppState extends State<LmsApp> {
  // AuthProvider dibuat di sini agar hidup selama app berjalan
  final _authProvider = AuthProvider();
  late final _router  = AppRouter.createRouter(_authProvider);

  @override
  void initState() {
    super.initState();
    // Cek apakah ada sesi login tersimpan
    _authProvider.checkAuthStatus();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // MultiProvider: tempat mendaftarkan semua "state global"
      // Widget di mana saja bisa akses via context.watch<AuthProvider>()
      providers: [
        ChangeNotifierProvider.value(value: _authProvider),
      ],
      child: MaterialApp.router(
        title: 'LMS App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: _router,
      ),
    );
  }
}
