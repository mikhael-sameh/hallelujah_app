// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminUserDto _$AdminUserDtoFromJson(Map<String, dynamic> json) =>
    _AdminUserDto(
      id: (json['id'] as num).toInt(),
      username: json['username'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      isBanned: json['is_banned'] as bool? ?? false,
      churchId: (json['church_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AdminUserDtoToJson(_AdminUserDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'role': instance.role,
      'is_banned': instance.isBanned,
      'church_id': instance.churchId,
    };
