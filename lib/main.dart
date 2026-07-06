// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/api/api_client.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/providers/auth_provider.dart';
import 'data/providers/course_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ApiClient().init();

  // Hanya portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Status bar transparan dengan ikon gelap (coklat di atas cream)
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
  final _authProvider   = AuthProvider();
  final _courseProvider = CourseProvider();
  late final _router    = AppRouter.createRouter(_authProvider);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _authProvider),
        ChangeNotifierProvider.value(value: _courseProvider),
      ],
      child: MaterialApp.router(
        title: 'EduPanel',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,         // <-- warm palette
        routerConfig: _router,
      ),
    );
  }
}
