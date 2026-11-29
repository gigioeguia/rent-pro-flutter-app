import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/core/core.dart';

void main() {
  group('P5-3 core status enums', () {
    test('T1 PropertyStatus.fromId maps known ids', () {
      expect(PropertyStatus.fromId(1), PropertyStatus.active);
      expect(PropertyStatus.fromId(99), PropertyStatus.pending);
    });

    test('T2 PropertyType.fromString maps rent/sale', () {
      expect(PropertyType.fromString('rent'), PropertyType.rent);
      expect(PropertyType.fromString('sale'), PropertyType.sale);
      expect(PropertyType.fromString('x'), PropertyType.rent);
    });

    test('T3 ApplicationStatus.fromId null -> pending', () {
      expect(ApplicationStatus.fromId(null), ApplicationStatus.pending);
      expect(ApplicationStatus.fromId(2), ApplicationStatus.approved);
    });

    test('T4 MyRentStatus.fromString', () {
      expect(MyRentStatus.fromString('active'), MyRentStatus.active);
      expect(MyRentStatus.fromString(null), MyRentStatus.pending);
    });

    test('T5 MaintenanceStatus getters', () {
      expect(MaintenanceStatus.pending.isPending, isTrue);
      expect(MaintenanceStatus.processing.isProcessing, isTrue);
    });

    test('T6 PropertyStatus getters', () {
      expect(PropertyStatus.active.isActive, isTrue);
      expect(PropertyStatus.inactive.isInactive, isTrue);
    });
  });
}