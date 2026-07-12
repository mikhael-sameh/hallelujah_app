import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/quiz_entity.dart';

part 'quizzes_state.freezed.dart';

@freezed
sealed class QuizzesState with _$QuizzesState {
  const factory QuizzesState.initial() = _Initial;
  const factory QuizzesState.loading() = _Loading;
  const factory QuizzesState.loaded(List<QuizEntity> quizzes) = _Loaded;
  const factory QuizzesState.error(Failure failure) = _Error;
}
