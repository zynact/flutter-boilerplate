import 'package:dio/dio.dart';

import '../../../providers/data_provider.dart';
import '../../errors/app_exception.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._dio, this._dataProvider);

  static const skipAuth = 'skipAuth';
  static const _sessionId = 'authSessionId';
  static const _token = 'authToken';
  static const _retried = 'authRetried';

  final Dio _dio;
  final DataProvider _dataProvider;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final base = Uri.tryParse(_dio.options.baseUrl);
    final uri = options.uri;
    final token = _dataProvider.accessToken;
    if (options.extra[_retried] == true &&
        (options.extra[_sessionId] != _dataProvider.sessionId ||
            token == null)) {
      handler.reject(
        DioException(requestOptions: options, type: DioExceptionType.cancel),
      );
      return;
    }

    // Only attach session credentials to the configured backend.
    if (options.extra[skipAuth] != true &&
        base != null &&
        (base.scheme == 'https' || base.scheme == 'http') &&
        base.hasAuthority &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.hasAuthority &&
        uri.origin == base.origin &&
        token != null) {
      options.followRedirects = false;
      options.headers['Authorization'] = 'Bearer $token';
      options.extra[_sessionId] = _dataProvider.sessionId;
      options.extra[_token] = token;
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    final token = request.extra[_token];
    final sessionId = request.extra[_sessionId];

    if (err.response?.statusCode != 401 ||
        request.extra[_retried] == true ||
        token is! String ||
        sessionId is! int ||
        request.cancelToken?.isCancelled == true) {
      handler.next(err);
      return;
    }

    try {
      final refreshed = await _dataProvider.refreshAccessToken(
        token,
        sessionId,
      );
      if (refreshed == null ||
          sessionId != _dataProvider.sessionId ||
          request.cancelToken?.isCancelled == true ||
          request.data is Stream ||
          request.data is FormData) {
        handler.next(err);
        return;
      }
      final response = await _dio.fetch<dynamic>(
        request.copyWith(
          headers: {...request.headers, 'Authorization': 'Bearer $refreshed'},
          extra: {...request.extra, _retried: true},
        ),
      );
      handler.resolve(response);
    } on DioException catch (error) {
      handler.next(error);
    } on AppException catch (error) {
      handler.next(err.copyWith(error: error));
    } catch (_) {
      handler.next(
        err.copyWith(
          error: const ServerException('Unable to refresh the session.'),
        ),
      );
    }
  }
}
