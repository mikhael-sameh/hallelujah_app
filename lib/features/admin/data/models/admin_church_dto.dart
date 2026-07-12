import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_church_dto.freezed.dart';
part 'admin_church_dto.g.dart';

@freezed
abstract class AdminChurchDto with _$AdminChurchDto {
  const factory AdminChurchDto({
    required int id,
    required String name,
    required String location,
    String? description,
    @JsonKey(name: 'is_verified', defaultValue: false) required bool isVerified,
    @JsonKey(name: 'member_count', defaultValue: 0) required int memberCount,
  }) = _AdminChurchDto;

  factory AdminChurchDto.fromJson(Map<String, dynamic> json) => _$AdminChurchDtoFromJson(json);
}
