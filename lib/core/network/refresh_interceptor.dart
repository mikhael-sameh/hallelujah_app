import 'package:dio/dio.dart';
import '../storage/secure_token_storage.dart';

class RefreshInterceptor extends Interceptor {
  final Dio Function() _getDio;
  final SecureTokenStorage _secureStorage;

  RefreshInterceptor(this._getDio, this._secureStorage);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final refreshToken = await _secureStorage.getRefreshToken();
      if (refreshToken == null) {
        return handler.next(err);
      }

      try {
        final dio = _getDio();
        final refreshDio = Dio(BaseOptions(baseUrl: dio.options.baseUrl));
        final response = await refreshDio.post(
          '/auth/refresh',
          data: {'refresh_token': refreshToken},
        );

        final newAccessToken = response.data['data']['access_token'];
        
        await _secureStorage.saveTokens(
          accessToken: newAccessToken,
          refreshToken: refreshToken,
        );

        final requestOptions = err.requestOptions;
        requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';

        final cloneReq = await _getDio().fetch(requestOptions);
        return handler.resolve(cloneReq);
      } catch (e) {
        await _secureStorage.clearTokens();
        return handler.next(err);
      }
    }

    handler.next(err);
  }
}
