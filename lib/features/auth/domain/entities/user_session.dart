import 'package:equatable/equatable.dart';

enum UserRole {
  learner,
  teacher,
  admin;

  bool get isTeacher => this == UserRole.teacher;
  bool get isAdmin => this == UserRole.admin;
  
  static UserRole fromString(String role) {
    switch (role.toLowerCase()) {
      case 'teacher': return UserRole.teacher;
      case 'admin': return UserRole.admin;
      default: return UserRole.learner;
    }
  }
}

class UserSession extends Equatable {
  final int userId;
  final UserRole role;
  final String accessToken;
  final String refreshToken;

  const UserSession({
    required this.userId,
    required this.role,
    required this.accessToken,
    required this.refreshToken,
  });

  @override
  List<Object?> get props => [userId, role, accessToken, refreshToken];
}
