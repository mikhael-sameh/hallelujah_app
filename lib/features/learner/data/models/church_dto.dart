import 'package:freezed_annotation/freezed_annotation.dart';

part 'church_dto.freezed.dart';
part 'church_dto.g.dart';

@freezed
abstract class ChurchDto with _$ChurchDto {
  const factory ChurchDto({
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'image_url') String? imageUrl,
  }) = _ChurchDto;

  factory ChurchDto.fromJson(Map<String, dynamic> json) => _$ChurchDtoFromJson(json);
}
