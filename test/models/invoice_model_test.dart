import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('Invoice models (P4-7)', () {
    test('InvoiceDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'html': '<p>x</p>',
        'data': <String, dynamic>{'id': 1, 'total_amount': 10.5},
      };

      final model = InvoiceDetailsModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.html, contains('x'));
      expect(model.data, isNotNull);
      expect(model.data!.id, 1);
    });

    test('InvoiceDetailsModel.fromJson empty map does not throw', () {
      expect(() => InvoiceDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('InvoiceDetails.fromJson happy path', () {
      final json = <String, dynamic>{'id': 2, 'total_amount': 5};

      final model = InvoiceDetails.fromJson(json);

      expect(model.id, 2);
      expect(model.totalAmount, 5);
    });

    test('InvoiceDetails.fromJson empty map does not throw', () {
      expect(() => InvoiceDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });
  });
}