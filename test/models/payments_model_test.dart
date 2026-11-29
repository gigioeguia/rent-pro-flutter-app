import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('Payments models (P4-7)', () {
    test('OfflinePaymentMethodModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'name': 'Manual'},
        ],
      };
      final model = OfflinePaymentMethodModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, hasLength(1));
    });

    test('OfflinePaymentMethodModel.fromJson empty map does not throw', () {
      expect(() => OfflinePaymentMethodModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('OfflinePaymentMethod.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'is_manual': 1,
        'name': 'Bank',
        'image': 'img',
        'manual_data': <String, dynamic>{
          'bank_info': <String, dynamic>{'bank_name': 'B', 'acc_holder': 'H', 'acc_number': '1'},
        },
      };
      final model = OfflinePaymentMethod.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'Bank');
      expect(model.manualData, isNotNull);
    });

    test('OfflinePaymentMethod.fromJson empty map does not throw', () {
      expect(() => OfflinePaymentMethod.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('ManualData.fromJson happy path', () {
      final json = <String, dynamic>{
        'bank_info': <String, dynamic>{'bank_name': 'B'},
      };
      final model = ManualData.fromJson(json);
      expect(model.bankInfo, isNotNull);
    });

    test('ManualData.fromJson empty map does not throw', () {
      expect(() => ManualData.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('BankInfo.fromJson happy path', () {
      final json = <String, dynamic>{'bank_name': 'B', 'acc_holder': 'H', 'acc_number': '1'};
      final model = BankInfo.fromJson(json);
      expect(model.bankName, 'B');
      expect(model.accNumber, '1');
    });

    test('BankInfo.fromJson empty map does not throw', () {
      expect(() => BankInfo.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('RefundRequestDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'status': 'pending'},
      };
      final model = RefundRequestDetailsModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
    });

    test('RefundRequestDetailsModel.fromJson empty map does not throw', () {
      expect(() => RefundRequestDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('RefundRequestDetails.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 2,
        'deposit_id': 3,
        'status': 'pending',
        'amount': 10,
        'created_at': '2024-01-01T00:00:00.000Z',
      };
      final model = RefundRequestDetails.fromJson(json);
      expect(model.id, 2);
      expect(model.depositId, 3);
      expect(model.status, 'pending');
    });

    test('RefundRequestDetails.fromJson empty map does not throw', () {
      expect(() => RefundRequestDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Deposit.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'invoice_no': 'INV',
        'deposit_amount': 10,
        'total_amount': 20,
      };
      final model = Deposit.fromJson(json);
      expect(model.id, 1);
      expect(model.invoiceNo, 'INV');
    });

    test('Deposit.fromJson empty map does not throw', () {
      expect(() => Deposit.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('RefundReasonModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'reason': 'r'},
        ],
      };
      final model = RefundReasonModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, hasLength(1));
    });

    test('RefundReasonModel.fromJson empty map does not throw', () {
      expect(() => RefundReasonModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('RefundReason.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'reason': 'r',
        'status': 'active',
        'created_at': '2024-01-01T00:00:00.000Z',
      };
      final model = RefundReason.fromJson(json);
      expect(model.id, 1);
      expect(model.reason, 'r');
    });

    test('RefundReason.fromJson empty map does not throw', () {
      expect(() => RefundReason.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('RentPaymentDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'total_amount': 10},
      };
      final model = RentPaymentDetailsModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
    });

    test('RentPaymentDetailsModel.fromJson empty map does not throw', () {
      expect(() => RentPaymentDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('RentPaymentDetails.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 2,
        'invoice_no': 'INV',
        'total_amount': 20,
        'payment_date': '2024-01-01',
      };
      final model = RentPaymentDetails.fromJson(json);
      expect(model.id, 2);
      expect(model.invoiceNo, 'INV');
      expect(model.paymentDate, isNotNull);
    });

    test('RentPaymentDetails.fromJson empty map does not throw', () {
      expect(() => RentPaymentDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('SecurityDepositDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'total_amount': 10},
      };
      final model = SecurityDepositDetailsModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
    });

    test('SecurityDepositDetailsModel.fromJson empty map does not throw', () {
      expect(() => SecurityDepositDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('SecurityDepositDetails.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 2,
        'invoice_no': 'INV',
        'total_amount': 20,
        'payment_date': '2024-01-01',
      };
      final model = SecurityDepositDetails.fromJson(json);
      expect(model.id, 2);
      expect(model.invoiceNo, 'INV');
    });

    test('SecurityDepositDetails.fromJson empty map does not throw', () {
      expect(() => SecurityDepositDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('PaymentData.fromJson happy path', () {
      final json = <String, dynamic>{'payment_note': 'n', 'payment_receipt': 'r'};
      final model = PaymentData.fromJson(json);
      expect(model.paymentNote, 'n');
      expect(model.paymentReceipt, 'r');
    });

    test('PaymentData.fromJson empty map does not throw', () {
      expect(() => PaymentData.fromJson(<String, dynamic>{}), returnsNormally);
    });
  });
}