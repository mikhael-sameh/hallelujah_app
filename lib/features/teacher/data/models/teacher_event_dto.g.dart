// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeacherEventDto _$TeacherEventDtoFromJson(Map<String, dynamic> json) =>
    _TeacherEventDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      eventDate: json['event_date'] as String,
      coverImageUrl: json['cover_image_url'] as String?,
      isPublished: json['is_published'] as bool? ?? false,
    );

Map<String, dynamic> _$TeacherEventDtoToJson(_TeacherEventDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'event_date': instance.eventDate,
      'cover_image_url': instance.coverImageUrl,
      'is_published': instance.isPublished,
    };
