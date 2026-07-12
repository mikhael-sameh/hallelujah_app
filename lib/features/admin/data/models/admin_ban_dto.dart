import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_ban_dto.freezed.dart';
part 'admin_ban_dto.g.dart';

@freezed
abstract class AdminBanDto with _$AdminBanDto {
  const factory AdminBanDto({
    required int id,
    @JsonKey(name: 'user_id') required int userId,
    required String username,
    required String reason,
    @JsonKey(name: 'expires_at') required String expiresAt,
    @JsonKey(name: 'is_active', defaultValue: true) required bool isActive,
  }) = _AdminBanDto;

  factory AdminBanDto.fromJson(Map<String, dynamic> json) => _$AdminBanDtoFromJson(json);
}
