import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/teacher_learner_entity.dart';

part 'learner_management_state.freezed.dart';

@freezed
sealed class LearnerManagementState with _$LearnerManagementState {
  const factory LearnerManagementState.initial() = _Initial;
  const factory LearnerManagementState.loading() = _Loading;
  const factory LearnerManagementState.loaded(List<TeacherLearnerEntity> learners) = _Loaded;
  const factory LearnerManagementState.error(Failure failure) = _Error;
}
