import '../../../../core/utils/either.dart';
import '../entities/church_entity.dart';
import '../repositories/learner_repository.dart';

class JoinChurchUseCase {
  final LearnerRepository _repository;

  JoinChurchUseCase(this._repository);

  Future<Result<ChurchEntity>> call(String inviteCode) {
    return _repository.joinChurch(inviteCode);
  }
}
