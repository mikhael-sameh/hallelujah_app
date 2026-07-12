import 'package:equatable/equatable.dart';

class TeacherEventEntity extends Equatable {
  final int id;
  final String title;
  final String? description;
  final String eventDate;
  final String? coverImageUrl;
  final bool isPublished;

  const TeacherEventEntity({
    required this.id,
    required this.title,
    this.description,
    required this.eventDate,
    this.coverImageUrl,
    required this.isPublished,
  });

  @override
  List<Object?> get props => [id, title, description, eventDate, coverImageUrl, isPublished];
}
