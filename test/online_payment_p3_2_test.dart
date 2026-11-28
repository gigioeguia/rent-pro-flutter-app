import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/pages/common/pages/online_payment/_online_payment_view.dart';

void main() {
  group('P3-2 online payment callback', () {
    test('T1 status=success -> success with default message', () {
      final result = OnlinePaymentView.resolvePaymentResult(
        Uri.parse('https://example.com/callback?status=success'),
      );
      expect(result, isNotNull);
      expect(result!.isSuccess, isTrue);
      expect(result.right, 'Payment completed successfully.');
    });

    test('T2 status=failed with message -> failure with that message', () {
      final result = OnlinePaymentView.resolvePaymentResult(
        Uri.parse('https://example.com/callback?status=failed&message=boom'),
      );
      expect(result, isNotNull);
      expect(result!.isFailure, isTrue);
      expect(result.left, 'boom');
    });

    test('T3 status=failed without message -> failure with default message', () {
      final result = OnlinePaymentView.resolvePaymentResult(
        Uri.parse('https://example.com/callback?status=failed'),
      );
      expect(result, isNotNull);
      expect(result!.isFailure, isTrue);
      expect(result.left, 'Payment failed successfully.');
    });

    test('T4 URL without status -> null (no-op)', () {
      final result = OnlinePaymentView.resolvePaymentResult(
        Uri.parse('https://example.com/callback'),
      );
      expect(result, isNull);
    });

    test('T5 null url -> null (no-op)', () {
      final result = OnlinePaymentView.resolvePaymentResult(null);
      expect(result, isNull);
    });

    test('T6 empty url -> null (no-op)', () {
      final result = OnlinePaymentView.resolvePaymentResult(Uri());
      expect(result, isNull);
    });

    test('T7 unknown status -> null (no-op)', () {
      final result = OnlinePaymentView.resolvePaymentResult(
        Uri.parse('https://example.com/callback?status=foo'),
      );
      expect(result, isNull);
    });
  });
}
