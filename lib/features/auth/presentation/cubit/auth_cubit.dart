import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_session_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final GetSessionUseCase _getSession;
  final LoginUseCase _login;
  final SignupUseCase _signup;
  final LogoutUseCase _logout;

  AuthCubit({
    required GetSessionUseCase getSession,
    required LoginUseCase login,
    required SignupUseCase signup,
    required LogoutUseCase logout,
  })  : _getSession = getSession,
        _login = login,
        _signup = signup,
        _logout = logout,
        super(const AuthState.initial());

  Future<void> checkSession() async {
    emit(const AuthState.loading());
    final result = await _getSession();
    result.fold(
      (failure) => emit(const AuthState.unauthenticated()),
      (session) {
        if (session != null) {
          emit(AuthState.authenticated(session));
        } else {
          emit(const AuthState.unauthenticated());
        }
      },
    );
  }

  Future<void> login(String email, String password) async {
    emit(const AuthState.loading());
    final result = await _login(email, password);
    result.fold(
      (failure) => emit(AuthState.failure(failure)),
      (session) => emit(AuthState.authenticated(session)),
    );
  }

  Future<void> signup({
    required String username,
    required String email,
    required String password,
    String? phoneNumber,
  }) async {
    emit(const AuthState.loading());
    final result = await _signup(
      username: username,
      email: email,
      password: password,
      phoneNumber: phoneNumber,
    );
    result.fold(
      (failure) => emit(AuthState.failure(failure)),
      (session) => emit(AuthState.authenticated(session)),
    );
  }

  Future<void> logout() async {
    emit(const AuthState.loading());
    await _logout();
    emit(const AuthState.unauthenticated());
  }
}
