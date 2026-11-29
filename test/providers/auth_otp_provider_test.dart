import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/auth/otp_verification/otp_verification_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 auth OTP provider', () {
    Dio makeDio({bool success = true}) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
        if (options.path == DAPIEndpoints.submitotp) {
          if (success) {
            handler.resolve(Response(
              requestOptions: options,
              data: <String, dynamic>{'message': 'ok', 'token': 'abc123'},
              statusCode: 200,
            ));
          } else {
            handler.resolve(Response(
              requestOptions: options,
              data: <String, dynamic>{'message': 'Invalid OTP'},
              statusCode: 400,
            ));
          }
          return;
        }
        handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
      }));
      return dio;
    }

    Future<OTPVerificationViewNotifier> makeNotifier({bool success = true}) async {
      final client = await makeHttpClient(dio: makeDio(success: success));
      final container = makeContainer(client: client);
      addTearDown(container.dispose);
      container.read(userRepositoryProvider);
      final repo = container.read(userRepositoryProvider.notifier);
      final notifier = OTPVerificationViewNotifier(repo);
      addTearDown(notifier.dispose);
      return notifier;
    }

    test('T1 handleOTPSubmit success returns Right', () async {
      final notifier = await makeNotifier(success: true);
      notifier.otpController.text = '123456';

      final result = await notifier.handleOTPSubmit('a@b.com', saveToken: true);

      expect(result.isSuccess, isTrue);
      expect(notifier.fieldErrors['otp_field'], isNull);
    });

    test('T2 handleOTPSubmit failure sets fieldErrors', () async {
      final notifier = await makeNotifier(success: false);
      notifier.otpController.text = '000000';

      final result = await notifier.handleOTPSubmit('a@b.com', saveToken: true);

      expect(result.isFailure, isTrue);
      expect(notifier.fieldErrors['otp_field'], isNotNull);
    });

    test('T3 handleOTPSubmit with saveToken false still calls submit', () async {
      final notifier = await makeNotifier(success: true);
      notifier.otpController.text = '123456';

      final result = await notifier.handleOTPSubmit('a@b.com', saveToken: false);

      expect(result.isSuccess, isTrue);
    });
  });
}
