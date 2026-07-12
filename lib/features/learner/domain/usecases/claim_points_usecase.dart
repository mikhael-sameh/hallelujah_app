import '../../../../core/utils/either.dart';
import '../repositories/learner_repository.dart';

class ClaimPointsUseCase {
  final LearnerRepository _repository;

  ClaimPointsUseCase(this._repository);

  Future<Result<void>> call() {
    return _repository.claimPoints();
  }
}
