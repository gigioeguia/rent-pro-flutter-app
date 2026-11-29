import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/pages/common/pages/tenant_profile_form_fields/_tenant_profile_form_field_provider.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 profile tenant form provider', () {
    test('T1 isValidVehicle false initially', () async {
      final container = makeContainer();
      addTearDown(container.dispose);
      final notifier = container.read(tenantProfileFormFieldProvider);

      expect(notifier.isValidVehicle, isFalse);
    });

    test('T2 handleAddingNewVehicle fails when current vehicle invalid', () async {
      final container = makeContainer();
      addTearDown(container.dispose);
      final notifier = container.read(tenantProfileFormFieldProvider);

      final result = notifier.handleAddingNewVehicle();

      expect(result, isNotNull);
      expect(result!.isFailure, isTrue);
    });

    test('T3 getModUser excludes invalid vehicles', () async {
      final container = makeContainer();
      addTearDown(container.dispose);
      final notifier = container.read(tenantProfileFormFieldProvider);

      final user = notifier.getModUser(isLandlord: false);

      expect(user.userDetails?.vehiclesInfo, isEmpty);
    });
  });
}
