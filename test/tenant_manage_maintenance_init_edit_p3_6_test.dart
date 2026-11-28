import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/core/core.dart' show DynamicFileType;
import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/tenant/maintenance/tenant_manage_maintenance/tenant_manage_maintenance_view.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P3-6 handleInitEdit (maintenance)', () {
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

    test('handleInitEdit sets property, title, description and images', () async {
      final container = await setupContainer();
      final notifier = container.read(tenantManageMaintenanceViewProvider);

      final model = Maintenance(
        propertyId: 42,
        title: 'Leaky faucet',
        description: 'Kitchen sink is leaking',
        images: [
          DynamicFileType(remote: 'uploads/img1.jpg'),
          DynamicFileType(remote: 'uploads/img2.jpg'),
        ],
      );

      notifier.handleInitEdit(model);

      expect(notifier.selectedPropertyId, equals(42));
      expect(notifier.titleController.text, equals('Leaky faucet'));
      expect(notifier.descriptionController.text, equals('Kitchen sink is leaking'));
      expect(notifier.images.length, equals(2));
      expect(notifier.images[0].remote, equals('${DAPIEndpoints.baseURL}/uploads/img1.jpg'));
      expect(notifier.images[1].remote, equals('${DAPIEndpoints.baseURL}/uploads/img2.jpg'));
    });

    test('handleInitEdit handles null/empty fields gracefully', () async {
      final container = await setupContainer();
      final notifier = container.read(tenantManageMaintenanceViewProvider);

      final model = Maintenance();

      notifier.handleInitEdit(model);

      expect(notifier.selectedPropertyId, isNull);
      expect(notifier.titleController.text, equals(''));
      expect(notifier.descriptionController.text, equals(''));
      expect(notifier.images, isEmpty);
    });
  });
}