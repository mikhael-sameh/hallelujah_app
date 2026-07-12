import 'package:equatable/equatable.dart';

class LessonEntity extends Equatable {
  final int id;
  final String title;
  final String? description;
  final String? imageUrl;
  final int createdBy;
  final DateTime createdAt;

  const LessonEntity({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    required this.createdBy,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        imageUrl,
        createdBy,
        createdAt,
      ];
}
