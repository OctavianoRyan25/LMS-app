// lib/features/home/screens/tabs/dashboard_tab.dart
// HOME screen — sesuai spec mobile.md

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../data/providers/auth_provider.dart';
import '../../../../data/providers/course_provider.dart';
import '../../../../shared/widgets/course_card.dart';

class DashboardTab extends StatefulWidget {
  const DashboardTab({super.key});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().fetchCourses();
    });
  }

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Selamat Pagi';
    if (h < 15) return 'Selamat Siang';
    if (h < 18) return 'Selamat Sore';
    return 'Selamat Malam';
  }

  @override
  Widget build(BuildContext context) {
    final user    = context.watch<AuthProvider>().user;
    final courses = context.watch<CourseProvider>().courses;
    final isLoading = context.watch<CourseProvider>().isLoading;

    final inProgress = courses.where((c) => c.isStarted && !c.isCompleted).toList();

    return Scaffold(
      backgroundColor: kBackground,
      body: CustomScrollView(
        slivers: [
          // ── Header 64px ────────────────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            backgroundColor: kBackground,
            expandedHeight: 0,
            toolbarHeight: 64,
            surfaceTintColor: Colors.transparent,
            title: Row(
              children: [
                // Logo
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: kPrimary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.school_rounded,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: kSm),
                const Text(
                  'EduPanel',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: kTextPrimary,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.search_rounded, color: kTextPrimary, size: 24),
                onPressed: () {},
              ),
              Padding(
                padding: const EdgeInsets.only(right: kSm),
                child: GestureDetector(
                  onTap: () {},
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: kLightPrimary,
                    child: Text(
                      user?.initials ?? '?',
                      style: const TextStyle(
                        color: kPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Hero Section 140px ──────────────────────────────────────
                Container(
                  height: 140,
                  margin: const EdgeInsets.fromLTRB(kMd, kSm, kMd, 0),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [kPrimary, Color(0xFFE8894A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(kMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$_greeting! 👋',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.name.split(' ').first ?? 'Siswa',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Terus semangat belajar hari ini! 🚀',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Search Bar 48px ─────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(kMd, kMd, kMd, 0),
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: kSurface,
                      border: Border.all(color: kNeutral),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: kMd),
                          child: Icon(Icons.search_rounded, color: kTextAlt, size: 20),
                        ),
                        const Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Cari kursus...',
                              hintStyle: TextStyle(color: kTextAlt, fontSize: 14),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Section: Lanjutkan Belajar ──────────────────────────────
                if (isLoading || inProgress.isNotEmpty) ...[
                  _SectionTitle(
                    title: 'Lanjutkan Belajar',
                    onSeeAll: () {},
                  ),
                  SizedBox(
                    height: 180,
                    child: isLoading
                        ? _ShimmerCards()
                        : ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: kMd),
                            itemCount: inProgress.length,
                            separatorBuilder: (_, _) => const SizedBox(width: kSm),
                            itemBuilder: (_, i) => CourseCard(
                              course: inProgress[i],
                              onTap: () => context.push(
                                  '/courses/${inProgress[i].id}'),
                            ),
                          ),
                  ),
                ],

                // ── Section: Semua Kursus (2-col grid) ─────────────────────
                _SectionTitle(
                  title: 'Semua Kursus',
                  onSeeAll: () {},
                ),

                if (isLoading)
                  _ShimmerGrid()
                else if (courses.isEmpty)
                  _EmptyState()
                else
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: kMd),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: kSm,
                        mainAxisSpacing: kSm,
                        childAspectRatio: 160 / 180,
                      ),
                      itemCount: courses.length,
                      itemBuilder: (_, i) => CourseCard(
                        course: courses[i],
                        onTap: () => context.push('/courses/${courses[i].id}'),
                      ),
                    ),
                  ),

                const SizedBox(height: kLg),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Section title + see all ───────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;
  const _SectionTitle({required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(kMd, kLg, kMd, kSm),
      child: Row(
        children: [
          Text(title,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              )),
          const Spacer(),
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: const Text('Lihat semua',
                  style: TextStyle(
                    fontSize: 13,
                    color: kPrimary,
                    fontWeight: FontWeight.w500,
                  )),
            ),
        ],
      ),
    );
  }
}

// ── Shimmer loaders ───────────────────────────────────────────────────────────
class _ShimmerCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: kNeutral,
      highlightColor: kLightPrimary,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: kMd),
        itemCount: 3,
        separatorBuilder: (_, _) => const SizedBox(width: kSm),
        itemBuilder: (_, _) => Container(
          width: 160,
          height: 180,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

class _ShimmerGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: kNeutral,
      highlightColor: kLightPrimary,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kMd),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: kSm,
            mainAxisSpacing: kSm,
            childAspectRatio: 160 / 180,
          ),
          itemCount: 4,
          itemBuilder: (_, _) => Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(kXl),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: kLightPrimary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.school_rounded, color: kPrimary, size: 36),
          ),
          const SizedBox(height: kMd),
          const Text(
            'Belum ada kursus',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: kSm),
          const Text(
            'Hubungi admin untuk mendapatkan akses kursus.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: kTextAlt, height: 1.6),
          ),
        ],
      ),
    );
  }
}
