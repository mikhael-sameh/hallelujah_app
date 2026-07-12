// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventDto _$EventDtoFromJson(Map<String, dynamic> json) => _EventDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  dateTime: DateTime.parse(json['date_time'] as String),
  churchId: (json['church_id'] as num).toInt(),
  createdBy: (json['created_by'] as num).toInt(),
  hasPoints: json['has_points'] as bool,
  points: (json['points'] as num).toInt(),
  imageUrl: json['image_url'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  repeatedEventId: (json['repeated_event_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$EventDtoToJson(_EventDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'date_time': instance.dateTime.toIso8601String(),
  'church_id': instance.churchId,
  'created_by': instance.createdBy,
  'has_points': instance.hasPoints,
  'points': instance.points,
  'image_url': instance.imageUrl,
  'created_at': instance.createdAt.toIso8601String(),
  'repeated_event_id': instance.repeatedEventId,
};
