import 'package:dio/dio.dart';

import '../../errors/app_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.error is AppException) {
      handler.next(err);
      return;
    }

    final statusCode = err.response?.statusCode;
    final code = statusCode?.toString();
    final AppException appException;
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        appException = const NetworkException('Connection timed out.');
      case DioExceptionType.transformTimeout:
        appException = const ServerException('Response processing timed out.');
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        appException = const NetworkException(
          'Unable to connect to the server.',
        );
      case DioExceptionType.badResponse:
        appException = statusCode == 401 || statusCode == 403
            ? AuthException(
                'Authentication or authorization failed.',
                code: code,
              )
            : ServerException('The server rejected the request.', code: code);
      case DioExceptionType.cancel:
        appException = const ServerException('Request cancelled.');
      case DioExceptionType.unknown:
        appException = const ServerException('An unexpected error occurred.');
    }
    handler.next(err.copyWith(error: appException));
  }
}
