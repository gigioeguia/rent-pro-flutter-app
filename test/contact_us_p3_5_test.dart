import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/pages/common/contact_us/contact_us_view.dart';

void main() {
  group('P3-5 resolveSender', () {
    test('CA-1 returns user when userId equals senderId', () {
      expect(ContactUsView.resolveSender(userId: 1, senderId: 1), 'user');
    });

    test('CA-2 returns admin when userId differs from senderId', () {
      expect(ContactUsView.resolveSender(userId: 1, senderId: 2), 'admin');
    });

    test('CA-3 returns admin when userId is null and senderId is not', () {
      expect(ContactUsView.resolveSender(userId: null, senderId: 5), 'admin');
    });

    test('CA-4 returns admin when senderId is null and userId is not', () {
      expect(ContactUsView.resolveSender(userId: 1, senderId: null), 'admin');
    });

    test('CA-5 returns user when both userId and senderId are null', () {
      expect(ContactUsView.resolveSender(userId: null, senderId: null), 'user');
    });
  });
}