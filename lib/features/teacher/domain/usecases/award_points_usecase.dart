import '../../../../core/utils/either.dart';
import '../repositories/teacher_repository.dart';

class AwardPointsUseCase {
  final TeacherRepository _repository;

  AwardPointsUseCase(this._repository);

  Future<Result<void>> call(int learnerId, int points) {
    return _repository.awardPointsToLearner(learnerId, points);
  }
}
