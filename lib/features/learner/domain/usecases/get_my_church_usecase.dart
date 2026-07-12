import '../../../../core/utils/either.dart';
import '../entities/church_entity.dart';
import '../repositories/learner_repository.dart';

class GetMyChurchUseCase {
  final LearnerRepository _repository;

  GetMyChurchUseCase(this._repository);

  Future<Result<ChurchEntity>> call({bool forceRefresh = false}) {
    return _repository.getMyChurch(forceRefresh: forceRefresh);
  }
}
