import 'package:flutter_test/flutter_test.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:rent_pro_own/app/services/services.dart';

void main() {
  group('P5-4 CrashDataScrubber', () {
    const scrubber = CrashDataScrubber();

    test('T1 redacts sensitive map keys', () {
      final input = <String, Object?>{
        'email': 'a@b.com',
        'token': 'secret-token-value-12345678901234567890',
        'name': 'John Doe',
        'safe': 42,
      };
      final out = scrubber.scrubMap(input);
      expect(out['email'], '[redacted]');
      expect(out['token'], '[redacted]');
      expect(out['name'], '[redacted]');
      expect(out['safe'], 42);
    });

    test('T2 scrubs nested lists and maps', () {
      final input = <String, Object?>{
        'items': [
          <String, Object?>{'password': 'p', 'id': 1},
        ],
      };
      final out = scrubber.scrubMap(input);
      final items = out['items'] as List;
      final first = items.first as Map;
      expect(first['password'], '[redacted]');
      expect(first['id'], 1);
    });

    test('T3 redacts email in string', () {
      expect(scrubber.scrubValue('contact me at foo@bar.com'), '[redacted]');
    });

    test('T4 redacts long token-like string', () {
      const token = 'abcdefghijklmnopqrstuvwxyz0123456789ABCDEF';
      expect(scrubber.scrubValue(token), '[redacted]');
    });

    test('T5 preserves non-sensitive strings', () {
      expect(scrubber.scrubValue('hello world'), 'hello world');
    });

    test('T6 truncates deep structures', () {
      Map<String, Object?> deep = <String, Object?>{};
      Map<String, Object?> cur = deep;
      for (var i = 0; i < 10; i++) {
        cur['nested'] = <String, Object?>{};
        cur = cur['nested'] as Map<String, Object?>;
      }
      final out = scrubber.scrubValue(deep);
      expect(out.toString().contains('[truncated]'), isTrue);
    });

    test('T7 scrubEvent keeps only user id', () {
      final event = SentryEvent(
        user: SentryUser(
          id: '42',
          email: 'a@b.com',
          username: 'john',
          ipAddress: '1.2.3.4',
        ),
      );
      final result = scrubber.scrubEvent(event);
      expect(result, isNotNull);
      expect(result!.user!.id, '42');
      expect(result.user!.email, isNull);
      expect(result.user!.username, isNull);
      expect(result.user!.ipAddress, isNull);
    });

    test('T8 scrubEvent strips query string from request url', () {
      final event = SentryEvent(
        request: SentryRequest.fromUri(
          uri: Uri.parse('https://example.com/path?token=secret'),
          method: 'GET',
        ),
      );
      final result = scrubber.scrubEvent(event);
      expect(result!.request!.url, '/path');
      expect(result.request!.headers, isEmpty);
      expect(result.request!.data, isNull);
    });

    test('T9 isSensitiveKey works', () {
      expect(scrubber.isSensitiveKey('Email'), isTrue);
      expect(scrubber.isSensitiveKey('safe_field'), isFalse);
    });
  });
}