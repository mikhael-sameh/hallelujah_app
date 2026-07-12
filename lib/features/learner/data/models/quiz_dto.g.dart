// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuizDto _$QuizDtoFromJson(Map<String, dynamic> json) => _QuizDto(
  id: (json['id'] as num).toInt(),
  churchId: (json['church_id'] as num).toInt(),
  title: json['title'] as String,
  quizUrl: json['quiz_url'] as String,
  totalScore: (json['total_score'] as num).toInt(),
  hasPoints: json['has_points'] as bool,
  points: (json['points'] as num).toInt(),
  openAt: DateTime.parse(json['open_at'] as String),
  closeAt: DateTime.parse(json['close_at'] as String),
  duration: (json['duration'] as num).toDouble(),
  createdBy: (json['created_by'] as num).toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$QuizDtoToJson(_QuizDto instance) => <String, dynamic>{
  'id': instance.id,
  'church_id': instance.churchId,
  'title': instance.title,
  'quiz_url': instance.quizUrl,
  'total_score': instance.totalScore,
  'has_points': instance.hasPoints,
  'points': instance.points,
  'open_at': instance.openAt.toIso8601String(),
  'close_at': instance.closeAt.toIso8601String(),
  'duration': instance.duration,
  'created_by': instance.createdBy,
  'created_at': instance.createdAt.toIso8601String(),
};
