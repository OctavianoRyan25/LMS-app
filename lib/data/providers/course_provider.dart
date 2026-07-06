// lib/data/providers/course_provider.dart
//
// State management untuk daftar kursus.
// Fetch dari API, handle loading dan error state.

import 'package:flutter/foundation.dart';
import '../models/course_model.dart';
import '../../core/api/api_client.dart';
import '../../core/constants/app_constants.dart';

enum CourseStatus { initial, loading, loaded, error }

class CourseProvider extends ChangeNotifier {
  final _api = ApiClient();

  CourseStatus         _status  = CourseStatus.initial;
  List<CourseModel>    _courses = [];
  String?              _error;

  CourseStatus       get status  => _status;
  List<CourseModel>  get courses => _courses;
  String?            get error   => _error;
  bool               get isLoading => _status == CourseStatus.loading;

  Future<void> fetchCourses({bool force = false}) async {
    // Jangan fetch ulang jika sudah ada data (kecuali dipaksa)
    if (_status == CourseStatus.loaded && !force) return;

    _status = CourseStatus.loading;
    _error  = null;
    notifyListeners();

    try {
      final response = await _api.get(AppConstants.coursesEndpoint);

      // API bisa kembalikan list langsung atau di dalam key 'data'
      final raw = response.data;
      final List list = raw is List ? raw : (raw['data'] ?? []);

      _courses = list.map((e) => CourseModel.fromJson(e as Map<String, dynamic>)).toList();
      _status  = CourseStatus.loaded;
    } catch (e) {
      _error  = 'Gagal memuat kursus. Periksa koneksi internet.';
      _status = CourseStatus.error;
    }

    notifyListeners();
  }

  void refresh() => fetchCourses(force: true);
}
