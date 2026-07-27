import 'package:freezed_annotation/freezed_annotation.dart';

part 'asset_dto.freezed.dart';
part 'asset_dto.g.dart';

@freezed
abstract class AssetDto with _$AssetDto {
  const factory AssetDto({
    required int id,
    @JsonKey(name: 'asset_type') required String assetType,
    @JsonKey(name: 'original_filename') required String originalFilename,
    double? duration,
    @JsonKey(name: 'file_size') required int fileSize,
  }) = _AssetDto;

  factory AssetDto.fromJson(Map<String, dynamic> json) => _$AssetDtoFromJson(json);
}

@freezed
abstract class AssetUrlDto with _$AssetUrlDto {
  const factory AssetUrlDto({
    required String url,
    @JsonKey(name: 'mime_type') required String mimeType,
    @JsonKey(name: 'file_size') required int fileSize,
  }) = _AssetUrlDto;

  factory AssetUrlDto.fromJson(Map<String, dynamic> json) => _$AssetUrlDtoFromJson(json);
}
