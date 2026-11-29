import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/auth/sign_in/sign_in_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 auth sign-in provider', () {
    const userPayload = <String, dynamic>{
      'message': 'ok',
      'data': <String, dynamic>{'id': 1, 'name': 'User', 'email': 'a@b.com'},
    };

    Dio makeDio({bool success = true}) {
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
        if (options.path == DAPIEndpoints.signin) {
          if (success) {
            handler.resolve(Response(
              requestOptions: options,
              data: <String, dynamic>{
                'message': 'ok',
                'data': <String, dynamic>{'id': 1, 'token': 'abc123'},
              },
              statusCode: 200,
            ));
          } else {
            handler.resolve(Response(
              requestOptions: options,
              data: <String, dynamic>{'message': 'Invalid credentials'},
              statusCode: 401,
            ));
          }
          return;
        }
        handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
      }));
      return dio;
    }

    Future<SignInViewNotifier> makeNotifier({bool success = true}) async {
      final client = await makeHttpClient(dio: makeDio(success: success));
      final container = makeContainer(client: client);
      addTearDown(container.dispose);
      container.read(userRepositoryProvider); // build
      final repo = container.read(userRepositoryProvider.notifier);
      return SignInViewNotifier(repo);
    }

    test('T1 handleSignIn success returns Right', () async {
      final notifier = await makeNotifier(success: true);
      notifier.emailController.text = 'a@b.com';
      notifier.passwordController.text = 'secret';

      final result = await notifier.handleSignIn();

      expect(result.isSuccess, isTrue);
      expect(notifier.rememberMe, isTrue);
    });

    test('T2 handleSignIn failure returns Left', () async {
      final notifier = await makeNotifier(success: false);
      notifier.emailController.text = 'a@b.com';
      notifier.passwordController.text = 'wrong';

      final result = await notifier.handleSignIn();

      expect(result.isFailure, isTrue);
    });

    test('T3 toggleRememberMe false clears remember flag', () async {
      final notifier = await makeNotifier(success: true);
      notifier.toggleRememberMe(false);
      expect(notifier.rememberMe, isFalse);
    });
  });
}
