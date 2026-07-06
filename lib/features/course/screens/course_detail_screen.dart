// lib/features/course/screens/course_detail_screen.dart
// COURSE DETAIL — sesuai spec mobile.md

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/api/api_client.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/lesson_model.dart';

class CourseDetailScreen extends StatefulWidget {
  final int courseId;
  const CourseDetailScreen({super.key, required this.courseId});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  CourseDetail? _detail;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch() async {
    setState(() { _loading = true; _error = null; });
    try {
      final res = await ApiClient().get(
        '${AppConstants.coursesEndpoint}/${widget.courseId}',
      );
      setState(() {
        _detail  = CourseDetail.fromJson(res.data as Map<String, dynamic>);
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error   = 'Gagal memuat kursus. Periksa koneksi.';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return _buildLoading();
    if (_error != null) return _buildError();

    final d = _detail!;
    final completedCount = d.lessons.where((l) => l.isCompleted).length;

    return Scaffold(
      backgroundColor: kBackground,
      body: CustomScrollView(
        slivers: [
          // ── Header 200px: thumbnail + back + favorite ──────────────────────
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: kTextPrimary,
            surfaceTintColor: Colors.transparent,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: GestureDetector(
                onTap: () => context.pop(),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black38,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 18),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black38,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.favorite_border_rounded,
                      color: Colors.white, size: 20),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: d.thumbnailUrl != null
                  ? CachedNetworkImage(
                      imageUrl: d.thumbnailUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) =>
                          Container(color: kLightPrimary),
                      errorWidget: (_, _, _) => _thumbnailPlaceholder(),
                    )
                  : _thumbnailPlaceholder(),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Course Info 120px ─────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.all(kMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Level badge
                      if (d.level != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: kSm, vertical: 3),
                          decoration: BoxDecoration(
                            color: kLightPrimary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            d.level == 'beginner'
                                ? 'Pemula'
                                : d.level == 'intermediate'
                                    ? 'Menengah'
                                    : 'Mahir',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: kPrimary,
                            ),
                          ),
                        ),

                      const SizedBox(height: kSm),

                      // Title
                      Text(d.title,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: kTextPrimary,
                            height: 1.3,
                          )),

                      const SizedBox(height: kSm),

                      // Metadata row
                      Row(
                        children: [
                          _MetaChip(
                            icon: Icons.book_outlined,
                            label: '${d.lessonsCount} Materi',
                          ),
                          const SizedBox(width: kSm),
                          _MetaChip(
                            icon: Icons.check_circle_outline_rounded,
                            label:
                                '$completedCount/${d.lessonsCount} selesai',
                          ),
                        ],
                      ),

                      if (d.description != null) ...[
                        const SizedBox(height: kSm),
                        Text(
                          d.description!,
                          style: const TextStyle(
                              fontSize: 14,
                              color: kTextAlt,
                              height: 1.6),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),

                const Divider(height: 1),

                // ── Progress Section 60px ─────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.all(kMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Progress Belajarmu',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: kTextPrimary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${d.progressPercent}%',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: kPrimary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: d.progress ?? 0,
                          minHeight: 4,
                          backgroundColor: kNeutral,
                          valueColor:
                              const AlwaysStoppedAnimation(kPrimary),
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // ── Materials List (scrollable) ───────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(kMd, kMd, kMd, kSm),
                  child: const Text(
                    'Daftar Materi',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: kTextPrimary,
                    ),
                  ),
                ),

                ...d.lessons.asMap().entries.map((e) {
                  final idx    = e.key;
                  final lesson = e.value;
                  return _MaterialItem(
                    index:  idx + 1,
                    lesson: lesson,
                    onTap: () => context.push(
                        '/lessons/${lesson.id}',
                        extra: lesson),
                  );
                }),

                const SizedBox(height: kLg),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _thumbnailPlaceholder() => Container(
    color: kLightPrimary,
    child: const Center(
        child: Icon(Icons.book_rounded, color: kPrimary, size: 48)),
  );

  Widget _buildLoading() => Scaffold(
    backgroundColor: kBackground,
    body: Shimmer.fromColors(
      baseColor: kNeutral,
      highlightColor: kLightPrimary,
      child: Column(
        children: [
          Container(height: 200, color: Colors.white),
          const SizedBox(height: kMd),
          Padding(
            padding: const EdgeInsets.all(kMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 20, width: 80, color: Colors.white),
                const SizedBox(height: kSm),
                Container(height: 24, width: double.infinity, color: Colors.white),
                const SizedBox(height: kSm),
                Container(height: 24, width: 200, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildError() => Scaffold(
    backgroundColor: kBackground,
    appBar: AppBar(backgroundColor: kBackground),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline_rounded, size: 48, color: kDanger),
          const SizedBox(height: kMd),
          Text(_error!, style: const TextStyle(color: kTextAlt)),
          const SizedBox(height: kMd),
          TextButton(
            onPressed: _fetch,
            child: const Text('Coba Lagi', style: TextStyle(color: kPrimary)),
          ),
        ],
      ),
    ),
  );
}

// ── Material list item — height min 64px ─────────────────────────────────────
class _MaterialItem extends StatelessWidget {
  final int          index;
  final LessonModel  lesson;
  final VoidCallback onTap;

  const _MaterialItem({
    required this.index,
    required this.lesson,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 64),
        padding: const EdgeInsets.symmetric(horizontal: kMd, vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: kNeutral)),
        ),
        child: Row(
          children: [
            // ── Number badge (circle orange) ──────────────────────────────────
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: lesson.isCompleted ? kSuccess : kPrimary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: lesson.isCompleted
                    ? const Icon(Icons.check_rounded,
                        color: Colors.white, size: 16)
                    : Text(
                        '$index',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            ),

            const SizedBox(width: kMd),

            // ── Title ──────────────────────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color:
                          lesson.isCompleted ? kTextAlt : kTextPrimary,
                    ),
                  ),
                  if (lesson.description != null)
                    Text(
                      lesson.description!,
                      style: const TextStyle(
                          fontSize: 12, color: kTextAlt),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),

            const SizedBox(width: kSm),

            // ── Status icon ───────────────────────────────────────────────────
            Icon(
              lesson.isCompleted
                  ? Icons.check_circle_rounded
                  : Icons.play_circle_outline_rounded,
              color: lesson.isCompleted ? kSuccess : kPrimary,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String   label;
  const _MetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: kSm, vertical: 4),
      decoration: BoxDecoration(
        color: kLightPrimary,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: kPrimary),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: kPrimary)),
        ],
      ),
    );
  }
}
