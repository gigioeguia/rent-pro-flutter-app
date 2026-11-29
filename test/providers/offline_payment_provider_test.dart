
import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';
import 'package:rent_pro_own/app/pages/common/pages/offline_payment/_offline_payment_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 offline payment provider', () {
    Dio makeDio({bool success = true}) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
        if (success) {
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'Payment Successful.'},
            statusCode: 200,
          ));
        } else {
          handler.reject(DioException(
            requestOptions: options,
            response: Response(requestOptions: options, data: <String, dynamic>{'message': 'error'}, statusCode: 400),
            type: DioExceptionType.badResponse,
          ));
        }
      }));
      return dio;
    }

    Future<OfflinePaymentViewNotifier> makeNotifier({bool success = true, File? receipt}) async {
      final client = await makeHttpClient(dio: makeDio(success: success));
      final repo = PaymentsRepository(client);
      final container = makeContainer(
        client: client,
        overrides: [paymentsRepoProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      final notifier = container.read(offlinePaymentViewProvider);
      if (receipt != null) {
        notifier.handleSelectReceipt(receipt);
      }
      notifier.handleSelectPaymentMethod(
        OfflinePaymentMethod(id: 1, name: 'Cash'),
      );
      return notifier;
    }

    test('T1 handleFormSubmit success returns Right', () async {
      final receipt = File('${Directory.systemTemp.path}/p5_2_receipt.png')
        ..writeAsBytesSync(const [1, 2, 3]);
      final notifier = await makeNotifier(success: true, receipt: receipt);
      notifier.paymentNoteController.text = '  hello  ';

      final result = await notifier.handleFormSubmit(invoiceId: 1, paymentType: 'rent');

      expect(result.isSuccess, isTrue);
      expect(OfflinePaymentViewNotifier.normalizePaymentNote(notifier.paymentNoteController.text), 'hello');
    });

    test('T2 handleFormSubmit without receipt throws', () async {
      final notifier = await makeNotifier(success: true, receipt: null);
      // remove receipt by selecting null
      notifier.handleSelectReceipt(null);

      expect(
        notifier.handleFormSubmit(invoiceId: 1, paymentType: 'rent'),
        throwsA(anything),
      );
    });

    test('T3 normalizePaymentNote empty returns null', () {
      expect(OfflinePaymentViewNotifier.normalizePaymentNote('   '), isNull);
    });
  });
}
