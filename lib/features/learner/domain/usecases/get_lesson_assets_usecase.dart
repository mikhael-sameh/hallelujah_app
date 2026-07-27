import '../../../../core/utils/either.dart';
import '../entities/asset_entity.dart';
import '../repositories/learner_repository.dart';

class GetLessonAssetsUseCase {
  final LearnerRepository _repository;

  GetLessonAssetsUseCase(this._repository);

  Future<Result<List<AssetEntity>>> call(int lessonId) {
    return _repository.getLessonAssets(lessonId);
  }
}
