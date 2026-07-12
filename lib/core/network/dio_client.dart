import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import 'auth_interceptor.dart';
import 'error_interceptor.dart';
import 'refresh_interceptor.dart';

Dio createDio(
  AuthInterceptor authInterceptor,
  RefreshInterceptor refreshInterceptor,
  ErrorInterceptor errorInterceptor,
) {
  final dio = Dio(BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: ApiConstants.connectTimeout,
    receiveTimeout: ApiConstants.receiveTimeout,
  ));

  dio.interceptors.addAll([
    authInterceptor,
    refreshInterceptor,
    errorInterceptor,
  ]);

  return dio;
}
