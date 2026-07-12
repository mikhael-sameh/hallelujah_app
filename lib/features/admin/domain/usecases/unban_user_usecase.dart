import '../../../../core/utils/either.dart';
import '../repositories/admin_repository.dart';

class UnbanUserUseCase {
  final AdminRepository _repository;

  UnbanUserUseCase(this._repository);

  Future<Result<void>> call(int banId) {
    return _repository.unbanUser(banId);
  }
}
