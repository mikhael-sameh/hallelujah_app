import '../../../../core/utils/either.dart';
import '../entities/user_session.dart';
import '../repositories/auth_repository.dart';

class GetSessionUseCase {
  final AuthRepository repository;

  GetSessionUseCase(this.repository);

  Future<Result<UserSession?>> call() {
    return repository.getStoredSession();
  }
}
