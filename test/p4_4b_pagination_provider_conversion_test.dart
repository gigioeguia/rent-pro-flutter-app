import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/tenant/tenant_wishlist/tenant_wishlist_view.dart';
import 'package:rent_pro_own/app/pages/landlord/landlord_maintenance/landlord_maintenance_list/landlord_maintenance_list_view.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P4-4b pagination provider conversion', () {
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

    test('T1 tenant wishlist provider exposes pagingController', () async {
      final container = await setupContainer();
      final controller = container.read(tenantWishListViewProvider);
      expect(controller.pagingController, isNotNull);
    });

    test('T2 disposing tenant wishlist provider cancels event subscription', () async {
      final container = await setupContainer();
      container.read(tenantWishListViewProvider);
      container.dispose();
      expect(() => gEventListener.fire(PropertyEvent.modified), returnsNormally);
    });

    test('T3 landlord maintenance provider instantiates and disposes without exception', () async {
      final container = await setupContainer();
      final controller = container.read(landlordMaintenanceListViewProvider);
      expect(controller.pagingController, isNotNull);
      expect(() => container.dispose(), returnsNormally);
    });
  });
}