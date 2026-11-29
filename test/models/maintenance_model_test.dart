import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('Maintenance models (P4-7)', () {
    test('MaintenanceDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'title': 'Fix'},
      };

      final model = MaintenanceDetailsModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.data, isNotNull);
      expect(model.data!.id, 1);
    });

    test('MaintenanceDetailsModel.fromJson empty map does not throw', () {
      expect(() => MaintenanceDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Maintenance.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 2,
        'title': 'Repair',
        'property_id': 3,
        'status': 'pending',
        'total_costing': 100,
      };

      final model = Maintenance.fromJson(json);

      expect(model.id, 2);
      expect(model.title, 'Repair');
      expect(model.propertyId, 3);
      expect(model.status, 'pending');
    });

    test('Maintenance.fromJson empty map does not throw', () {
      expect(() => Maintenance.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('MaintenanceReportModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{
          'all_properties': <String, dynamic>{'maintenance_pending': 1},
        },
      };

      final model = MaintenanceReportModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.data, isNotNull);
      expect(model.data!.allProperties, isNotNull);
    });

    test('MaintenanceReportModel.fromJson empty map does not throw', () {
      expect(() => MaintenanceReportModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('MaintenanceReport.fromJson happy path', () {
      final json = <String, dynamic>{
        'all_properties': <String, dynamic>{'maintenance_pending': 2},
        'individual_property': <String, dynamic>{'maintenance_completed': 1},
      };

      final model = MaintenanceReport.fromJson(json);

      expect(model.allProperties, isNotNull);
      expect(model.individualProperty, isNotNull);
    });

    test('MaintenanceReport.fromJson empty map does not throw', () {
      expect(() => MaintenanceReport.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('MaintenanceReportData.fromJson happy path', () {
      final json = <String, dynamic>{
        'maintenance_total_cost': 50,
        'maintenance_pending': 1,
        'maintenance_processing': 2,
        'maintenance_completed': 3,
        'maintenance_rejected': 0,
      };

      final model = MaintenanceReportData.fromJson(json);

      expect(model.maintenanceTotalCost, 50);
      expect(model.maintenanceCompleted, 3);
    });

    test('MaintenanceReportData.fromJson empty map does not throw', () {
      expect(() => MaintenanceReportData.fromJson(<String, dynamic>{}), returnsNormally);
    });
  });
}