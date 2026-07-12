// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_church_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminChurchDto _$AdminChurchDtoFromJson(Map<String, dynamic> json) =>
    _AdminChurchDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      location: json['location'] as String,
      description: json['description'] as String?,
      isVerified: json['is_verified'] as bool? ?? false,
      memberCount: (json['member_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AdminChurchDtoToJson(_AdminChurchDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
      'description': instance.description,
      'is_verified': instance.isVerified,
      'member_count': instance.memberCount,
    };
