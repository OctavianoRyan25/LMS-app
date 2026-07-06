// lib/core/router/app_router.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/lesson_model.dart';
import '../../data/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/course/screens/course_detail_screen.dart';
import '../../features/course/screens/course_list_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/lesson/screens/lesson_detail_screen.dart';
import '../../features/splash/splash_screen.dart';

class AppRouter {
  AppRouter._();

  static GoRouter createRouter(AuthProvider authProvider) {
    return GoRouter(
      initialLocation: '/splash',

      redirect: (context, state) {
        final status   = authProvider.status;
        final location = state.uri.toString();

        if (location == '/splash') return null;
        if (status == AuthStatus.unknown) return '/splash';

        final isLoggedIn  = status == AuthStatus.authenticated;
        final isLoginPage = location == '/login';

        if (!isLoggedIn && !isLoginPage) return '/login';
        if (isLoggedIn && isLoginPage) return '/';

        return null;
      },

      refreshListenable: authProvider,

      routes: [
        GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
        GoRoute(path: '/login',  builder: (_, _) => const LoginScreen()),
        GoRoute(path: '/',       builder: (_, _) => const HomeScreen()),

        // Course list (Tab 2)
        GoRoute(
          path: '/courses',
          builder: (_, _) => const CourseListScreen(),
        ),

        // Course detail
        GoRoute(
          path: '/courses/:id',
          builder: (_, state) => CourseDetailScreen(
            courseId: int.parse(state.pathParameters['id']!),
          ),
        ),

        // Lesson detail — lesson object dipass via extra
        GoRoute(
          path: '/lessons/:id',
          builder: (context, state) {
            final lesson = state.extra as LessonModel?;
            if (lesson == null) {
              return const Scaffold(
                body: Center(child: Text('Materi tidak ditemukan')),
              );
            }
            return LessonDetailScreen(lesson: lesson);
          },
        ),
      ],

      errorBuilder: (context, state) => Scaffold(
        body: Center(child: Text('Halaman tidak ditemukan: ${state.uri}')),
      ),
    );
  }
}
