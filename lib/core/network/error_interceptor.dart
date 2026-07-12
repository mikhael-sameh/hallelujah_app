import 'package:dio/dio.dart';
import '../error/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppException appException;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        appException = const NetworkException('No internet connection');
        break;
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        final data = err.response?.data;
        String message = 'Unexpected error occurred';

        if (data is Map<String, dynamic>) {
          if (data['detail'] is String) {
            message = data['detail'];
          } else if (data['message'] is String) {
            message = data['message'];
          }
        }

        if (statusCode == 401) {
          appException = UnauthorizedException(message);
        } else if (statusCode == 403) {
          appException = ForbiddenException(message);
        } else if (statusCode == 404) {
          appException = NotFoundException(message);
        } else if (statusCode == 409) {
          appException = ConflictException(message);
        } else if (statusCode == 422) {
          appException = ValidationException(message);
        } else if (statusCode != null && statusCode >= 500) {
          appException = const ServerException('Internal server error');
        } else {
          appException = UnknownException(message);
        }
        break;
      default:
        appException = const UnknownException('An unknown network error occurred');
    }

    handler.next(err.copyWith(error: appException));
  }
}
