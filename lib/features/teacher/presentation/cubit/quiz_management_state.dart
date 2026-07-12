import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/teacher_quiz_entity.dart';

part 'quiz_management_state.freezed.dart';

@freezed
class QuizManagementState with _$QuizManagementState {
  const factory QuizManagementState.initial() = _Initial;
  const factory QuizManagementState.loading() = _Loading;
  const factory QuizManagementState.loaded(List<TeacherQuizEntity> quizzes) = _Loaded;
  const factory QuizManagementState.error(Failure failure) = _Error;
}
