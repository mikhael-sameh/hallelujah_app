// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_ban_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminBanDto _$AdminBanDtoFromJson(Map<String, dynamic> json) => _AdminBanDto(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  username: json['username'] as String,
  reason: json['reason'] as String,
  expiresAt: json['expires_at'] as String,
  isActive: json['is_active'] as bool? ?? true,
);

Map<String, dynamic> _$AdminBanDtoToJson(_AdminBanDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'username': instance.username,
      'reason': instance.reason,
      'expires_at': instance.expiresAt,
      'is_active': instance.isActive,
    };
