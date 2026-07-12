import '../../../../core/utils/either.dart';
import '../repositories/admin_repository.dart';

class VerifyChurchUseCase {
  final AdminRepository _repository;

  VerifyChurchUseCase(this._repository);

  Future<Result<void>> call(int churchId) {
    return _repository.verifyChurch(churchId);
  }
}
