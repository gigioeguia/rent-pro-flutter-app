import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/core/core.dart';

void main() {
  group('P5-3 core dynamic file type', () {
    test('T1 remote only', () {
      final d = DynamicFileType(remote: 'images/x.png');
      expect(d.isRemote, isTrue);
      expect(d.isLocal, isFalse);
      expect(d.remote, contains('images/x.png'));
    });

    test('T2 local only (nonexistent)', () {
      final f = File('/tmp/opencode/nope.png');
      final d = DynamicFileType(local: f);
      expect(d.isLocal, isTrue);
      expect(d.local, f);
      expect(d.isValidLocal, isFalse);
    });

    test('T3 null both', () {
      final d = DynamicFileType();
      expect(d.isLocal, isFalse);
      expect(d.remote, isNull);
      expect(d.local, isNull);
    });
  });
}