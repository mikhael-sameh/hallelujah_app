// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_quiz_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeacherQuizDto _$TeacherQuizDtoFromJson(Map<String, dynamic> json) =>
    _TeacherQuizDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      totalQuestions: (json['total_questions'] as num?)?.toInt() ?? 0,
      isPublished: json['is_published'] as bool? ?? false,
    );

Map<String, dynamic> _$TeacherQuizDtoToJson(_TeacherQuizDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'total_questions': instance.totalQuestions,
      'is_published': instance.isPublished,
    };
