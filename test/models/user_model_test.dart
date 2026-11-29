import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/core/core.dart';
import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('User models (P4-7)', () {
    test('UserModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'id': 1, 'name': 'U'},
      };
      final model = UserModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
      expect(model.data!.id, 1);
    });

    test('UserModel.fromJson empty map does not throw', () {
      expect(() => UserModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('User.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'name': 'User',
        'email': 'a@b.com',
        'role': 'tenant',
        'phone': <String, dynamic>{'mobile_code': '+1', 'mobile_no': '123'},
      };
      final model = User.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'User');
      expect(model.phone, isNotNull);
    });

    test('User.fromJson empty map does not throw', () {
      expect(() => User.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Phone.fromJson happy path', () {
      final json = <String, dynamic>{'mobile_code': '+1', 'mobile_no': '123'};
      final model = Phone.fromJson(json);
      expect(model.mobileCode, '+1');
      expect(model.mobileNo, '123');
    });

    test('Phone.fromJson empty map does not throw', () {
      expect(() => Phone.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Phone.toJson serializes', () {
      final model = Phone(mobileCode: '+1', mobileNo: '123');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
      expect(json['mobile_code'], '+1');
    });

    test('UserDetails.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'user_id': 2,
        'address': <String, dynamic>{'city': 'X'},
      };
      final model = UserDetails.fromJson(json);
      expect(model.id, 1);
      expect(model.userId, 2);
    });

    test('UserDetails.fromJson empty map does not throw', () {
      expect(() => UserDetails.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('AddressInfo.fromJson happy path', () {
      final json = <String, dynamic>{'country': 'US', 'city': 'NY'};
      final model = AddressInfo.fromJson(json);
      expect(model.country, 'US');
      expect(model.city, 'NY');
    });

    test('AddressInfo.fromJson empty map does not throw', () {
      expect(() => AddressInfo.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('CompanyInfo.fromJson happy path', () {
      final json = <String, dynamic>{'company_name': 'Acme', 'company_ssm_no': 'SSM1'};
      final model = CompanyInfo.fromJson(json);
      expect(model.companyName, 'Acme');
      expect(model.companySsmNo, 'SSM1');
    });

    test('CompanyInfo.fromJson empty map does not throw', () {
      expect(() => CompanyInfo.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('EmergencyContact.fromJson happy path', () {
      final json = <String, dynamic>{'name': 'Mom', 'phone': '123'};
      final model = EmergencyContact.fromJson(json);
      expect(model.name, 'Mom');
    });

    test('EmergencyContact.fromJson empty map does not throw', () {
      expect(() => EmergencyContact.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Mykad.fromJson happy path', () {
      final json = <String, dynamic>{'front_image': 'front.png', 'back_image': 'back.png'};
      final model = Mykad.fromJson(json);
      expect(model.frontImage.remote, contains('front.png'));
      expect(model.backImage.remote, contains('back.png'));
    });

    test('Mykad.fromJson empty map does not throw', () {
      expect(() => Mykad.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Mykad.toJson serializes', () {
      final model = Mykad(
        frontImage: DynamicFileType(remote: 'front.png'),
        backImage: DynamicFileType(remote: 'back.png'),
      );
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
      expect(json['front_image'], contains('front.png'));
    });

    test('VehiclesInfo.fromJson happy path', () {
      final json = <String, dynamic>{'reg_no': 'ABC', 'type': 'car'};
      final model = VehiclesInfo.fromJson(json);
      expect(model.regNo, 'ABC');
    });

    test('VehiclesInfo.fromJson empty map does not throw', () {
      expect(() => VehiclesInfo.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Workplace.fromJson happy path', () {
      final json = <String, dynamic>{'company_name': 'Acme', 'city': 'NY'};
      final model = Workplace.fromJson(json);
      expect(model.companyName, 'Acme');
      expect(model.city, 'NY');
    });

    test('Workplace.fromJson empty map does not throw', () {
      expect(() => Workplace.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Country.fromJson happy path', () {
      final json = <String, dynamic>{'name': 'United States', 'code': 'US'};
      final model = Country.fromJson(json);
      expect(model.name, 'United States');
      expect(model.code, 'US');
    });

    test('Country.fromJson empty map does not throw', () {
      expect(() => Country.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('SignInModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{'token': 't'},
      };
      final model = SignInModel.fromJson(json);
      expect(model.message, 'ok');
      expect(model.data, isNotNull);
    });

    test('SignInModel.fromJson empty map does not throw', () {
      expect(() => SignInModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('SignInModel.toJson serializes', () {
      final model = SignInModel(message: 'ok');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    test('Data.fromJson happy path', () {
      final json = <String, dynamic>{'token': 't', 'id': 1};
      final model = Data.fromJson(json);
      expect(model.token, 't');
    });

    test('Data.fromJson empty map does not throw', () {
      expect(() => Data.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('Data.toJson serializes', () {
      final model = Data(token: 't');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });

    test('OtpSubmitModel.fromJson happy path', () {
      final json = <String, dynamic>{'message': 'ok', 'data': <String, dynamic>{}};
      final model = OtpSubmitModel.fromJson(json);
      expect(model.message, 'ok');
    });

    test('OtpSubmitModel.fromJson empty map does not throw', () {
      expect(() => OtpSubmitModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('OtpSubmitModel.toJson serializes', () {
      final model = OtpSubmitModel(message: 'ok');
      final json = model.toJson();
      expect(json, isA<Map<String, dynamic>>());
    });
  });
}