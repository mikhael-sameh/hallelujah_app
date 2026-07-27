import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../storage/secure_token_storage.dart';

class AuthInterceptor extends Interceptor {
  final SecureTokenStorage _secureStorage;

  AuthInterceptor(this._secureStorage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final requestUri = Uri.tryParse(options.path);
    final baseUri = Uri.tryParse(ApiConstants.baseUrl);

    bool isLocal = true;
    if (requestUri != null && requestUri.isAbsolute && baseUri != null) {
      isLocal = requestUri.host == baseUri.host;
    }

    if (isLocal) {
      final token = await _secureStorage.getAccessToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }
}
