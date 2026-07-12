import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_lesson_dto.freezed.dart';
part 'teacher_lesson_dto.g.dart';

@freezed
abstract class TeacherLessonDto with _$TeacherLessonDto {
  const factory TeacherLessonDto({
    required int id,
    required String title,
    String? description,
    String? content,
    @JsonKey(name: 'cover_image_url') String? coverImageUrl,
    @JsonKey(name: 'watcher_count', defaultValue: 0) required int watcherCount,
  }) = _TeacherLessonDto;

  factory TeacherLessonDto.fromJson(Map<String, dynamic> json) => _$TeacherLessonDtoFromJson(json);
}
