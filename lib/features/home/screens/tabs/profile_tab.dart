// lib/features/home/screens/tabs/profile_tab.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../data/providers/auth_provider.dart';
import '../../../../shared/widgets/lms_button.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(title: const Text('Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(kMd),
        child: Column(
          children: [
            const SizedBox(height: kMd),

            // ── Avatar ────────────────────────────────────────────────────────
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: kPrimary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  user?.initials ?? '?',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),

            const SizedBox(height: kMd),

            Text(
              user?.name ?? '—',
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: kTextPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              user?.email ?? '—',
              style: const TextStyle(fontSize: 14, color: kTextAlt),
            ),

            const SizedBox(height: kXl),

            // ── Menu items ────────────────────────────────────────────────────
            _ProfileMenuItem(
              icon: Icons.person_outline_rounded,
              label: 'Edit Profil',
              onTap: () {},
            ),
            _ProfileMenuItem(
              icon: Icons.lock_outline_rounded,
              label: 'Ubah Kata Sandi',
              onTap: () {},
            ),
            _ProfileMenuItem(
              icon: Icons.help_outline_rounded,
              label: 'Bantuan',
              onTap: () {},
            ),

            const SizedBox(height: kXl),

            // ── Logout ────────────────────────────────────────────────────────
            LmsButton(
              label: 'Keluar',
              color: kDanger,
              icon: Icons.logout_rounded,
              onPressed: () => context.read<AuthProvider>().logout(),
            ),

            const SizedBox(height: kLg),
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData     icon;
  final String       label;
  final VoidCallback onTap;

  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: kSm),
      decoration: BoxDecoration(
        color: kSurface,
        border: Border.all(color: kNeutral),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(icon, color: kPrimary, size: 22),
        title: Text(label,
            style: const TextStyle(fontSize: 14, color: kTextPrimary)),
        trailing: const Icon(Icons.chevron_right_rounded,
            color: kTextAlt, size: 20),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
