// lib/features/home/screens/tabs/courses_tab.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class CoursesTab extends StatelessWidget {
  const CoursesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.slate50,
      appBar: AppBar(title: const Text('Kursus Saya')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.book_outlined, size: 64, color: AppTheme.slate400),
            SizedBox(height: 16),
            Text(
              'Daftar kursus akan muncul di sini',
              style: TextStyle(color: AppTheme.slate500),
            ),
          ],
        ),
      ),
    );
  }
}
