import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/landlord/landlord_rent_invitation/landlord_manage_rent_invitation/landlord_manage_rent_invitation_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 rent invitation manage provider', () {
    Dio makeDio({bool success = true}) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
        if (success) {
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'ok', 'data': <String, dynamic>{'id': 1}},
            statusCode: 200,
          ));
        } else {
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'error'},
            statusCode: 400,
          ));
        }
      }));
      return dio;
    }

    Future<LandlordManageRentInvitationViewNotifier> makeNotifier({bool success = true}) async {
      final client = await makeHttpClient(dio: makeDio(success: success));
      final repo = MyRentRepository(client);
      final container = makeContainer(
        client: client,
        overrides: [myRentRepoProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      return container.read(landlordManageRentInvitationViewProvider);
    }

    test('T1 handleSelectProperty resets selectedUnitId', () async {
      final notifier = await makeNotifier(success: true);
      notifier.handleSelectUnit(5);
      expect(notifier.selectedUnitId, 5);

      notifier.handleSelectProperty(10);
      expect(notifier.selectedPropertyId, 10);
      expect(notifier.selectedUnitId, isNull);
    });

    test('T2 handleFormSubmit success returns Right', () async {
      final notifier = await makeNotifier(success: true);
      notifier.selectedPropertyId = 1;

      final result = await notifier.handleFormSubmit();

      expect(result.isSuccess, isTrue);
    });

    test('T3 handleFormSubmit failure returns Left', () async {
      final notifier = await makeNotifier(success: false);
      notifier.selectedPropertyId = 1;

      final result = await notifier.handleFormSubmit();

      expect(result.isFailure, isTrue);
    });
  });
}
