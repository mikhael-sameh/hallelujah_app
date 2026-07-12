import '../../../../core/utils/either.dart';
import '../repositories/admin_repository.dart';

class AssignRoleUseCase {
  final AdminRepository _repository;

  AssignRoleUseCase(this._repository);

  Future<Result<void>> call(int userId, String role) {
    return _repository.assignRole(userId, role);
  }
}
