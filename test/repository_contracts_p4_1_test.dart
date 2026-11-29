import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';

import 'helpers/helpers.dart';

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

  group('P4-1 repository contracts (assignability)', () {
    test('T1 PaymentsRepository is IPaymentsRepository', () async {
      final client = await makeClient();
      final repo = PaymentsRepository(client);
      final IPaymentsRepository typed = repo;
      expect(typed, isA<IPaymentsRepository>());
    });

    test('T2 PropertyRepository is IPropertyRepository', () async {
      final client = await makeClient();
      final container = ProviderContainer(overrides: [
        httpDioClientProvider.overrideWithValue(client),
      ]);
      addTearDown(container.dispose);
      final repo = container.read(propertyRepoProvider);
      final IPropertyRepository typed = repo;
      expect(typed, isA<IPropertyRepository>());
    });

    test('T3 MyRentRepository is IMyRentRepository', () async {
      final client = await makeClient();
      final repo = MyRentRepository(client);
      final IMyRentRepository typed = repo;
      expect(typed, isA<IMyRentRepository>());
    });

    test('T4 MaintenanceRepository is IMaintenanceRepository', () async {
      final client = await makeClient();
      final repo = MaintenanceRepository(client);
      final IMaintenanceRepository typed = repo;
      expect(typed, isA<IMaintenanceRepository>());
    });

    test('T5 ApplicationRepository is IApplicationRepository', () async {
      final client = await makeClient();
      final repo = ApplicationRepository(client);
      final IApplicationRepository typed = repo;
      expect(typed, isA<IApplicationRepository>());
    });

    test('T6 CommonRepository is ICommonRepository', () async {
      final client = await makeClient();
      final repo = CommonRepository(client);
      final ICommonRepository typed = repo;
      expect(typed, isA<ICommonRepository>());
    });

    test('T7 MockPaymentsRepository is IPaymentsRepository', () {
      final mock = MockPaymentsRepository();
      final IPaymentsRepository typed = mock;
      expect(typed, isA<IPaymentsRepository>());
    });

    test('T8 MockPropertyRepository is IPropertyRepository', () {
      final mock = MockPropertyRepository();
      final IPropertyRepository typed = mock;
      expect(typed, isA<IPropertyRepository>());
    });

    test('T9 MockMyRentRepository is IMyRentRepository', () {
      final mock = MockMyRentRepository();
      final IMyRentRepository typed = mock;
      expect(typed, isA<IMyRentRepository>());
    });

    test('T10 MockMaintenanceRepository is IMaintenanceRepository', () {
      final mock = MockMaintenanceRepository();
      final IMaintenanceRepository typed = mock;
      expect(typed, isA<IMaintenanceRepository>());
    });

    test('T11 MockApplicationRepository is IApplicationRepository', () {
      final mock = MockApplicationRepository();
      final IApplicationRepository typed = mock;
      expect(typed, isA<IApplicationRepository>());
    });

    test('T12 MockCommonRepository is ICommonRepository', () {
      final mock = MockCommonRepository();
      final ICommonRepository typed = mock;
      expect(typed, isA<ICommonRepository>());
    });
  });
}
