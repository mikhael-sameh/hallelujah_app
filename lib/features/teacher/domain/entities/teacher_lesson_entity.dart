import 'package:equatable/equatable.dart';

class TeacherLessonEntity extends Equatable {
  final int id;
  final String title;
  final String? description;
  final String? content;
  final String? coverImageUrl;
  final int watcherCount;

  const TeacherLessonEntity({
    required this.id,
    required this.title,
    this.description,
    this.content,
    this.coverImageUrl,
    required this.watcherCount,
  });

  @override
  List<Object?> get props => [id, title, description, content, coverImageUrl, watcherCount];
}
