import '../../../../core/utils/either.dart';
import '../entities/profile_entity.dart';
import '../repositories/learner_repository.dart';

class GetProfileUseCase {
  final LearnerRepository _repository;

  GetProfileUseCase(this._repository);

  Future<Result<ProfileEntity>> call({bool forceRefresh = false}) {
    return _repository.getProfile(forceRefresh: forceRefresh);
  }
}
