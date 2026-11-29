import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';

import 'helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P4-6 mocktail harness', () {
    test('T1 all repository mocks implement their interfaces', () {
      final mocks = <Object>[
        MockPaymentsRepository(),
        MockPropertyRepository(),
        MockMyRentRepository(),
        MockMaintenanceRepository(),
        MockApplicationRepository(),
        MockCommonRepository(),
        MockDashboardRepository(),
        MockWithdrawRepository(),
        MockTenantRepository(),
        MockLaborRepository(),
      ];
      expect(mocks, hasLength(10));

      final IPaymentsRepository p = MockPaymentsRepository();
      final IPropertyRepository pr = MockPropertyRepository();
      final IMyRentRepository mr = MockMyRentRepository();
      final IMaintenanceRepository ma = MockMaintenanceRepository();
      final IApplicationRepository ap = MockApplicationRepository();
      final ICommonRepository co = MockCommonRepository();
      final IDashboardRepository da = MockDashboardRepository();
      final IWithdrawRepository wi = MockWithdrawRepository();
      final ITenantRepository te = MockTenantRepository();
      final ILaborRepository la = MockLaborRepository();

      expect(p, isA<IPaymentsRepository>());
      expect(pr, isA<IPropertyRepository>());
      expect(mr, isA<IMyRentRepository>());
      expect(ma, isA<IMaintenanceRepository>());
      expect(ap, isA<IApplicationRepository>());
      expect(co, isA<ICommonRepository>());
      expect(da, isA<IDashboardRepository>());
      expect(wi, isA<IWithdrawRepository>());
      expect(te, isA<ITenantRepository>());
      expect(la, isA<ILaborRepository>());
    });

    test('T2 mocktail stubbing returns canned value', () async {
      final mock = MockWithdrawRepository();
      when(() => mock.deleteUserWithdrawMethod(1)).thenAnswer(
        (_) async => Either.success('ok'),
      );
      final result = await mock.deleteUserWithdrawMethod(1);
      expect(result.isSuccess, isTrue);
      expect(result.right, 'ok');
    });

    test('T3 makeHttpClient and makeMockDio helpers work', () async {
      final c1 = await makeHttpClient();
      final c2 = await makeHttpClient();
      expect(c1, isNot(same(c2)));

      final dio = makeMockDio();
      final response = await dio.get<dynamic>('/');
      expect(response.statusCode, 200);
      expect(response.data, {'message': 'ok'});
    });

    test('T4 makeContainer overrides httpDioClientProvider', () async {
      final client = await makeHttpClient();
      final container = makeContainer(client: client);
      addTearDown(container.dispose);
      expect(container.read(httpDioClientProvider), same(client));
    });
  });
}