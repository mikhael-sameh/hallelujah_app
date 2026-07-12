import 'package:equatable/equatable.dart';

class TeacherQuizEntity extends Equatable {
  final int id;
  final String title;
  final String? description;
  final int totalQuestions;
  final bool isPublished;

  const TeacherQuizEntity({
    required this.id,
    required this.title,
    this.description,
    required this.totalQuestions,
    required this.isPublished,
  });

  @override
  List<Object?> get props => [id, title, description, totalQuestions, isPublished];
}
