import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/models/models.dart' as model;
import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/landlord/landlord_labor/landlord_manage_labor/landlord_manage_labor_view.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P3-9 handleInitEdit (landlord manage labor)', () {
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

    test('handleInitEdit sets controllers, country code and gender', () async {
      final container = await setupContainer();
      final notifier = container.read(landlordManageLaborProvider);

      final labor = model.Labor(
        name: 'John Doe',
        email: 'john@example.com',
        phone: model.Phone(mobileCode: '+1', mobileNo: '1234567890'),
        salary: 5000,
        gender: 'male',
      );

      notifier.handleInitEdit(labor);

      expect(notifier.fullNameController.text, equals('John Doe'));
      expect(notifier.emailController.text, equals('john@example.com'));
      expect(notifier.mobileNumberController.text, equals('1234567890'));
      expect(notifier.salaryController.text, equals('5000'));
      expect(notifier.selectedCountryCode?.dialCode, equals('+1'));
      expect(notifier.selectedGender, equals('male'));
    });

    test('handleInitEdit handles empty labor gracefully', () async {
      final container = await setupContainer();
      final notifier = container.read(landlordManageLaborProvider);

      notifier.handleInitEdit(model.Labor());

      expect(notifier.fullNameController.text, equals(''));
      expect(notifier.emailController.text, equals(''));
      expect(notifier.mobileNumberController.text, equals(''));
      expect(notifier.salaryController.text, equals('0'));
      expect(notifier.selectedCountryCode, isNull);
      expect(notifier.selectedGender, isNull);
    });
  });
}