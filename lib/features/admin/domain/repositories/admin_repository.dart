import '../../../../core/utils/either.dart';
import '../entities/admin_church_entity.dart';
import '../entities/admin_user_entity.dart';
import '../entities/admin_ban_entity.dart';

abstract class AdminRepository {
  // Churches
  Future<Result<List<AdminChurchEntity>>> getChurches();
  Future<Result<void>> verifyChurch(int churchId);

  // Users
  Future<Result<List<AdminUserEntity>>> getUsers();
  Future<Result<void>> assignRole(int userId, String role);

  // Bans
  Future<Result<List<AdminBanEntity>>> getBans();
  Future<Result<void>> banUser(int userId, String reason, String duration);
  Future<Result<void>> unbanUser(int banId);
}
