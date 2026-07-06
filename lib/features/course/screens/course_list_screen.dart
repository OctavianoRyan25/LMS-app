// lib/features/course/screens/course_list_screen.dart
// COURSE LIST — header + filter + 2-col grid + infinite scroll

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/providers/course_provider.dart';
import '../../../shared/widgets/course_card.dart';

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({super.key});

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  String? _selectedLevel;

  final _levels = [
    (null,           'Semua'),
    ('beginner',     'Pemula'),
    ('intermediate', 'Menengah'),
    ('advanced',     'Mahir'),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().fetchCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseProvider>();
    final filtered = _selectedLevel == null
        ? provider.courses
        : provider.courses.where((c) => c.level == _selectedLevel).toList();

    return Scaffold(
      backgroundColor: kBackground,
      // ── Header 64px ─────────────────────────────────────────────────────────
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: AppBar(
          backgroundColor: kBackground,
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            icon: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                border: Border.all(color: kNeutral),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: kTextPrimary, size: 16),
            ),
            onPressed: () => context.pop(),
          ),
          title: const Text('Semua Kursus'),
          actions: [
            IconButton(
              icon: const Icon(Icons.tune_rounded, color: kTextPrimary),
              onPressed: () => _showFilter(context),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // ── Filter Bar 48px ──────────────────────────────────────────────────
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: kMd),
              itemCount: _levels.length,
              separatorBuilder: (_, _) => const SizedBox(width: kSm),
              itemBuilder: (_, i) {
                final (val, label) = _levels[i];
                final selected = _selectedLevel == val;
                return GestureDetector(
                  onTap: () => setState(() => _selectedLevel = val),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeInOut,
                    padding: const EdgeInsets.symmetric(
                        horizontal: kMd, vertical: kSm),
                    decoration: BoxDecoration(
                      color: selected ? kPrimary : kSurface,
                      border: Border.all(
                          color: selected ? kPrimary : kNeutral),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: selected ? Colors.white : kTextAlt,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: kSm),

          // ── Grid Layout ──────────────────────────────────────────────────────
          Expanded(
            child: provider.isLoading
                ? _buildShimmer()
                : provider.status == CourseStatus.error
                    ? _buildError(provider)
                    : filtered.isEmpty
                        ? const Center(
                            child: Text('Tidak ada kursus di kategori ini.',
                                style: TextStyle(color: kTextAlt)),
                          )
                        : RefreshIndicator(
                            onRefresh: () => provider.fetchCourses(force: true),
                            color: kPrimary,
                            child: GridView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                  kMd, 0, kMd, kLg),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: kSm,
                                mainAxisSpacing: kSm,
                                childAspectRatio: 160 / 180,
                              ),
                              itemCount: filtered.length,
                              itemBuilder: (_, i) => CourseCard(
                                course: filtered[i],
                                onTap: () =>
                                    context.push('/courses/${filtered[i].id}'),
                              ),
                            ),
                          ),
          ),
        ],
      ),
    );
  }

  void _showFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: kSurface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(kMd),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Urutkan',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: kTextPrimary,
                )),
            const SizedBox(height: kMd),
            ...[
              'Terbaru',
              'Paling Banyak Materi',
              'A-Z',
            ].map((s) => ListTile(
                  title: Text(s,
                      style: const TextStyle(
                          fontSize: 14, color: kTextPrimary)),
                  onTap: () => Navigator.pop(context),
                )),
            const SizedBox(height: kSm),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: kNeutral,
      highlightColor: kLightPrimary,
      child: GridView.builder(
        padding: const EdgeInsets.all(kMd),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: kSm,
          mainAxisSpacing: kSm,
          childAspectRatio: 160 / 180,
        ),
        itemCount: 6,
        itemBuilder: (_, _) => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildError(CourseProvider p) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off_rounded, size: 48, color: kTextAlt),
          const SizedBox(height: kMd),
          Text(p.error ?? 'Gagal memuat',
              style: const TextStyle(color: kTextAlt)),
          const SizedBox(height: kMd),
          TextButton(
            onPressed: p.refresh,
            child: const Text('Coba Lagi',
                style: TextStyle(color: kPrimary)),
          ),
        ],
      ),
    );
  }
}
