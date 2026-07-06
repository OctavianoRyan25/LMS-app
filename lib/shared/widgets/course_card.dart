// lib/shared/widgets/course_card.dart
// Course Card: 160×180px, radius 12px, warm border — sesuai spec

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/course_model.dart';

class CourseCard extends StatelessWidget {
  final CourseModel course;
  final VoidCallback? onTap;

  const CourseCard({super.key, required this.course, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        height: 180,
        decoration: BoxDecoration(
          color: kSurface,
          border: Border.all(color: kNeutral),
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Thumbnail 80px ──────────────────────────────────────────────
            SizedBox(
              height: 90,
              width: double.infinity,
              child: course.thumbnailUrl != null
                  ? CachedNetworkImage(
                      imageUrl: course.thumbnailUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => _placeholder(),
                      errorWidget: (_, _, _) => _placeholder(),
                    )
                  : _placeholder(),
            ),

            // ── Info ─────────────────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(kSm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: kTextPrimary,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const Spacer(),

                    // Metadata: jumlah materi
                    Text(
                      '${course.lessonsCount} Materi',
                      style: const TextStyle(
                        fontSize: 11,
                        color: kTextAlt,
                      ),
                    ),

                    if (course.isStarted) ...[
                      const SizedBox(height: 6),
                      // Progress bar — height 4px, radius 2px
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: course.progress ?? 0,
                          minHeight: 4,
                          backgroundColor: kNeutral,
                          valueColor: const AlwaysStoppedAnimation(kPrimary),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${course.progressPercent}%',
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: kPrimary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: kLightPrimary,
      child: const Center(
        child: Icon(Icons.book_rounded, color: kPrimary, size: 32),
      ),
    );
  }
}

// ── Wide Course Card (full-width untuk list) ──────────────────────────────────
class CourseCardWide extends StatelessWidget {
  final CourseModel course;
  final VoidCallback? onTap;

  const CourseCardWide({super.key, required this.course, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: kSurface,
          border: Border.all(color: kNeutral),
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            // Thumbnail square
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: SizedBox(
                width: 90,
                height: 90,
                child: course.thumbnailUrl != null
                    ? CachedNetworkImage(
                        imageUrl: course.thumbnailUrl!,
                        fit: BoxFit.cover,
                        placeholder: (_, _) => Container(color: kLightPrimary),
                        errorWidget: (_, _, _) => Container(
                          color: kLightPrimary,
                          child: const Icon(Icons.book_rounded, color: kPrimary),
                        ),
                      )
                    : Container(
                        color: kLightPrimary,
                        child: const Icon(Icons.book_rounded, color: kPrimary),
                      ),
              ),
            ),

            // Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: kMd, vertical: kSm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _LevelBadge(level: course.level),
                    const SizedBox(height: 4),
                    Text(
                      course.title,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: kTextPrimary,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${course.lessonsCount} Materi',
                      style: const TextStyle(fontSize: 12, color: kTextAlt),
                    ),
                    if (course.isStarted) ...[
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: course.progress ?? 0,
                          minHeight: 4,
                          backgroundColor: kNeutral,
                          valueColor: const AlwaysStoppedAnimation(kPrimary),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(right: kMd),
              child: Icon(Icons.chevron_right_rounded, color: kTextAlt),
            ),
          ],
        ),
      ),
    );
  }
}

class _LevelBadge extends StatelessWidget {
  final String? level;
  const _LevelBadge({this.level});

  @override
  Widget build(BuildContext context) {
    if (level == null) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: kLightPrimary,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        level == 'beginner' ? 'Pemula' : level == 'intermediate' ? 'Menengah' : 'Mahir',
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: kPrimary,
        ),
      ),
    );
  }
}
