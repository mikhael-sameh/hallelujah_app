import 'package:dartz/dartz.dart';

import '../../../../core/error/exception_mapper.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/admin_church_entity.dart';
import '../../domain/entities/admin_user_entity.dart';
import '../../domain/entities/admin_ban_entity.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/remote/admin_remote_datasource.dart';
import '../models/admin_church_dto.dart';
import '../models/admin_user_dto.dart';
import '../models/admin_ban_dto.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource _remoteDataSource;

  AdminRepositoryImpl({required AdminRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Right(await call());
    } on AppException catch (e) {
      return Left(ExceptionMapper.toFailure(e));
    } catch (e, st) {
      // ignore: avoid_print
      print('[AdminRepository] Unexpected error: $e\n$st');
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<AdminChurchEntity>>> getChurches() async {
    return _guard<List<AdminChurchEntity>>(() async {
      final dtos = await _remoteDataSource.getChurches();
      return dtos.map((dto) => _mapChurchDto(dto)).toList();
    });
  }

  @override
  Future<Result<void>> verifyChurch(int churchId) async {
    return _guard<void>(() async {
      await _remoteDataSource.verifyChurch(churchId);
    });
  }

  @override
  Future<Result<List<AdminUserEntity>>> getUsers() async {
    return _guard<List<AdminUserEntity>>(() async {
      final dtos = await _remoteDataSource.getUsers();
      return dtos.map((dto) => _mapUserDto(dto)).toList();
    });
  }

  @override
  Future<Result<void>> assignRole(int userId, String role) async {
    return _guard<void>(() async {
      await _remoteDataSource.assignRole(userId, role);
    });
  }

  @override
  Future<Result<List<AdminBanEntity>>> getBans() async {
    return _guard<List<AdminBanEntity>>(() async {
      final dtos = await _remoteDataSource.getBans();
      return dtos.map((dto) => _mapBanDto(dto)).toList();
    });
  }

  @override
  Future<Result<void>> banUser(int userId, String reason, String duration) async {
    return _guard<void>(() async {
      await _remoteDataSource.banUser(userId, reason, duration);
    });
  }

  @override
  Future<Result<void>> unbanUser(int banId) async {
    return _guard<void>(() async {
      await _remoteDataSource.unbanUser(banId);
    });
  }

  // --- Mappers ---
  AdminChurchEntity _mapChurchDto(AdminChurchDto dto) => AdminChurchEntity(
        id: dto.id,
        name: dto.name,
        location: dto.location,
        description: dto.description,
        isVerified: dto.isVerified,
        memberCount: dto.memberCount,
      );

  AdminUserEntity _mapUserDto(AdminUserDto dto) => AdminUserEntity(
        id: dto.id,
        username: dto.username,
        email: dto.email,
        role: dto.role,
        isBanned: dto.isBanned,
        churchId: dto.churchId,
      );

  AdminBanEntity _mapBanDto(AdminBanDto dto) => AdminBanEntity(
        id: dto.id,
        userId: dto.userId,
        username: dto.username,
        reason: dto.reason,
        expiresAt: dto.expiresAt,
        isActive: dto.isActive,
      );
}
