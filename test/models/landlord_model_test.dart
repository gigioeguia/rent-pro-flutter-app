import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('Landlord models (P4-7)', () {
    // Labor
    test('LaborDetails.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'name': 'L'},
      };
      final model = LaborDetails.fromJson(json);
      expect(model.message, 'ok');
      expect(model.labor, isNotNull);
    });

    test('LaborDetails.fromJson empty map does not throw', () {
      expect(() => LaborDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('LaborDetails.toJson serializes', () {
      final model = LaborDetails(message: 'ok');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    test('Labor.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'name': 'L', 'salary': 10};
      final model = Labor.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'L');
    });

    test('Labor.fromJson empty map does not throw', () {
      expect(() => Labor.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Labor.toJson serializes', () {
      final model = Labor(id: 1, name: 'L');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // Dashboard
    test('DashboardDataModel.fromJson happy path', () {
      final json = <String, dynamic>{'message': 'ok', 'data': <String, dynamic>{'x': 1}};
      final model = DashboardDataModel<Map<String, dynamic>>.fromJson(json, (j) => j);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
    });

    test('DashboardDataModel.fromJson empty map does not throw', () {
      expect(() => DashboardDataModel<Map<String, dynamic>>.fromJson(<String, dynamic>{}, (j) => j), returnsNormally);
    });

    test('DashboardPropertyChart.fromJson happy path', () {
      final json = <String, dynamic>{'total_properties': 10, 'occupied': 5};
      final model = DashboardPropertyChart.fromJson(json);
      expect(model.totalProperties, 10);
      expect(model.occupied, 5);
    });

    test('DashboardPropertyChart.fromJson empty map does not throw', () {
      expect(() => DashboardPropertyChart.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('DashboardOverviewData.fromJson happy path', () {
      final json = <String, dynamic>{'current_balance': 1, 'total_properties': 2};
      final model = DashboardOverviewData.fromJson(json);
      expect(model.currentBalance, 1);
      expect(model.totalProperties, 2);
    });

    test('DashboardOverviewData.fromJson empty map does not throw', () {
      expect(() => DashboardOverviewData.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('DashboardAccountingChartModel.fromJson happy path', () {
      final json = <String, dynamic>{'total_income': 10, 'status': 'profit'};
      final model = DashboardAccountingChartModel.fromJson(json);
      expect(model.totalIncome, 10);
      expect(model.status, 'profit');
    });

    test('DashboardAccountingChartModel.fromJson empty map does not throw', () {
      expect(() => DashboardAccountingChartModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('ChartData.fromJson happy path', () {
      final json = <String, dynamic>{'date': '2024-01-01', 'amount': 5};
      final model = ChartData.fromJson(json);
      expect(model.date, '2024-01-01');
      expect(model.amount, 5);
    });

    test('ChartData.fromJson empty map does not throw', () {
      expect(() => ChartData.fromJson(<String, dynamic>{}), returnsNormally);
    });

    // Subscription
    test('SubscriptionPlanModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'subscriptionName': 'Basic'},
        ],
      };
      final model = SubscriptionPlanModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, hasLength(1));
    });

    test('SubscriptionPlanModel.fromJson empty map does not throw', () {
      expect(() => SubscriptionPlanModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('SubscriptionPlan.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'subscriptionName': 'Basic', 'duration': 1};
      final model = SubscriptionPlan.fromJson(json);
      expect(model.id, 1);
      expect(model.subscriptionName, 'Basic');
    });

    test('SubscriptionPlan.fromJson empty map does not throw', () {
      expect(() => SubscriptionPlan.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Feature.fromJson happy path', () {
      final json = <String, dynamic>{'name': 'F', 'status': 1};
      final model = Feature.fromJson(json);
      expect(model.name, 'F');
      expect(model.isAvailable, isTrue);
    });

    test('Feature.fromJson empty map does not throw', () {
      expect(() => Feature.fromJson(<String, dynamic>{}), returnsNormally);
    });

    // Tenancy agreement
    test('LandlordTenancyAgreementListModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'title': 'T'},
        ],
      };
      final model = LandlordTenancyAgreementListModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, hasLength(1));
    });

    test('LandlordTenancyAgreementListModel.fromJson empty map does not throw', () {
      expect(() => LandlordTenancyAgreementListModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('LandlordTenancyAgreementListModel.toJson serializes', () {
      final model = LandlordTenancyAgreementListModel(message: 'ok');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    test('LandlordTenancyAgreement.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'title': 'T', 'file': 'f'};
      final model = LandlordTenancyAgreement.fromJson(json);
      expect(model.id, 1);
      expect(model.title, 'T');
    });

    test('LandlordTenancyAgreement.fromJson empty map does not throw', () {
      expect(() => LandlordTenancyAgreement.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('LandlordTenancyAgreement.toJson serializes', () {
      final model = LandlordTenancyAgreement(id: 1, title: 'T');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    // Tenant
    test('Tenant.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'name': 'T', 'email': 't@t.com'};
      final model = Tenant.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'T');
    });

    test('Tenant.fromJson empty map does not throw', () {
      expect(() => Tenant.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('TenantDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'name': 'T'},
      };
      final model = TenantDetailsModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.details, isNotNull);
    });

    test('TenantDetailsModel.fromJson empty map does not throw', () {
      expect(() => TenantDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('TenantDetails.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'name': 'T'};
      final model = TenantDetails.fromJson(json);
      expect(model.id, 1);
    });

    test('TenantDetails.fromJson empty map does not throw', () {
      expect(() => TenantDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('TenantRentInfo.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'monthly_rent': 10};
      final model = TenantRentInfo.fromJson(json);
      expect(model.id, 1);
      expect(model.monthlyRent, 10);
    });

    test('TenantRentInfo.fromJson empty map does not throw', () {
      expect(() => TenantRentInfo.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('TenantRentPaymentInfo.fromJson happy path', () {
      final json = <String, dynamic>{'rent_id': 1, 'payment_status': 'paid'};
      final model = TenantRentPaymentInfo.fromJson(json);
      expect(model.rentId, 1);
      expect(model.paymentStatus, 'paid');
    });

    test('TenantRentPaymentInfo.fromJson empty map does not throw', () {
      expect(() => TenantRentPaymentInfo.fromJson(<String, dynamic>{}), returnsNormally);
    });

    // Withdraw
    test('AdminWithdrawMethodModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'name': 'W'},
        ],
      };
      final model = AdminWithdrawMethodModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, hasLength(1));
    });

    test('AdminWithdrawMethodModel.fromJson empty map does not throw', () {
      expect(() => AdminWithdrawMethodModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('AdminWithdrawMethod.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'name': 'W', 'status': 1};
      final model = AdminWithdrawMethod.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'W');
    });

    test('AdminWithdrawMethod.fromJson empty map does not throw', () {
      expect(() => AdminWithdrawMethod.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Meta.fromJson happy path', () {
      final json = <String, dynamic>{'label': 'L', 'input': 'I'};
      final model = Meta.fromJson(json);
      expect(model.label, 'L');
      expect(model.input, 'I');
    });

    test('Meta.fromJson empty map does not throw', () {
      expect(() => Meta.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('UserWithdrawMethodModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'balance': 10, 'methods': <Map<String, dynamic>>[]},
      };
      final model = UserWithdrawMethodModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
    });

    test('UserWithdrawMethodModel.fromJson empty map does not throw', () {
      expect(() => UserWithdrawMethodModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('UserWithdrawMethodData.fromJson happy path', () {
      final json = <String, dynamic>{'balance': 10, 'methods': <Map<String, dynamic>>[]};
      final model = UserWithdrawMethodData.fromJson(json);
      expect(model.balance, 10);
      expect(model.methods, isEmpty);
    });

    test('UserWithdrawMethodData.fromJson empty map does not throw', () {
      expect(() => UserWithdrawMethodData.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('UserWithdrawMethod.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'name': 'W', 'method_id': 2};
      final model = UserWithdrawMethod.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'W');
    });

    test('UserWithdrawMethod.fromJson empty map does not throw', () {
      expect(() => UserWithdrawMethod.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('WithdrawDetailsModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'status': 'pending'},
      };
      final model = WithdrawDetailsModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
    });

    test('WithdrawDetailsModel.fromJson empty map does not throw', () {
      expect(() => WithdrawDetailsModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('WithdrawDetails.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'status': 'pending', 'amount': 10};
      final model = WithdrawDetails.fromJson(json);
      expect(model.id, 1);
      expect(model.status, 'pending');
    });

    test('WithdrawDetails.fromJson empty map does not throw', () {
      expect(() => WithdrawDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('WithdrawSummaryModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'payment_type': 'x'},
      };
      final model = WithdrawSummaryModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
    });

    test('WithdrawSummaryModel.fromJson empty map does not throw', () {
      expect(() => WithdrawSummaryModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('WithdrawSummary.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'payment_type': 'x'};
      final model = WithdrawSummary.fromJson(json);
      expect(model.id, 1);
      expect(model.paymentType, 'x');
    });

    test('WithdrawSummary.fromJson empty map does not throw', () {
      expect(() => WithdrawSummary.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Withdraw.fromJson happy path', () {
      final json = <String, dynamic>{'id': 1, 'amount': 10, 'status': 'pending'};
      final model = Withdraw.fromJson(json);
      expect(model.id, 1);
      expect(model.amount, 10);
    });

    test('Withdraw.fromJson empty map does not throw', () {
      expect(() => Withdraw.fromJson(<String, dynamic>{}), returnsNormally);
    });
  });
}