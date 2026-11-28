import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart' as model;

void main() {
  group('P3-8 UserNotification.isUnread', () {
    test('T1 true when id != null and readAt == null', () {
      final n = model.UserNotification(id: 'n1', readAt: null);
      expect(n.isUnread, isTrue);
    });

    test('T2 false when readAt != null', () {
      final n = model.UserNotification(
        id: 'n1',
        readAt: DateTime(2026, 1, 1),
      );
      expect(n.isUnread, isFalse);
    });

    test('T3 false when id == null', () {
      final n = model.UserNotification(id: null, readAt: null);
      expect(n.isUnread, isFalse);
    });

    test('T4 false when both null', () {
      final n = model.UserNotification();
      expect(n.isUnread, isFalse);
    });
  });
}