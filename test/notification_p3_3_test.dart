import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fdevs_fitkit/fdevs_fitkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/models/models.dart' as model;
import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/common/notifications/notification_details_view.dart';
import 'package:rent_pro_own/i18n/strings.g.dart';

class _FakeUserRepository extends UserRepository {
  @override
  FutureOr<model.User?> build() async {
    httpClient = ref.watch(httpDioClientProvider);
    return null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P3-3 resolveMessage', () {
    test('T1 returns tenantMsg when isTenant is true', () {
      final n = model.UserNotification(
        data: model.NotificationContent(
          tenantMsg: 'tenant hello',
          landlordMsg: 'landlord hi',
        ),
      );
      expect(NotificationDetailsView.resolveMessage(n, true), 'tenant hello');
    });

    test('T2 returns landlordMsg when isTenant is false', () {
      final n = model.UserNotification(
        data: model.NotificationContent(
          tenantMsg: 'tenant hello',
          landlordMsg: 'landlord hi',
        ),
      );
      expect(NotificationDetailsView.resolveMessage(n, false), 'landlord hi');
    });

    test('T3 returns null when data is null', () {
      final n = model.UserNotification();
      expect(NotificationDetailsView.resolveMessage(n, true), isNull);
      expect(NotificationDetailsView.resolveMessage(n, false), isNull);
    });

    test('T4 returns null when the role message is null', () {
      final n = model.UserNotification(
        data: model.NotificationContent(
          tenantMsg: null,
          landlordMsg: 'landlord hi',
        ),
      );
      expect(NotificationDetailsView.resolveMessage(n, true), isNull);
    });
  });

  group('P3-3 NotificationDetailsView widget', () {
    Future<Widget> buildSubject(model.UserNotification notification) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final client = await HTTPDioClient.initClient(
        prefs: prefs,
        secureStorage: SecureStorageService.memory(),
      );
      final mockDio = Dio();
      mockDio.interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(Response(
            requestOptions: options,
            statusCode: 200,
            data: <String, dynamic>{'success': true},
          ));
        },
      ));
      client.restClient = mockDio;

      return MediaQuery(
        data: const MediaQueryData(size: Size(375, 812)),
        child: Builder(
          builder: (context) {
            return DSizeUtils.init(
              context,
              builder: (_) => ProviderScope(
                overrides: [
                  httpDioClientProvider.overrideWithValue(client),
                  appLocaleProvider.overrideWith(
                    (ref) => AppLocaleNotifier(prefs)..loadSaved(),
                  ),
                  userRepositoryProvider.overrideWith(() => _FakeUserRepository()),
                ],
                child: TranslationProvider(
                  child: MaterialApp(
                    home: Scaffold(
                      body: NotificationDetailsView(notification: notification),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
    }

    testWidgets('renders the resolved message', (tester) async {
      final notification = model.UserNotification(
        data: model.NotificationContent(
          tenantMsg: 'tenant hello',
          landlordMsg: 'landlord hi',
        ),
        createdAt: null,
      );

      final subject = await buildSubject(notification);
      await tester.pumpWidget(subject);
      await tester.pumpAndSettle();

      // Sin usuario autenticado -> isTenant false -> landlordMsg.
      expect(find.text('landlord hi'), findsWidgets);
      expect(find.text('N/A'), findsOneWidget);
    });
  });
}
