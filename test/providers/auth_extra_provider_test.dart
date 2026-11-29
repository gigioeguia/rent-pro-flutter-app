import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/auth/forgot_password/forgot_password_view.dart';
import 'package:rent_pro_own/app/pages/auth/reset_password/reset_password_view.dart';
import 'package:rent_pro_own/app/pages/auth/sign_up/sign_up_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Dio makeDio(String path, {bool success = true}) {
    final dio = Dio();
    dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
      if (options.path == path) {
        if (success) {
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'ok', 'data': <String, dynamic>{}},
            statusCode: 200,
          ));
        } else {
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'fail'},
            statusCode: 400,
          ));
        }
        return;
      }
      handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
    }));
    return dio;
  }

  Future<ForgotPasswordViewNotifier> makeForgot({bool success = true}) async {
    final client = await makeHttpClient(dio: makeDio(DAPIEndpoints.resetPassOtp, success: success));
    final container = makeContainer(client: client);
    addTearDown(container.dispose);
    container.read(userRepositoryProvider);
    final repo = container.read(userRepositoryProvider.notifier);
    return ForgotPasswordViewNotifier(repo);
  }

  Future<ResetPasswordViewNotifier> makeReset({bool success = true}) async {
    final client = await makeHttpClient(dio: makeDio(DAPIEndpoints.resetPassword, success: success));
    final container = makeContainer(client: client);
    addTearDown(container.dispose);
    container.read(userRepositoryProvider);
    final repo = container.read(userRepositoryProvider.notifier);
    return ResetPasswordViewNotifier(repo);
  }

  Future<SignUpViewNotifier> makeSignUp({bool success = true}) async {
    final client = await makeHttpClient(dio: makeDio(DAPIEndpoints.signup, success: success));
    final container = makeContainer(client: client);
    addTearDown(container.dispose);
    container.read(userRepositoryProvider);
    final repo = container.read(userRepositoryProvider.notifier);
    return SignUpViewNotifier(repo);
  }

  group('P5-3 auth forgot password', () {
    test('T1 handleForgotPassword success', () async {
      final notifier = await makeForgot(success: true);
      notifier.emailController.text = 'a@b.com';
      final result = await notifier.handleForgotPassword();
      expect(result.isSuccess, isTrue);
    });

    test('T2 handleForgotPassword failure', () async {
      final notifier = await makeForgot(success: false);
      notifier.emailController.text = 'a@b.com';
      final result = await notifier.handleForgotPassword();
      expect(result.isFailure, isTrue);
    });
  });

  group('P5-3 auth reset password', () {
    test('T1 handleResetPassword success', () async {
      final notifier = await makeReset(success: true);
      notifier.passwordController.text = 'secret123';
      notifier.confirmPasswordController.text = 'secret123';
      final result = await notifier.handleResetPassword('a@b.com');
      expect(result.isSuccess, isTrue);
    });

    test('T2 toggleObscure and rememberMe', () async {
      final notifier = await makeReset(success: true);
      notifier.toggleObscure();
      expect(notifier.obscurePassword, isFalse);
      notifier.toggleObscure(true);
      expect(notifier.obscureConfirmPassword, isFalse);
      notifier.toggleRememberMe(false);
      expect(notifier.rememberMe, isFalse);
    });
  });

  group('P5-3 auth sign up', () {
    test('T1 handleSignUp success', () async {
      final notifier = await makeSignUp(success: true);
      notifier.fullNameController.text = 'User';
      notifier.emailController.text = 'a@b.com';
      notifier.passwordController.text = 'secret123';
      final result = await notifier.handleSignUp();
      expect(result.isSuccess, isTrue);
    });

    test('T2 handleSignUp failure', () async {
      final notifier = await makeSignUp(success: false);
      notifier.fullNameController.text = 'User';
      notifier.emailController.text = 'a@b.com';
      notifier.passwordController.text = 'secret123';
      final result = await notifier.handleSignUp();
      expect(result.isFailure, isTrue);
    });

    test('T3 toggleObscure', () async {
      final notifier = await makeSignUp(success: true);
      notifier.toggleObscure();
      expect(notifier.obscurePassword, isFalse);
    });
  });
}