// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_lesson_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeacherLessonDto _$TeacherLessonDtoFromJson(Map<String, dynamic> json) =>
    _TeacherLessonDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      content: json['content'] as String?,
      coverImageUrl: json['cover_image_url'] as String?,
      watcherCount: (json['watcher_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$TeacherLessonDtoToJson(_TeacherLessonDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'content': instance.content,
      'cover_image_url': instance.coverImageUrl,
      'watcher_count': instance.watcherCount,
    };
