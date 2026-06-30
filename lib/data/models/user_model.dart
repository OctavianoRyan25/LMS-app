// lib/data/models/user_model.dart
//
// Model User — merepresentasikan data siswa dari API.
// "fromJson" mengubah JSON (dari Laravel) menjadi object Dart.

class UserModel {
  final int id;
  final String name;
  final String email;
  final String? avatarUrl;
  final String? role; // 'student', 'admin', 'tutor'

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.role,
  });

  /// Buat UserModel dari Map JSON yang dikirim Laravel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id:        json['id'] as int,
      name:      json['name'] as String,
      email:     json['email'] as String,
      avatarUrl: json['avatar_url'] as String?,
      role:      json['role']?['name'] as String?,
    );
  }

  /// Ubah kembali menjadi Map (untuk disimpan ke SharedPreferences)
  Map<String, dynamic> toJson() => {
    'id':         id,
    'name':       name,
    'email':      email,
    'avatar_url': avatarUrl,
    'role':       role != null ? {'name': role} : null,
  };

  /// Dapatkan inisial nama (untuk avatar placeholder)
  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }
}
