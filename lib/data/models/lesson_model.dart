// lib/data/models/lesson_model.dart

class LessonModel {
  final int    id;
  final String title;
  final String? description;
  final int    order;
  final bool   isCompleted;
  final String? videoUrl;
  final List<LessonFile> files;

  const LessonModel({
    required this.id,
    required this.title,
    this.description,
    required this.order,
    this.isCompleted = false,
    this.videoUrl,
    this.files = const [],
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id:          json['id'] as int,
      title:       json['title'] as String,
      description: json['description'] as String?,
      order:       (json['order'] ?? 0) as int,
      isCompleted: json['is_completed'] as bool? ?? false,
      videoUrl:    json['video_url'] as String?,
      files: (json['files'] as List? ?? [])
          .map((f) => LessonFile.fromJson(f as Map<String, dynamic>))
          .toList(),
    );
  }
}

class LessonFile {
  final int    id;
  final String name;
  final String url;
  final String type; // 'pdf', 'video', 'image', 'other'

  const LessonFile({
    required this.id,
    required this.name,
    required this.url,
    required this.type,
  });

  factory LessonFile.fromJson(Map<String, dynamic> json) {
    return LessonFile(
      id:   json['id'] as int,
      name: json['name'] ?? json['original_name'] ?? 'File',
      url:  json['url'] as String? ?? '',
      type: json['type'] ?? 'other',
    );
  }

  bool get isPdf   => type == 'pdf';
  bool get isVideo => type == 'video';
}

class CourseDetail {
  final int               id;
  final String            title;
  final String?           description;
  final String?           thumbnailUrl;
  final String?           level;
  final int               lessonsCount;
  final double?           progress;
  final List<LessonModel> lessons;

  const CourseDetail({
    required this.id,
    required this.title,
    this.description,
    this.thumbnailUrl,
    this.level,
    required this.lessonsCount,
    this.progress,
    required this.lessons,
  });

  factory CourseDetail.fromJson(Map<String, dynamic> json) {
    final c = json['course'] as Map<String, dynamic>;
    final l = json['lessons'] as List? ?? [];
    return CourseDetail(
      id:           c['id'] as int,
      title:        c['title'] as String,
      description:  c['description'] as String?,
      thumbnailUrl: c['thumbnail_url'] as String?,
      level:        c['level'] as String?,
      lessonsCount: c['lessons_count'] as int? ?? l.length,
      progress:     (c['progress'] as num?)?.toDouble(),
      lessons:      l.map((e) => LessonModel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  int get progressPercent => ((progress ?? 0) * 100).round();
}
