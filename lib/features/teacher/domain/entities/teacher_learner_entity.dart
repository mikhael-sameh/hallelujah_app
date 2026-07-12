import 'package:equatable/equatable.dart';

class TeacherLearnerEntity extends Equatable {
  final int id;
  final String username;
  final String email;
  final int totalPoints;
  final int currentStreak;
  final String? profileImageUrl;

  const TeacherLearnerEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.totalPoints,
    required this.currentStreak,
    this.profileImageUrl,
  });

  @override
  List<Object?> get props => [id, username, email, totalPoints, currentStreak, profileImageUrl];
}
