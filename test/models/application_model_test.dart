import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('Application models (P4-7)', () {
    test('ApplicationDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'status': 0},
      };

      final model = ApplicationDetailsModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.data, isNotNull);
      expect(model.data!.id, 1);
    });

    test('ApplicationDetailsModel.fromJson empty map does not throw', () {
      expect(() => ApplicationDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Application.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 2,
        'tenant_id': 3,
        'property_id': 4,
        'unit_id': 5,
        'status': 1,
        'rejected_cause': 'none',
        'start_date': '2024-01-01',
        'end_date': '2024-12-31',
      };

      final model = Application.fromJson(json);

      expect(model.id, 2);
      expect(model.tenantId, 3);
      expect(model.propertyId, 4);
      expect(model.status, 1);
      expect(model.startDate, isNotNull);
    });

    test('Application.fromJson empty map does not throw', () {
      expect(() => Application.fromJson(<String, dynamic>{}), returnsNormally);
    });
  });
}