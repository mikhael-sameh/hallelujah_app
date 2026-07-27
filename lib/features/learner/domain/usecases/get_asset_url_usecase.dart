import '../../../../core/utils/either.dart';
import '../entities/asset_entity.dart';
import '../repositories/learner_repository.dart';

class GetAssetUrlUseCase {
  final LearnerRepository _repository;

  GetAssetUrlUseCase(this._repository);

  Future<Result<AssetUrlEntity>> call(int assetId) {
    return _repository.getAssetUrl(assetId);
  }
}
