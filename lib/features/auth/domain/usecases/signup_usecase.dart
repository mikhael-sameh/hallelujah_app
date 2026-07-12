import '../../../../core/utils/either.dart';
import '../entities/user_session.dart';
import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  Future<Result<UserSession>> call({
    required String username,
    required String email,
    required String password,
    String? phoneNumber,
  }) {
    return repository.signup(
      username: username,
      email: email,
      password: password,
      phoneNumber: phoneNumber,
    );
  }
}
