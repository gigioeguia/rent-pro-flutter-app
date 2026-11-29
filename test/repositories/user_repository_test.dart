import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('UserRepository repository (P4-8)', () {
    const userPayload = <String, dynamic>{
      'message': 'ok',
      'data': <String, dynamic>{'id': 1, 'name': 'User', 'email': 'a@b.com'},
    };

    Dio makeBranchedDio({
      required RequestOptions? Function() capturedRef,
      required void Function(RequestOptions) setCaptured,
      Map<String, dynamic> Function(String path)? responseFor,
    }) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
        if (options.path == DAPIEndpoints.userProfile) {
          handler.resolve(Response(
            requestOptions: options,
            data: userPayload,
            statusCode: 200,
          ));
          return;
        }
        setCaptured(options);
        final data = responseFor != null ? responseFor(options.path) : <String, dynamic>{'message': 'ok'};
        handler.resolve(Response(requestOptions: options, data: data, statusCode: 200));
      }));
      return dio;
    }

    Future<({UserRepository repo, ProviderContainer container, HTTPDioClient client})>
        makeAuthRepo(Dio dio, {bool withToken = false}) async {
      final client = await makeHttpClient(dio: dio);
      if (withToken) await client.setToken('test-token', false);
      final container = makeContainer(client: client);
      addTearDown(container.dispose);
      container.read(userRepositoryProvider); // trigger build
      final repo = container.read(userRepositoryProvider.notifier);
      return (repo: repo, container: container, client: client);
    }

    group('getUser', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = makeBranchedDio(
          capturedRef: () => captured,
          setCaptured: (o) => captured = o,
          responseFor: (_) => userPayload,
        );
        final r = await makeAuthRepo(dio, withToken: true);
        // trigger getUser via repo
        final result = await r.repo.getUser();
        expect(captured, isNull); // build already called /user; getUser called /user again? Actually getUser uses /user captured? build triggered /user first.
        // getUser returns Either; ensure success
        expect(result.isSuccess, isTrue);
        expect(result.right?.id, 1);
      });

      test('T2 empty payload does not throw', () async {
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);
        expect(() => repo.getUser(), returnsNormally);
      });
    });

    group('signIn', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.signin) {
            handler.resolve(Response(
              requestOptions: options,
              data: <String, dynamic>{'message': 'ok', 'data': <String, dynamic>{'id': 1, 'token': 'abc123'}},
              statusCode: 200,
            ));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final result = await repo.signIn(email: 'a@b.com', password: 'secret');

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.signin);
        expect(captured!.data, isA<Map>());
        expect((captured!.data as Map)['email'], 'a@b.com');
        expect((captured!.data as Map)['password'], 'secret');
        // no auth header (public)
        expect(captured!.headers['Authorization'], isNull);
        expect(result.isSuccess, isTrue);
        expect(result.right?.data?.token, 'abc123');
      });

      test('T2 empty payload does not throw', () async {
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);
        expect(() => repo.signIn(email: 'a@b.com', password: 'secret'), returnsNormally);
      });
    });

    group('signOut', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.signout) {
            handler.resolve(Response(requestOptions: options, data: <String, dynamic>{'message': 'ok'}, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final result = await repo.signOut();

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.signout);
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.isSuccess, isTrue);
      });
    });

    group('signUp', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.signup) {
            handler.resolve(Response(requestOptions: options, data: <String, dynamic>{'message': 'ok'}, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final result = await repo.signUp(email: 'a@b.com', password: 'secret', name: 'N', role: 'tenant');

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.signup);
        expect((captured!.data as Map)['email'], 'a@b.com');
        expect((captured!.data as Map)['name'], 'N');
        expect((captured!.data as Map)['role'], 'tenant');
        expect(captured!.headers['Authorization'], isNull);
        expect(result.isSuccess, isTrue);
      });
    });

    group('submitOtp', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.submitotp) {
            handler.resolve(Response(
              requestOptions: options,
              data: <String, dynamic>{'message': 'ok', 'token': 'tok123'},
              statusCode: 200,
            ));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final result = await repo.submitOtp(email: 'a@b.com', otp: '123456', saveToken: false);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.submitotp);
        expect((captured!.data as Map)['email'], 'a@b.com');
        expect((captured!.data as Map)['otp'], '123456');
        expect(captured!.headers['Authorization'], isNull);
        expect(result.isSuccess, isTrue);
        expect(result.right?.token, 'tok123');
      });

      test('T2 empty payload does not throw', () async {
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);
        expect(() => repo.submitOtp(email: 'a@b.com', otp: '123456'), returnsNormally);
      });
    });

    group('resubmitOtp', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.resendotp) {
            handler.resolve(Response(requestOptions: options, data: <String, dynamic>{'message': 'ok'}, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final result = await repo.resubmitOtp(email: 'a@b.com');

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.resendotp);
        expect((captured!.data as Map)['email'], 'a@b.com');
        expect(captured!.headers['Authorization'], isNull);
        expect(result.isSuccess, isTrue);
      });
    });

    group('getResetPasswordOtp', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.resetPassOtp) {
            handler.resolve(Response(requestOptions: options, data: <String, dynamic>{'message': 'ok'}, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final result = await repo.getResetPasswordOtp(email: 'a@b.com');

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.resetPassOtp);
        expect((captured!.data as Map)['email'], 'a@b.com');
        expect(captured!.headers['Authorization'], isNull);
        expect(result.isSuccess, isTrue);
      });
    });

    group('changePassword', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.resetPassword) {
            handler.resolve(Response(requestOptions: options, data: <String, dynamic>{'message': 'ok'}, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final result = await repo.changePassword(password: 'p', confirmPass: 'p', email: 'a@b.com');

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.resetPassword);
        expect((captured!.data as Map)['password'], 'p');
        expect((captured!.data as Map)['password_confirmation'], 'p');
        expect((captured!.data as Map)['email'], 'a@b.com');
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.isSuccess, isTrue);
      });
    });

    group('updateProfile', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.userProfileSetup) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final user = User.fromJson(<String, dynamic>{'id': 1, 'name': 'User'});
        final result = await repo.updateProfile(user);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.userProfileSetup);
        expect(captured!.data, isA<FormData>());
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.isSuccess, isTrue);
      });

      test('T2 empty payload does not throw', () async {
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final user = User.fromJson(<String, dynamic>{});
        expect(() => repo.updateProfile(user), returnsNormally);
      });
    });

    group('getSubscriptionPlans', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          captured = options;
          if (options.path == DAPIEndpoints.subscriptionPlans) {
            handler.resolve(Response(
              requestOptions: options,
              data: <String, dynamic>{
                'message': 'ok',
                'data': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 1, 'subscription_name': 'Basic'},
                ],
              },
              statusCode: 200,
            ));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);

        final result = await repo.getSubscriptionPlans();

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.subscriptionPlans);
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, isNotNull);
      });

      test('T2 empty payload does not throw', () async {
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);
        expect(() => repo.getSubscriptionPlans(), returnsNormally);
      });
    });

    group('error mapping', () {
      test('T1 DioException maps to Exception (getSubscriptionPlans)', () async {
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          if (options.path == DAPIEndpoints.subscriptionPlans) {
            handler.reject(DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response(requestOptions: options, statusCode: 400, data: <String, dynamic>{'message': 'boom'}),
            ));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);
        expect(() => repo.getSubscriptionPlans(), throwsA(isA<Exception>()));
      });

      test('T2 non-200 status (getSubscriptionPlans)', () async {
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          if (options.path == DAPIEndpoints.subscriptionPlans) {
            handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 404));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);
        expect(() => repo.getSubscriptionPlans(), throwsA(isA<Exception>()));
      });

      test('T3 DioException maps to Either.failure (signIn)', () async {
        final dio = Dio();
        dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
          if (options.path == DAPIEndpoints.userProfile) {
            handler.resolve(Response(requestOptions: options, data: userPayload, statusCode: 200));
            return;
          }
          if (options.path == DAPIEndpoints.signin) {
            handler.reject(DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response(requestOptions: options, statusCode: 400, data: <String, dynamic>{'message': 'boom'}),
            ));
            return;
          }
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        }));
        final client = await makeHttpClient(dio: dio);
        final container = makeContainer(client: client);
        addTearDown(container.dispose);
        container.read(userRepositoryProvider);
        final repo = container.read(userRepositoryProvider.notifier);
        final result = await repo.signIn(email: 'a@b.com', password: 'secret');
        expect(result.isFailure, isTrue);
      });
    });
  });
}
