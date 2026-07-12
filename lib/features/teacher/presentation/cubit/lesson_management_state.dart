import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/teacher_lesson_entity.dart';

part 'lesson_management_state.freezed.dart';

@freezed
sealed class LessonManagementState with _$LessonManagementState {
  const factory LessonManagementState.initial() = _Initial;
  const factory LessonManagementState.loading() = _Loading;
  const factory LessonManagementState.loaded(List<TeacherLessonEntity> lessons) = _Loaded;
  const factory LessonManagementState.error(Failure failure) = _Error;
}
