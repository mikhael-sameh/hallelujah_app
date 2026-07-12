import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_event_dto.freezed.dart';
part 'teacher_event_dto.g.dart';

@freezed
abstract class TeacherEventDto with _$TeacherEventDto {
  const factory TeacherEventDto({
    required int id,
    required String title,
    String? description,
    @JsonKey(name: 'event_date') required String eventDate,
    @JsonKey(name: 'cover_image_url') String? coverImageUrl,
    @JsonKey(name: 'is_published', defaultValue: false) required bool isPublished,
  }) = _TeacherEventDto;

  factory TeacherEventDto.fromJson(Map<String, dynamic> json) => _$TeacherEventDtoFromJson(json);
}
