import '../../../../core/utils/either.dart';
import '../repositories/admin_repository.dart';

class BanUserUseCase {
  final AdminRepository _repository;

  BanUserUseCase(this._repository);

  Future<Result<void>> call(int userId, String reason, String duration) {
    return _repository.banUser(userId, reason, duration);
  }
}
