// lib/data/models/course_model.dart

class CourseModel {
  final int     id;
  final String  title;
  final String? description;
  final String? thumbnailUrl;
  final int     lessonsCount;
  final String? level;      // 'beginner', 'intermediate', 'advanced'
  final double? progress;   // 0.0 – 1.0, null jika belum dimulai

  const CourseModel({
    required this.id,
    required this.title,
    this.description,
    this.thumbnailUrl,
    this.lessonsCount = 0,
    this.level,
    this.progress,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id:           json['id'] as int,
      title:        json['title'] as String,
      description:  json['description'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
      lessonsCount: (json['lessons_count'] ?? json['lessons']?.length ?? 0) as int,
      level:        json['level'] as String?,
      progress:     (json['progress'] as num?)?.toDouble(),
    );
  }

  String get levelLabel {
    switch (level) {
      case 'beginner':     return 'Pemula';
      case 'intermediate': return 'Menengah';
      case 'advanced':     return 'Mahir';
      default:             return 'Semua Level';
    }
  }

  int get progressPercent => ((progress ?? 0) * 100).round();
  bool get isStarted => (progress ?? 0) > 0;
  bool get isCompleted => (progress ?? 0) >= 1.0;
}
