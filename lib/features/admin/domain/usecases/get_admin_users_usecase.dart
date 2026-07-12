import '../../../../core/utils/either.dart';
import '../entities/admin_user_entity.dart';
import '../repositories/admin_repository.dart';

class GetAdminUsersUseCase {
  final AdminRepository _repository;

  GetAdminUsersUseCase(this._repository);

  Future<Result<List<AdminUserEntity>>> call() {
    return _repository.getUsers();
  }
}
