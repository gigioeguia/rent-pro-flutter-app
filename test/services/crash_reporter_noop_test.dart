import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/services/services.dart';

void main() {
  group('P5-4 NoOpCrashReporter', () {
    const reporter = NoOpCrashReporter();

    test('T1 isEnabled is false', () {
      expect(reporter.isEnabled, isFalse);
    });

    test('T2 methods do not throw', () async {
      await reporter.setEnabled(true);
      await reporter.setUser(id: 1);
      await reporter.clearUser();
      reporter.captureException(Exception('boom'), stackTrace: StackTrace.current);
      reporter.captureMessage('msg');
      reporter.addBreadcrumb('cat', 'msg', data: <String, Object?>{'email': 'a@b.com'});
      await reporter.close();
    });
  });
}