@Skip('Blocked by infinite_scroll_pagination 4.1.0 incompatibility with Flutter 3.50 (tracked P5-1e).')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/models/models.dart' as model;
import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/landlord/landlord_property/landlord_manage_property/landlord_manage_property_view.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P3-9 initEdit (landlord manage property)', () {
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

    test('initEdit sets stepOneData..stepFiveData from the model', () async {
      final container = await setupContainer();
      final notifier = container.read(landlordManagePropertyProvider);

      final step1 = model.AddPropertyStepOneModel(categoryId: 7);
      final step2 = model.AddPropertyStepTwoModel(adTitle: 'ad');
      final step3 = model.ApartmentPropertyStepThreeModel();
      final step4 = model.AddPropertyStepFourModel(rentAmount: 100);
      final step5 = model.AddPropertyStepFiveModel(fullName: 'name');

      final input = model.PropertyModel(
        stepOneData: step1,
        stepTwoData: step2,
        stepThreeData: step3,
        stepFourData: step4,
        stepFiveData: step5,
      );

      notifier.initEdit(input);

      expect(notifier.stepOneData, same(step1));
      expect(notifier.stepTwoData, same(step2));
      expect(notifier.stepThreeData, same(step3));
      expect(notifier.stepFourData, same(step4));
      expect(notifier.stepFiveData, same(step5));
      expect(notifier.stepOneData?.categoryId, equals(7));
    });

    test('initEdit handles empty model gracefully', () async {
      final container = await setupContainer();
      final notifier = container.read(landlordManagePropertyProvider);

      notifier.initEdit(model.PropertyModel());

      expect(notifier.stepOneData, isNull);
      expect(notifier.stepTwoData, isNull);
      expect(notifier.stepThreeData, isNull);
      expect(notifier.stepFourData, isNull);
      expect(notifier.stepFiveData, isNull);
    });
  });
}