import 'package:dio/dio.dart';
import '../../models/admin_church_dto.dart';
import '../../models/admin_user_dto.dart';
import '../../models/admin_ban_dto.dart';

abstract class AdminRemoteDataSource {
  Future<List<AdminChurchDto>> getChurches();
  Future<void> verifyChurch(int churchId);

  Future<List<AdminUserDto>> getUsers();
  Future<void> assignRole(int userId, String role);

  Future<List<AdminBanDto>> getBans();
  Future<void> banUser(int userId, String reason, String duration);
  Future<void> unbanUser(int banId);
}

class AdminRemoteDataSourceImpl implements AdminRemoteDataSource {
  final Dio _dio;

  AdminRemoteDataSourceImpl(this._dio);

  @override
  Future<List<AdminChurchDto>> getChurches() async {
    final response = await _dio.get('/admin/churches');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => AdminChurchDto.fromJson(json)).toList();
  }

  @override
  Future<void> verifyChurch(int churchId) async {
    await _dio.post('/admin/churches/$churchId/verify');
  }

  @override
  Future<List<AdminUserDto>> getUsers() async {
    final response = await _dio.get('/admin/users');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => AdminUserDto.fromJson(json)).toList();
  }

  @override
  Future<void> assignRole(int userId, String role) async {
    await _dio.patch('/admin/users/$userId/role', data: {'role': role});
  }

  @override
  Future<List<AdminBanDto>> getBans() async {
    final response = await _dio.get('/admin/bans');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => AdminBanDto.fromJson(json)).toList();
  }

  @override
  Future<void> banUser(int userId, String reason, String duration) async {
    await _dio.post('/admin/bans', data: {
      'user_id': userId,
      'reason': reason,
      'duration': duration,
    });
  }

  @override
  Future<void> unbanUser(int banId) async {
    await _dio.post('/admin/bans/$banId/unban');
  }
}
