import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart' as model;
import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/tenant/maintenance/tenant_manage_maintenance/tenant_manage_maintenance_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 maintenance manage provider', () {
    Dio makeDio({bool success = true}) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
        if (success) {
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'ok'},
            statusCode: 200,
          ));
        } else {
          handler.reject(DioException(
            requestOptions: options,
            response: Response(requestOptions: options, data: <String, dynamic>{'message': 'error'}, statusCode: 400),
            type: DioExceptionType.badResponse,
          ));
        }
      }));
      return dio;
    }

    Future<TenantManageMaintenanceViewNotifier> makeNotifier({bool success = true}) async {
      final client = await makeHttpClient(dio: makeDio(success: success));
      final repo = MaintenanceRepository(client);
      final container = makeContainer(
        client: client,
        overrides: [maintenanceRepoProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      return container.read(tenantManageMaintenanceViewProvider);
    }

    test('T1 handleInitEdit populates fields', () async {
      final notifier = await makeNotifier(success: true);
      final data = model.Maintenance(title: 'Fix leak', propertyId: 1, description: 'desc');

      notifier.handleInitEdit(data);

      expect(notifier.titleController.text, 'Fix leak');
      expect(notifier.selectedPropertyId, 1);
    });

    test('T2 handleFormSubmit success returns Right', () async {
      final notifier = await makeNotifier(success: true);
      notifier.selectedPropertyId = 1;
      notifier.titleController.text = 'Fix leak';
      notifier.descriptionController.text = 'desc';

      final result = await notifier.handleFormSubmit();

      expect(result.isSuccess, isTrue);
    });

    test('T3 handleFormSubmit failure returns Left', () async {
      final notifier = await makeNotifier(success: false);
      notifier.selectedPropertyId = 1;
      notifier.titleController.text = 'Fix leak';

      final result = await notifier.handleFormSubmit();

      expect(result.isFailure, isTrue);
    });
  });
}
