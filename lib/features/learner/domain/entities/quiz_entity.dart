import 'package:equatable/equatable.dart';

class QuizEntity extends Equatable {
  final int id;
  final int churchId;
  final String title;
  final String quizUrl;
  final int totalScore;
  final bool hasPoints;
  final int points;
  final DateTime openAt;
  final DateTime closeAt;
  final double duration;
  final int createdBy;
  final DateTime createdAt;

  const QuizEntity({
    required this.id,
    required this.churchId,
    required this.title,
    required this.quizUrl,
    required this.totalScore,
    required this.hasPoints,
    required this.points,
    required this.openAt,
    required this.closeAt,
    required this.duration,
    required this.createdBy,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        churchId,
        title,
        quizUrl,
        totalScore,
        hasPoints,
        points,
        openAt,
        closeAt,
        duration,
        createdBy,
        createdAt,
      ];
}
