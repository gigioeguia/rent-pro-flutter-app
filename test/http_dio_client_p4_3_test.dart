import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/services/services.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P4-3 HTTPDioClient instance independence', () {
    test('T1 two initClient calls produce distinct instances', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs1 = await SharedPreferences.getInstance();
      SharedPreferences.setMockInitialValues({});
      final prefs2 = await SharedPreferences.getInstance();

      final client1 = await HTTPDioClient.initClient(
        prefs: prefs1,
        secureStorage: SecureStorageService.memory(),
      );
      final client2 = await HTTPDioClient.initClient(
        prefs: prefs2,
        secureStorage: SecureStorageService.memory(),
      );

      expect(client1, isNot(same(client2)));
    });

    test('T2 token set on one instance does not leak to the other', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs1 = await SharedPreferences.getInstance();
      SharedPreferences.setMockInitialValues({});
      final prefs2 = await SharedPreferences.getInstance();

      final client1 = await HTTPDioClient.initClient(
        prefs: prefs1,
        secureStorage: SecureStorageService.memory(),
      );
      final client2 = await HTTPDioClient.initClient(
        prefs: prefs2,
        secureStorage: SecureStorageService.memory(),
      );

      await client1.setToken('secret-token', false);

      expect(client1.token, 'secret-token');
      expect(client2.token, isNull);
      expect(client2.getAuthHeader, isEmpty);
    });
  });
}