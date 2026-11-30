import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';

/// Builds an [HTTPDioClient] with mocked preferences and secure storage.
///
/// Does NOT call [TestWidgetsFlutterBinding.ensureInitialized]; the caller
/// must do so before invoking this helper.
Future<HTTPDioClient> makeHttpClient({Dio? dio}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final client = await HTTPDioClient.initClient(
    prefs: prefs,
    secureStorage: SecureStorageService.memory(),
  );
  await client.clearToken();
  if (dio != null) {
    client.restClient = dio;
  }
  return client;
}

/// Builds a [Dio] instance whose interceptor resolves with a canned 200
/// response unless [onRequest] is provided.
Dio makeMockDio({
  void Function(RequestOptions options, RequestInterceptorHandler handler)? onRequest,
}) {
  final dio = Dio();
  if (onRequest == null) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(
            Response(
              requestOptions: options,
              data: {'message': 'ok'},
              statusCode: 200,
            ),
          );
        },
      ),
    );
  } else {
    dio.interceptors.add(InterceptorsWrapper(onRequest: onRequest));
  }
  return dio;
}

/// Builds a [ProviderContainer] overriding [httpDioClientProvider] with
/// [client] (when provided) plus any extra [overrides].
///
/// The caller is responsible for disposing the returned container
/// (e.g. via `addTearDown(container.dispose)`).
ProviderContainer makeContainer({
  HTTPDioClient? client,
  List<Override> overrides = const [],
}) {
  final allOverrides = <Override>[
    if (client != null) httpDioClientProvider.overrideWithValue(client),
    ...overrides,
  ];
  return ProviderContainer(overrides: allOverrides, retry: (retryCount, error) => null);
}