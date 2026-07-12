import '../../../../core/utils/either.dart';
import '../entities/user_session.dart';

abstract class AuthRepository {
  Future<Result<UserSession>> login(String email, String password);
  Future<Result<UserSession>> signup({
    required String username,
    required String email,
    required String password,
    String? phoneNumber,
  });
  Future<Result<void>> logout();
  Future<Result<UserSession?>> getStoredSession();
}
