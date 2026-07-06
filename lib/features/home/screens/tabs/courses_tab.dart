// lib/features/home/screens/tabs/courses_tab.dart
// Tab Kursus — pakai palette baru (kPrimary, kNeutral, dll)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../data/providers/course_provider.dart';
import '../../../../shared/widgets/course_card.dart';

class CoursesTab extends StatefulWidget {
  const CoursesTab({super.key});

  @override
  State<CoursesTab> createState() => _CoursesTabState();
}

class _CoursesTabState extends State<CoursesTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().fetchCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: const Text('Kursus Saya'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => context.read<CourseProvider>().refresh(),
          ),
        ],
      ),
      body: Consumer<CourseProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) return _buildShimmer();
          if (provider.status == CourseStatus.error) return _buildError(provider);
          if (provider.courses.isEmpty) return _buildEmpty();

          return RefreshIndicator(
            onRefresh: () => provider.fetchCourses(force: true),
            color: kPrimary,
            child: ListView.separated(
              padding: const EdgeInsets.all(kMd),
              itemCount: provider.courses.length,
              separatorBuilder: (_, _) => const SizedBox(height: kSm),
              itemBuilder: (context, i) => CourseCardWide(
                course: provider.courses[i],
                onTap: () => context.push('/courses/${provider.courses[i].id}'),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: kNeutral,
      highlightColor: kLightPrimary,
      child: ListView.separated(
        padding: const EdgeInsets.all(kMd),
        itemCount: 5,
        separatorBuilder: (_, _) => const SizedBox(height: kSm),
        itemBuilder: (_, _) => Container(
          height: 90,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildError(CourseProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(kXl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 48, color: kTextAlt),
            const SizedBox(height: kMd),
            Text(
              provider.error ?? 'Terjadi kesalahan',
              textAlign: TextAlign.center,
              style: const TextStyle(color: kTextAlt),
            ),
            const SizedBox(height: kMd),
            TextButton(
              onPressed: provider.refresh,
              child: const Text('Coba Lagi', style: TextStyle(color: kPrimary)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.book_outlined, size: 56, color: kTextAlt),
          SizedBox(height: kMd),
          Text(
            'Belum ada kursus',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          SizedBox(height: kSm),
          Text(
            'Kursus yang kamu ikuti akan muncul di sini',
            style: TextStyle(fontSize: 13, color: kTextAlt),
          ),
        ],
      ),
    );
  }
}
