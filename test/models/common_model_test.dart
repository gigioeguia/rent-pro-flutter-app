import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('Common models (P4-7)', () {
    test('ContactUsResponseModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 1, 'message': 'hi'},
        ],
      };

      final model = ContactUsResponseModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.data, hasLength(1));
      expect(model.data!.first.id, 1);
    });

    test('ContactUsResponseModel.fromJson empty map does not throw', () {
      expect(() => ContactUsResponseModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('ChatBubbleModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 5,
        'sender_id': 1,
        'receiver_id': 2,
        'parent_id': 3,
        'message': 'hello',
        'created_at': '2024-01-01T00:00:00.000Z',
        'updated_at': '2024-01-02T00:00:00.000Z',
      };

      final model = ChatBubbleModel.fromJson(json);

      expect(model.id, 5);
      expect(model.message, 'hello');
      expect(model.createdAt, isNotNull);
    });

    test('ChatBubbleModel.fromJson empty map does not throw', () {
      expect(() => ChatBubbleModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('FileInfo.fromJson happy path', () {
      final json = <String, dynamic>{'ext': 'png', 'size': 12};

      final model = FileInfo.fromJson(json);

      expect(model.ext, 'png');
      expect(model.size, 12);
    });

    test('FileInfo.fromJson empty map does not throw', () {
      expect(() => FileInfo.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('LegalInfoModel.fromJson happy path (terms)', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{
          'value': <String, dynamic>{
            'term_title': 'Terms',
            'description': 'desc',
          },
        },
      };

      final model = LegalInfoModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.title, 'Terms');
      expect(model.description, 'desc');
    });

    test('LegalInfoModel.fromJson empty map does not throw', () {
      expect(() => LegalInfoModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('UserNotification.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 'n1',
        'type': 't',
        'notifiable_type': 'App\\Models\\User',
        'notifiable_id': 1,
        'data': <String, dynamic>{'id': 9, 'url': '/x'},
        'read_at': null,
        'created_at': '2024-01-01T00:00:00.000Z',
        'updated_at': '2024-01-02T00:00:00.000Z',
      };

      final model = UserNotification.fromJson(json);

      expect(model.id, 'n1');
      expect(model.data, isNotNull);
      expect(model.isUnread, isTrue);
    });

    test('UserNotification.fromJson empty map does not throw', () {
      expect(() => UserNotification.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('NotificationListModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 'n1'},
        ],
      };

      final model = NotificationListModel.fromJson(json);

      expect(model.message, 'ok');
      expect(model.data, hasLength(1));
    });

    test('NotificationListModel.fromJson empty map does not throw', () {
      expect(() => NotificationListModel.fromJson(<String, dynamic>{}), returnsNormally);
    });

    test('NotificationContent.fromJson happy path', () {
      final json = <String, dynamic>{
        'id': 1,
        'url': '/x',
        'admin_msg': 'a',
        'landlord_msg': 'l',
        'tenant_msg': 't',
      };

      final model = NotificationContent.fromJson(json);

      expect(model.id, 1);
      expect(model.tenantMsg, 't');
    });

    test('NotificationContent.fromJson empty map does not throw', () {
      expect(() => NotificationContent.fromJson(<String, dynamic>{}), returnsNormally);
    });
  });
}