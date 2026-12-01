import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:fdevs_fitkit/fdevs_fitkit.dart';
import 'package:flutter/foundation.dart' show kDebugMode, debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/core.dart' show DAPIEndpoints, httpErrorMessage, DioExceptionMessageX;
import '../secure_storage/_secure_storage_service.dart';
import '../crash_reporting/crash_reporting.dart';

export 'dart:convert' show jsonEncode, jsonDecode;
export 'dart:developer' show log;

export 'package:dio/dio.dart';

export '../global_event_listener/_global_event_listener.dart';

class HTTPDioClient {
  HTTPDioClient._({
    this.enableLogging = true,
    required this.prefs,
    required this.secureStorage,
    this.crashReporter,
  });

  final SharedPreferences prefs;
  final SecureStorageService secureStorage;
  final bool enableLogging;
  final CrashReporter? crashReporter;
  late dio.Dio restClient;

  final _logger = PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseBody: true,
    responseHeader: false,
    error: true,
    compact: true,
    maxWidth: 90,
    enabled: kDebugMode,
  );
  final _requestTimeout = const Duration(seconds: 20);

  static Future<HTTPDioClient> initClient({
    required SharedPreferences prefs,
    required SecureStorageService secureStorage,
    CrashReporter? crashReporter,
  }) async {
    try {
      final _i = HTTPDioClient._(
        prefs: prefs,
        secureStorage: secureStorage,
        enableLogging: kDebugMode,
        crashReporter: crashReporter,
      );

      _i.restClient = dio.Dio()
        ..options = dio.BaseOptions(
          baseUrl: DAPIEndpoints.apiURL,
          connectTimeout: _i._requestTimeout,
          headers: {"Accept": "application/json"},
        );

      final _token = await _i.secureStorage.read(SecureStorageService.authToken);
      if (_token != null) await _i.setToken(_token);

      if (_i.enableLogging) {
        _i.restClient.interceptors.add(_i._logger);
      }
      if (_i.crashReporter != null) {
        _i.restClient.interceptors.add(
          CrashBreadcrumbInterceptor(_i.crashReporter!),
        );
      }
      return _i;
    } catch (e) {
      debugPrint('Failed to initialize HTTPDioClient: $e');
      throw Exception('HTTPDioClient initialization error');
    }
  }

  String? _token;
  String? get token => _token;

  /// Authorization header for the current session.
  /// Returns an empty map when there is no token (never `Bearer null`).
  Map<String, String> get getAuthHeader {
    if (_token == null) return {};
    return {
      "Authorization": "Bearer $_token",
    };
  }

  Future<void> setToken(String value, [bool save = false]) async {
    if (save) {
      await secureStorage.write(SecureStorageService.authToken, value);
    }
    _token = value;
    restClient.options.headers['Authorization'] = 'Bearer $value';
  }

  Future<void> clearToken() async {
    _token = null;
    restClient.options.headers.remove('Authorization');
    await secureStorage.delete(SecureStorageService.authToken);
  }

  Future<Either<String, File>> downloadFile(
    String? urlPath, {
    void Function(int count, int total)? onReceiveProgress,
  }) async {
    if (urlPath == null || urlPath.isEmpty) {
      return Either.failure('Invalid file path.');
    }

    try {
      final fileName = urlPath
          .split('/')
          .lastWhere(
            (element) => element.isNotEmpty,
            orElse: () => 'file',
          );

      final tempDir = Directory.systemTemp;
      final file = File('${tempDir.path}/$fileName');

      final response = await restClient.download(
        urlPath,
        file.path,
        onReceiveProgress: onReceiveProgress,
      );

      if (response.statusCode == HttpStatus.ok) {
        return Either.success(file);
      } else {
        return Either.failure(
          'Failed to download file: ${response.statusMessage ?? 'Unknown error.'}',
        );
      }
    } on dio.DioException catch (e) {
      final errorMessage = e.errorMessage(fallback: 'Failed to download file! Please try again.');
      return Either.failure(errorMessage);
    } catch (e) {
      return Either.failure('Failed to download file: ${e.toString()}');
    }
  }
}

final httpDioClientProvider = Provider<HTTPDioClient>(
  (ref) => throw AssertionError(
    "HTTPDioClient is not initialized. Ensure it is overridden in the ProviderScope.",
  ),
);

// Special Types
typedef DioFormData = dio.FormData;
typedef DioOptions = dio.Options;
typedef DioResponse = dio.Response;
typedef DioRequestOptions = dio.RequestOptions;
typedef DioHeaders = dio.Headers;

extension DioFormExtension on Map<String, dynamic> {
  Future<DioFormData> getTypedData() async {
    List<MapEntry<String, dio.MultipartFile>> files = [];
    Map<String, dynamic> fields = {};

    for (var element in entries) {
      final _value = element.value;

      if (_value is File && _value.path.isNotEmpty || (_value is File? && _value?.path.isNotEmpty == true)) {
        files.add(
          MapEntry(
            element.key,
            await dio.MultipartFile.fromFile(_value!.path),
          ),
        );
      } else {
        fields[element.key] = _value;
      }
    }

    return DioFormData.fromMap(fields)..files.addAll(files);
  }

  Future<Map<String, String>> toCheckMap() async {
    final _map = <String, String>{};
    final dioFormData = await Future.microtask(getTypedData);

    for (var entry in dioFormData.fields) {
      _map[entry.key] = entry.value;
    }
    for (var fileEntry in dioFormData.files) {
      _map[fileEntry.key] = fileEntry.value.filename ?? '';
    }
    return _map;
  }
}

class AuthListener extends dio.Interceptor {
  AuthListener({required this.onRevoke});
  final Future<void> Function(String? failedToken) onRevoke;

  @override
  void onError(
    dio.DioException err,
    dio.ErrorInterceptorHandler handler,
  ) {
    final _response = err.response;
    final _reqOpt = _response?.requestOptions;
    if (_response?.statusCode == HttpStatus.unauthorized) {
      final _msg = httpErrorMessage(err, fallback: 'Unauthorized access');
      final _authHeader = _reqOpt?.headers['Authorization']?.toString();
      final _failedToken = _authHeader?.replaceFirst(
        RegExp(r'^Bearer\s*', caseSensitive: false),
        '',
      );
      onRevoke(_failedToken);
      return handler.reject(
        dio.DioException(
          requestOptions: _reqOpt ?? dio.RequestOptions(),
          error: Exception(_msg),
          message: _msg,
          response: _response,
        ),
      );
    }
    super.onError(err, handler);
  }
}
