// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_learner_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeacherLearnerDto _$TeacherLearnerDtoFromJson(Map<String, dynamic> json) =>
    _TeacherLearnerDto(
      id: (json['id'] as num).toInt(),
      username: json['username'] as String,
      email: json['email'] as String,
      totalPoints: (json['total_points'] as num?)?.toInt() ?? 0,
      currentStreak: (json['current_streak'] as num?)?.toInt() ?? 0,
      profileImageUrl: json['profile_image_url'] as String?,
    );

Map<String, dynamic> _$TeacherLearnerDtoToJson(_TeacherLearnerDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'total_points': instance.totalPoints,
      'current_streak': instance.currentStreak,
      'profile_image_url': instance.profileImageUrl,
    };
