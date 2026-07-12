import '../../../../core/utils/either.dart';
import '../entities/user_session.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Result<UserSession>> call(String email, String password) {
    return repository.login(email, password);
  }
}
