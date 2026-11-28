import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/common/pages/offline_payment/_offline_payment_view.dart';

void main() {
  group('P3-4 normalizePaymentNote', () {
    test('T1 null returns null', () {
      expect(OfflinePaymentViewNotifier.normalizePaymentNote(null), isNull);
    });

    test('T2 empty/whitespace returns null', () {
      expect(OfflinePaymentViewNotifier.normalizePaymentNote(''), isNull);
      expect(OfflinePaymentViewNotifier.normalizePaymentNote('   '), isNull);
      expect(OfflinePaymentViewNotifier.normalizePaymentNote('\t\n'), isNull);
    });

    test('T3 trims surrounding spaces', () {
      expect(
        OfflinePaymentViewNotifier.normalizePaymentNote('  hello  '),
        'hello',
      );
    });

    test('T4 keeps internal spaces', () {
      expect(
        OfflinePaymentViewNotifier.normalizePaymentNote('  a b c  '),
        'a b c',
      );
    });
  });

  group('P3-4 repo sends payment_note', () {
    Future<({PaymentsRepository repo, Map<String, String> captured})> setup() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final client = await HTTPDioClient.initClient(
        prefs: prefs,
        secureStorage: SecureStorageService.memory(),
      );
      await client.clearToken();

      final captured = <String, String>{};
      final mockDio = Dio();
      mockDio.interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler) {
          final formData = options.data;
          if (formData is FormData) {
            for (final entry in formData.fields) {
              captured[entry.key] = entry.value;
            }
          }
          handler.resolve(Response(
            requestOptions: options,
            data: {'message': 'Payment Successful.'},
            statusCode: 200,
          ));
        },
      ));
      client.restClient = mockDio;

      return (repo: PaymentsRepository(client), captured: captured);
    }

    test('T5 sends trimmed payment_note when provided', () async {
      final s = await setup();
      final receipt = File('${Directory.systemTemp.path}/p3_4_receipt.png')
        ..writeAsBytesSync(const [1, 2, 3]);
      final result = await s.repo.manageOfflinePayment(
        gatewayId: 1,
        invoiceId: 1,
        invoiceReceipt: receipt,
        paymentType: 'rent',
        paymentNote: OfflinePaymentViewNotifier.normalizePaymentNote('  hello  '),
      );
      expect(result.isSuccess, isTrue);
      expect(s.captured['payment_note'], 'hello');
    });

    test('T6 does not send non-empty payment_note when null', () async {
      final s = await setup();
      final receipt = File('${Directory.systemTemp.path}/p3_4_receipt.png')
        ..writeAsBytesSync(const [1, 2, 3]);
      final result = await s.repo.manageOfflinePayment(
        gatewayId: 1,
        invoiceId: 1,
        invoiceReceipt: receipt,
        paymentType: 'rent',
        paymentNote: null,
      );
      expect(result.isSuccess, isTrue);
      final value = s.captured['payment_note'];
      expect(value == null || value.trim().isEmpty, isTrue);
    });
  });

  group('P3-4 provider dispose', () {
    test('T7 dispose does not throw', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final client = await HTTPDioClient.initClient(
        prefs: prefs,
        secureStorage: SecureStorageService.memory(),
      );
      await client.clearToken();

      final mockDio = Dio();
      mockDio.interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(Response(
            requestOptions: options,
            data: {'message': 'Payment Successful.'},
            statusCode: 200,
          ));
        },
      ));
      client.restClient = mockDio;

      final container = ProviderContainer(
        overrides: [httpDioClientProvider.overrideWithValue(client)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(offlinePaymentViewProvider);
      expect(() => notifier.dispose(), returnsNormally);
    });
  });
}
