import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_dto.freezed.dart';
part 'lesson_dto.g.dart';

@freezed
abstract class LessonDto with _$LessonDto {
  const factory LessonDto({
    required int id,
    required String title,
    String? description,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_by') required int createdBy,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _LessonDto;

  factory LessonDto.fromJson(Map<String, dynamic> json) => _$LessonDtoFromJson(json);
}
