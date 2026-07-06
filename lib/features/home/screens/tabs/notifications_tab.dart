// lib/features/home/screens/tabs/notifications_tab.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class NotificationsTab extends StatelessWidget {
  const NotificationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(title: const Text('Notifikasi')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_none_rounded, size: 56, color: kTextAlt),
            SizedBox(height: kMd),
            Text(
              'Belum ada notifikasi',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              ),
            ),
            SizedBox(height: kSm),
            Text(
              'Notifikasi baru akan muncul di sini',
              style: TextStyle(fontSize: 13, color: kTextAlt),
            ),
          ],
        ),
      ),
    );
  }
}
