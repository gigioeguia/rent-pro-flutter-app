import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart' as model;
import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/landlord/landlord_property/landlord_manage_property/landlord_manage_property_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 property manage provider', () {
    Dio makeDio({bool success = true}) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
        if (success) {
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 7, 'title': 'P'}},
            statusCode: 200,
          ));
        } else {
          handler.reject(DioException(
            requestOptions: options,
            response: Response(
              requestOptions: options,
              data: <String, dynamic>{'message': 'error'},
              statusCode: 400,
            ),
            type: DioExceptionType.badResponse,
          ));
        }
      }));
      return dio;
    }

    Future<LandlordManagePropertyNotifier> makeNotifier({bool success = true}) async {
      final client = await makeHttpClient(dio: makeDio(success: success));
      final propertyRepo = PropertyRepository(client);
      final container = makeContainer(
        client: client,
        overrides: [propertyRepoProvider.overrideWithValue(propertyRepo)],
      );
      addTearDown(container.dispose);
      return container.read(landlordManagePropertyProvider);
    }

    test('T1 initEdit populates step data', () async {
      final notifier = await makeNotifier(success: true);
      final data = model.PropertyModel.fromJson(<String, dynamic>{'id': 7, 'title': 'P'});

      notifier.initEdit(data);

      expect(notifier.stepOneData, isNotNull);
    });

    test('T2 handleManageProperty success returns model', () async {
      final notifier = await makeNotifier(success: true);
      final data = model.PropertyModel.fromJson(<String, dynamic>{'id': 7, 'title': 'P'});
      notifier.initEdit(data);

      final result = await notifier.handleManageProperty();

      expect(result, isNotNull);
      expect(result.id, 7);
    });

    test('T3 handleManageProperty error throws', () async {
      final notifier = await makeNotifier(success: false);
      final data = model.PropertyModel.fromJson(<String, dynamic>{'id': 7, 'title': 'P'});
      notifier.initEdit(data);

      expect(() => notifier.handleManageProperty(), throwsA(isA<Exception>()));
    });
  });
}
