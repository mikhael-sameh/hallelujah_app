import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_learner_dto.freezed.dart';
part 'teacher_learner_dto.g.dart';

@freezed
abstract class TeacherLearnerDto with _$TeacherLearnerDto {
  const factory TeacherLearnerDto({
    required int id,
    required String username,
    required String email,
    @JsonKey(name: 'total_points', defaultValue: 0) required int totalPoints,
    @JsonKey(name: 'current_streak', defaultValue: 0) required int currentStreak,
    @JsonKey(name: 'profile_image_url') String? profileImageUrl,
  }) = _TeacherLearnerDto;

  factory TeacherLearnerDto.fromJson(Map<String, dynamic> json) => _$TeacherLearnerDtoFromJson(json);
}
