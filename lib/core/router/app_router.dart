// lib/core/router/app_router.dart
//
// Definisi navigasi menggunakan GoRouter.
// GoRouter otomatis redirect berdasarkan status login.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/home/screens/home_screen.dart';

class AppRouter {
  AppRouter._();

  static GoRouter createRouter(AuthProvider authProvider) {
    return GoRouter(
      // Refresh router setiap kali AuthProvider berubah
      refreshListenable: authProvider,
      initialLocation: '/',

      // ── Redirect logic ────────────────────────────────────────────────────
      redirect: (context, state) {
        final status   = authProvider.status;
        final location = state.uri.toString();

        // Masih loading (cek token)
        if (status == AuthStatus.unknown) return null;

        final isLoginPage = location == '/login';
        final isLoggedIn  = status == AuthStatus.authenticated;

        if (!isLoggedIn && !isLoginPage) return '/login';
        if (isLoggedIn && isLoginPage) return '/';

        return null; // Tidak ada redirect
      },

      routes: [
        // ── Halaman utama (bottom nav) ─────────────────────────────────────
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),

        // ── Login ──────────────────────────────────────────────────────────
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),

        // ── Halaman loading sementara ──────────────────────────────────────
        GoRoute(
          path: '/splash',
          builder: (context, state) => const _SplashScreen(),
        ),
      ],

      // Halaman error (misal route tidak ditemukan)
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Text('Halaman tidak ditemukan: ${state.uri}'),
        ),
      ),
    );
  }
}

/// Layar loading sementara saat app cek status login
class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
