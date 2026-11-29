import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<HTTPDioClient> makeClient() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final client = await HTTPDioClient.initClient(
      prefs: prefs,
      secureStorage: SecureStorageService.memory(),
    );
    await client.clearToken();
    final mockDio = Dio();
    mockDio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        handler.resolve(Response(
          requestOptions: options,
          data: {'message': 'ok'},
          statusCode: 200,
        ));
      },
    ));
    client.restClient = mockDio;
    return client;
  }

  group('P4-2 repository contracts (assignability)', () {
    test('T1 LandlordDashboardRepository is IDashboardRepository', () async {
      final client = await makeClient();
      final repo = LandlordDashboardRepository(client);
      final IDashboardRepository typed = repo;
      expect(typed, isA<IDashboardRepository>());
    });

    test('T2 LandlordWithdrawRepository is IWithdrawRepository', () async {
      final client = await makeClient();
      final repo = LandlordWithdrawRepository(client);
      final IWithdrawRepository typed = repo;
      expect(typed, isA<IWithdrawRepository>());
    });

    test('T3 LandlordTenantRepository is ITenantRepository', () async {
      final client = await makeClient();
      final repo = LandlordTenantRepository(client);
      final ITenantRepository typed = repo;
      expect(typed, isA<ITenantRepository>());
    });

    test('T4 LandlordLaborRepository is ILaborRepository', () async {
      final client = await makeClient();
      final repo = LandlordLaborRepository(client);
      final ILaborRepository typed = repo;
      expect(typed, isA<ILaborRepository>());
    });
  });
}