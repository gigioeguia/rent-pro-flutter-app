import 'package:dio/dio.dart' as dio;

import '_crash_reporter.dart';

/// Interceptor de Dio que registra breadcrumbs HTTP saneados (sin bodies,
/// headers ni query params).
class CrashBreadcrumbInterceptor extends dio.Interceptor {
  CrashBreadcrumbInterceptor(this.reporter);

  final CrashReporter reporter;

  String _sanitizePath(Uri uri) {
    return uri.path.isEmpty ? '/' : uri.path;
  }

  @override
  void onResponse(
    dio.Response response,
    dio.ResponseInterceptorHandler handler,
  ) {
    if (reporter.isEnabled) {
      reporter.addBreadcrumb(
        'http',
        '${response.requestOptions.method} ${_sanitizePath(response.requestOptions.uri)}',
        data: <String, Object?>{
          'status_code': response.statusCode,
        },
        type: CrashBreadcrumbType.http,
      );
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(
    dio.DioException err,
    dio.ErrorInterceptorHandler handler,
  ) {
    if (reporter.isEnabled) {
      reporter.addBreadcrumb(
        'http',
        '${err.requestOptions.method} ${_sanitizePath(err.requestOptions.uri)}',
        data: <String, Object?>{
          'status_code': err.response?.statusCode,
        },
        type: CrashBreadcrumbType.http,
      );
    }
    super.onError(err, handler);
  }
}