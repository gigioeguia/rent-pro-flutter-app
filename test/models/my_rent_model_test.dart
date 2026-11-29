import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('My rent models (P4-7)', () {
    test('RentDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'status': 'active'},
      };

      final model = RentDetailsModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.data, isNotNull);
      expect(model.data!.id, 1);
    });

    test('RentDetailsModel.fromJson empty map does not throw', () {
      expect(() => RentDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('RentDetails.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 2,
        'landlord_id': 3,
        'tenant_id': 4,
        'property_id': 5,
        'monthly_rent': 100,
        'total_amount': 120,
        'status': 'active',
        'start_date': '2024-01-01',
        'end_date': '2024-12-31',
      };

      final model = RentDetails.fromJson(json);

      expect(model.id, 2);
      expect(model.landlordId, 3);
      expect(model.monthlyRent, 100);
      expect(model.status, 'active');
    });

    test('RentDetails.fromJson empty map does not throw', () {
      expect(() => RentDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('CancelInfo.fromJson happy path', () {
      final json = <String, dynamic>{
        'title': 'Cancel',
        'reason': 'moving',
        'prev_end_date': '2024-06-01',
      };

      final model = CancelInfo.fromJson(json);

      expect(model.title, 'Cancel');
      expect(model.reason, 'moving');
      expect(model.prevEndDate, isNotNull);
    });

    test('CancelInfo.fromJson empty map does not throw', () {
      expect(() => CancelInfo.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('ThisMonthRentPayment.fromJson happy path', () {
      final json = <String, dynamic>{
        'rent_id': 1,
        'payment_status': 'paid',
        'total_paid_rent': 50,
        'due_rent': 10,
      };

      final model = ThisMonthRentPayment.fromJson(json);

      expect(model.rentId, 1);
      expect(model.paymentStatus, 'paid');
      expect(model.dueRent, 10);
    });

    test('ThisMonthRentPayment.fromJson empty map does not throw', () {
      expect(() => ThisMonthRentPayment.fromJson(<String, dynamic>{}), returnsNormally);
    });
  });
}