import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/pages/auth/otp_verification/otp_verification_view.dart';

void main() {
  group('P3-7 OTP validator (6 digits)', () {
    test('T1 null -> required', () {
      expect(validateOtpLength(null), OtpValidation.required);
    });

    test('T2 empty -> required', () {
      expect(validateOtpLength(''), OtpValidation.required);
    });

    for (var i = 1; i <= 5; i++) {
      test('T${i + 2} $i digit(s) -> invalid', () {
        expect(validateOtpLength('1' * i), OtpValidation.invalid);
      });
    }

    test('T8 exactly 6 digits -> valid', () {
      expect(validateOtpLength('123456'), OtpValidation.valid);
    });
  });
}