import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/lesson_entity.dart';

part 'lessons_state.freezed.dart';

@freezed
sealed class LessonsState with _$LessonsState {
  const factory LessonsState.initial() = _Initial;
  const factory LessonsState.loading() = _Loading;
  const factory LessonsState.loaded(List<LessonEntity> lessons) = _Loaded;
  const factory LessonsState.error(Failure failure) = _Error;
}
