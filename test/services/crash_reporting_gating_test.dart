import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/services/services.dart';

void main() {
  group('P5-4 crash reporting gating', () {
    test('T1 true only when release, dsn present and consent on', () {
      expect(
        isCrashReportingEnabled(isRelease: true, dsn: 'https://x', consent: true),
        isTrue,
      );
    });

    test('T2 false in debug', () {
      expect(
        isCrashReportingEnabled(isRelease: false, dsn: 'https://x', consent: true),
        isFalse,
      );
    });

    test('T3 false without dsn', () {
      expect(
        isCrashReportingEnabled(isRelease: true, dsn: '', consent: true),
        isFalse,
      );
    });

    test('T4 false without consent', () {
      expect(
        isCrashReportingEnabled(isRelease: true, dsn: 'https://x', consent: false),
        isFalse,
      );
    });
  });
}