import 'package:equatable/equatable.dart';

class EventEntity extends Equatable {
  final int id;
  final String title;
  final DateTime dateTime;
  final int churchId;
  final int createdBy;
  final bool hasPoints;
  final int points;
  final String? imageUrl;
  final DateTime createdAt;
  final int? repeatedEventId;

  const EventEntity({
    required this.id,
    required this.title,
    required this.dateTime,
    required this.churchId,
    required this.createdBy,
    required this.hasPoints,
    required this.points,
    this.imageUrl,
    required this.createdAt,
    this.repeatedEventId,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        dateTime,
        churchId,
        createdBy,
        hasPoints,
        points,
        imageUrl,
        createdAt,
        repeatedEventId,
      ];
}
