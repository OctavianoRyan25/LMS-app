// lib/features/home/screens/tabs/notifications_tab.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class NotificationsTab extends StatelessWidget {
  const NotificationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.slate50,
      appBar: AppBar(title: const Text('Notifikasi')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_outlined, size: 64, color: AppTheme.slate400),
            SizedBox(height: 16),
            Text(
              'Belum ada notifikasi',
              style: TextStyle(color: AppTheme.slate500),
            ),
          ],
        ),
      ),
    );
  }
}
