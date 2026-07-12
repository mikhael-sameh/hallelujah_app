import 'package:dio/dio.dart';
import '../../models/login_response_dto.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseDto> login(String email, String password);
  Future<LoginResponseDto> signup({
    required String username,
    required String email,
    required String password,
    String? phoneNumber,
  });
  Future<void> logout(String refreshToken);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<LoginResponseDto> login(String email, String password) async {
    final response = await _dio.post(
      '/auth/login',
      data: {'username': email, 'password': password},
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    return LoginResponseDto.fromJson(response.data);
  }

  @override
  Future<LoginResponseDto> signup({
    required String username,
    required String email,
    required String password,
    String? phoneNumber,
  }) async {
    final response = await _dio.post(
      '/auth/signup',
      data: {
        'username': username,
        'email': email,
        'password': password,
        'phone_number': phoneNumber,
      },
    );
    return LoginResponseDto.fromJson(response.data['data']);
  }

  @override
  Future<void> logout(String refreshToken) async {
    await _dio.post(
      '/auth/logout',
      data: {'refresh_token': refreshToken},
    );
  }
}
