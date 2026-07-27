// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AssetDto _$AssetDtoFromJson(Map<String, dynamic> json) => _AssetDto(
  id: (json['id'] as num).toInt(),
  assetType: json['asset_type'] as String,
  originalFilename: json['original_filename'] as String,
  duration: (json['duration'] as num?)?.toDouble(),
  fileSize: (json['file_size'] as num).toInt(),
);

Map<String, dynamic> _$AssetDtoToJson(_AssetDto instance) => <String, dynamic>{
  'id': instance.id,
  'asset_type': instance.assetType,
  'original_filename': instance.originalFilename,
  'duration': instance.duration,
  'file_size': instance.fileSize,
};

_AssetUrlDto _$AssetUrlDtoFromJson(Map<String, dynamic> json) => _AssetUrlDto(
  url: json['url'] as String,
  mimeType: json['mime_type'] as String,
  fileSize: (json['file_size'] as num).toInt(),
);

Map<String, dynamic> _$AssetUrlDtoToJson(_AssetUrlDto instance) =>
    <String, dynamic>{
      'url': instance.url,
      'mime_type': instance.mimeType,
      'file_size': instance.fileSize,
    };
