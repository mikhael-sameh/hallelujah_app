import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_dto.freezed.dart';
part 'quiz_dto.g.dart';

@freezed
abstract class QuizDto with _$QuizDto {
  const factory QuizDto({
    required int id,
    @JsonKey(name: 'church_id') required int churchId,
    required String title,
    @JsonKey(name: 'quiz_url') required String quizUrl,
    @JsonKey(name: 'total_score') required int totalScore,
    @JsonKey(name: 'has_points') required bool hasPoints,
    required int points,
    @JsonKey(name: 'open_at') required DateTime openAt,
    @JsonKey(name: 'close_at') required DateTime closeAt,
    required double duration,
    @JsonKey(name: 'created_by') required int createdBy,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _QuizDto;

  factory QuizDto.fromJson(Map<String, dynamic> json) => _$QuizDtoFromJson(json);
}
