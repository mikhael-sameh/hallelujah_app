import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_learners_usecase.dart';
import '../../domain/usecases/award_points_usecase.dart';
import 'learner_management_state.dart';

class LearnerManagementCubit extends Cubit<LearnerManagementState> {
  final GetLearnersUseCase _getLearners;
  final AwardPointsUseCase _awardPoints;

  LearnerManagementCubit({
    required GetLearnersUseCase getLearners,
    required AwardPointsUseCase awardPoints,
  })  : _getLearners = getLearners,
        _awardPoints = awardPoints,
        super(const LearnerManagementState.initial());

  Future<void> fetchLearners() async {
    emit(const LearnerManagementState.loading());
    final result = await _getLearners();
    result.fold(
      (failure) => emit(LearnerManagementState.error(failure)),
      (learners) => emit(LearnerManagementState.loaded(learners)),
    );
  }

  Future<void> awardPoints(int learnerId, int points) async {
    final result = await _awardPoints(learnerId, points);
    result.fold(
      (failure) => emit(LearnerManagementState.error(failure)),
      (_) => fetchLearners(),
    );
  }
}
