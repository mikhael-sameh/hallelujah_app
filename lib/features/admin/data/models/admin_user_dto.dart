import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_user_dto.freezed.dart';
part 'admin_user_dto.g.dart';

@freezed
abstract class AdminUserDto with _$AdminUserDto {
  const factory AdminUserDto({
    required int id,
    required String username,
    required String email,
    required String role,
    @JsonKey(name: 'is_banned', defaultValue: false) required bool isBanned,
    @JsonKey(name: 'church_id') int? churchId,
  }) = _AdminUserDto;

  factory AdminUserDto.fromJson(Map<String, dynamic> json) => _$AdminUserDtoFromJson(json);
}
