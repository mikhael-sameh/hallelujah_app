import '../../../../core/utils/either.dart';
import '../entities/admin_church_entity.dart';
import '../repositories/admin_repository.dart';

class GetAdminChurchesUseCase {
  final AdminRepository _repository;

  GetAdminChurchesUseCase(this._repository);

  Future<Result<List<AdminChurchEntity>>> call() {
    return _repository.getChurches();
  }
}
