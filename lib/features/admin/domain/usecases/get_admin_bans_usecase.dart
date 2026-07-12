import '../../../../core/utils/either.dart';
import '../entities/admin_ban_entity.dart';
import '../repositories/admin_repository.dart';

class GetAdminBansUseCase {
  final AdminRepository _repository;

  GetAdminBansUseCase(this._repository);

  Future<Result<List<AdminBanEntity>>> call() {
    return _repository.getBans();
  }
}
