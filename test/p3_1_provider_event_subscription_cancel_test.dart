import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/tenant/maintenance/tenant_maintenance_list/tenant_maintenance_list_view.dart';
import 'package:rent_pro_own/app/pages/tenant/tenant_payments/tenant_rent_payment_list/tenant_rent_payment_list_view.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P3-1 provider event subscription cancellation', () {
    Future<ProviderContainer> setupContainer() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final client = await HTTPDioClient.initClient(
        prefs: prefs,
        secureStorage: SecureStorageService.memory(),
      );
      await client.clearToken();
      final container = ProviderContainer(overrides: [
        httpDioClientProvider.overrideWithValue(client),
      ]);
      addTearDown(container.dispose);
      return container;
    }

    test('T1 tenant maintenance provider cancels event subscription on dispose', () async {
      final container = await setupContainer();
      container.read(tenantMaintenanceListViewProvider);
      container.dispose();
      expect(() => gEventListener.fire(MaintenanceEvent.modified), returnsNormally);
    });

    test('T2 tenant rent payment provider cancels event subscription on dispose', () async {
      final container = await setupContainer();
      container.read(tenantRentPaymentListViewProvider);
      container.dispose();
      expect(() => gEventListener.fire(PaymentsEvent.modified), returnsNormally);
    });
  });
}
