import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_quiz_dto.freezed.dart';
part 'teacher_quiz_dto.g.dart';

@freezed
abstract class TeacherQuizDto with _$TeacherQuizDto {
  const factory TeacherQuizDto({
    required int id,
    required String title,
    String? description,
    @JsonKey(name: 'total_questions', defaultValue: 0) required int totalQuestions,
    @JsonKey(name: 'is_published', defaultValue: false) required bool isPublished,
  }) = _TeacherQuizDto;

  factory TeacherQuizDto.fromJson(Map<String, dynamic> json) => _$TeacherQuizDtoFromJson(json);
}
