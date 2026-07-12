import 'package:dartz/dartz.dart';

import '../../../../core/error/exception_mapper.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/storage/hive_cache.dart';
import '../../../../core/storage/prefs_storage.dart';
import '../../../../core/storage/secure_token_storage.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/user_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SecureTokenStorage _secureStorage;
  final PrefsStorage _prefsStorage;
  final HiveCache _hiveCache;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required SecureTokenStorage secureStorage,
    required PrefsStorage prefsStorage,
    required HiveCache hiveCache,
  })  : _remoteDataSource = remoteDataSource,
        _secureStorage = secureStorage,
        _prefsStorage = prefsStorage,
        _hiveCache = hiveCache;

  Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Right(await call());
    } on AppException catch (e) {
      return Left(ExceptionMapper.toFailure(e));
    } catch (e, st) {
      // ignore: avoid_print
      print('[AuthRepository] Unexpected error: $e\n$st');
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<UserSession>> login(String email, String password) async {
    return _guard(() async {
      final dto = await _remoteDataSource.login(email, password);
      await _secureStorage.saveTokens(
        accessToken: dto.accessToken,
        refreshToken: dto.refreshToken,
      );
      await _prefsStorage.saveUserSession(dto.userId, dto.role);

      return UserSession(
        userId: dto.userId,
        role: UserRole.fromString(dto.role),
        accessToken: dto.accessToken,
        refreshToken: dto.refreshToken,
      );
    });
  }

  @override
  Future<Result<UserSession>> signup({
    required String username,
    required String email,
    required String password,
    String? phoneNumber,
  }) async {
    return _guard(() async {
      final dto = await _remoteDataSource.signup(
        username: username,
        email: email,
        password: password,
        phoneNumber: phoneNumber,
      );
      await _secureStorage.saveTokens(
        accessToken: dto.accessToken,
        refreshToken: dto.refreshToken,
      );
      await _prefsStorage.saveUserSession(dto.userId, dto.role);

      return UserSession(
        userId: dto.userId,
        role: UserRole.fromString(dto.role),
        accessToken: dto.accessToken,
        refreshToken: dto.refreshToken,
      );
    });
  }

  @override
  Future<Result<void>> logout() async {
    return _guard(() async {
      final refreshToken = await _secureStorage.getRefreshToken();
      if (refreshToken != null) {
        try {
          await _remoteDataSource.logout(refreshToken);
        } catch (_) {
          // Ignore server errors on logout
        }
      }

      await _secureStorage.clearTokens();
      await _prefsStorage.clearUserSession();
      await _hiveCache.clearAllBoxes();
    });
  }

  @override
  Future<Result<UserSession?>> getStoredSession() async {
    return _guard(() async {
      final accessToken = await _secureStorage.getAccessToken();
      final refreshToken = await _secureStorage.getRefreshToken();
      final userId = _prefsStorage.getUserId();
      final roleStr = _prefsStorage.getUserRole();

      if (accessToken != null && refreshToken != null && userId != null && roleStr != null) {
        return UserSession(
          userId: userId,
          role: UserRole.fromString(roleStr),
          accessToken: accessToken,
          refreshToken: refreshToken,
        );
      }
      return null;
    });
  }
}
