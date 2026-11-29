import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PaymentsRepository repository (P4-8)', () {
    // Helper to build a Dio whose interceptor captures the request.
    Dio capturingDio(void Function(RequestOptions, RequestInterceptorHandler) onRequest) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: onRequest));
      return dio;
    }

    group('getSecurityDepositList', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'message': 'ok',
              'data': <String, dynamic>{
                'current_page': 1,
                'last_page': 1,
                'per_page': 10,
                'total': 1,
                'data': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 2, 'invoice_no': 'INV', 'total_amount': 20},
                ],
              },
            },
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final result = await repo.getSecurityDepositList(page: 2, search: 'q');

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.securityDeposits);
        expect(captured!.queryParameters, containsPair('page', 2));
        expect(captured!.queryParameters, containsPair('search', 'q'));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data, isNotNull);
        expect(result.data!.data, hasLength(1));
        expect(result.data!.data!.first.id, 2);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getSecurityDepositList(), returnsNormally);
      });
    });

    group('getSecurityDepositDetails', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'message': 'ok',
              'data': <String, dynamic>{'id': 2, 'invoice_no': 'INV', 'total_amount': 20},
            },
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final result = await repo.getSecurityDepositDetails(7);

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.securityDeposit(7));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data, isNotNull);
        expect(result.data!.id, 2);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getSecurityDepositDetails(7), returnsNormally);
      });
    });

    group('getRentPaymentList', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'message': 'ok',
              'data': <String, dynamic>{
                'current_page': 1,
                'last_page': 1,
                'per_page': 10,
                'total': 1,
                'data': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 3, 'invoice_no': 'INV2', 'total_amount': 30, 'payment_date': '2024-01-01'},
                ],
              },
            },
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final result = await repo.getRentPaymentList(page: 2, search: 'q', status: 'paid');

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.rentPayments);
        expect(captured!.queryParameters, containsPair('page', 2));
        expect(captured!.queryParameters, containsPair('search', 'q'));
        expect(captured!.queryParameters, containsPair('payment_status', 'paid'));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data!.data, hasLength(1));
        expect(result.data!.data!.first.id, 3);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getRentPaymentList(), returnsNormally);
      });
    });

    group('getOfflinePaymentMethodList', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'message': 'ok',
              'data': <Map<String, dynamic>>[
                <String, dynamic>{'id': 1, 'name': 'Manual'},
              ],
            },
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final result = await repo.getOfflinePaymentMethodList();

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.offlinePaymentMethods);
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data, hasLength(1));
        expect(result.data!.first.id, 1);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getOfflinePaymentMethodList(), returnsNormally);
      });
    });

    group('manageOfflinePayment', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'Payment Successful.'},
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final tempFile = File('${Directory.systemTemp.path}/receipt.png')
          ..writeAsBytesSync(<int>[1, 2, 3]);
        addTearDown(() {
          if (tempFile.existsSync()) tempFile.deleteSync();
        });

        final result = await repo.manageOfflinePayment(
          gatewayId: 5,
          invoiceId: 9,
          invoiceReceipt: tempFile,
          paymentNote: 'note',
          paymentType: 'offline',
        );

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.offlinePayment(5, 9));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(captured!.data, isA<FormData>());
        expect(result.isSuccess, isTrue);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final tempFile = File('${Directory.systemTemp.path}/receipt2.png')
          ..writeAsBytesSync(<int>[1, 2, 3]);
        addTearDown(() {
          if (tempFile.existsSync()) tempFile.deleteSync();
        });

        final result = await repo.manageOfflinePayment(
          gatewayId: 5,
          invoiceId: 9,
          invoiceReceipt: tempFile,
          paymentType: 'offline',
        );
        // Either.failure or success depending on message; must not throw
        expect(result, isNotNull);
      });
    });

    group('getRefundRequestList', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'message': 'ok',
              'data': <String, dynamic>{
                'current_page': 1,
                'last_page': 1,
                'per_page': 10,
                'total': 1,
                'data': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 4, 'deposit_id': 3, 'status': 'pending'},
                ],
              },
            },
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final result = await repo.getRefundRequestList(page: 2, status: 'pending');

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.refundRequests);
        expect(captured!.queryParameters, containsPair('page', 2));
        expect(captured!.queryParameters, containsPair('status', 'pending'));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data!.data, hasLength(1));
        expect(result.data!.data!.first.id, 4);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getRefundRequestList(), returnsNormally);
      });
    });

    group('getRefundReasonList', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'message': 'ok',
              'data': <Map<String, dynamic>>[
                <String, dynamic>{'id': 1, 'reason': 'r'},
              ],
            },
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final result = await repo.getRefundReasonList();

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.refundReasons);
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data, hasLength(1));
        expect(result.data!.first.id, 1);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getRefundReasonList(), returnsNormally);
      });
    });

    group('manageRefundRequest', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'id': 5, 'deposit_id': 3, 'status': 'pending'},
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final data = RefundRequestDetails.fromJson(<String, dynamic>{
          'id': 1,
          'deposit_id': 3,
          'status': 'pending',
        });
        final result = await repo.manageRefundRequest(data: data);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.refundRequests);
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(captured!.data, isA<FormData>());
        expect(result.isSuccess, isTrue);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final data = RefundRequestDetails.fromJson(<String, dynamic>{});
        final result = await repo.manageRefundRequest(data: data);
        expect(result, isNotNull);
      });
    });

    group('makeRefundPayment', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'ok', 'data': <String, dynamic>{'id': 6, 'status': 'paid'}},
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final tempFile = File('${Directory.systemTemp.path}/refund.png')
          ..writeAsBytesSync(<int>[1, 2, 3]);
        addTearDown(() {
          if (tempFile.existsSync()) tempFile.deleteSync();
        });

        final result = await repo.makeRefundPayment(id: 9, file: tempFile);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.makeRefundPayment(9));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(captured!.data, isA<FormData>());
        expect(result.isSuccess, isTrue);
      });
    });

    group('approveRefundPayment', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'ok', 'data': <String, dynamic>{'id': 6, 'status': 'approved'}},
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final result = await repo.approveRefundPayment(9);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.approveRefundPayment(9));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.isSuccess, isTrue);
      });
    });

    group('getInvoiceDetails', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'ok', 'html': '<p>x</p>', 'data': <String, dynamic>{'id': 1, 'total_amount': 10.5}},
            statusCode: 200,
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final result = await repo.getInvoiceDetails('/some/invoice/path');

        expect(captured!.method, 'GET');
        expect(captured!.path, '/some/invoice/path');
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data, isNotNull);
        expect(result.data!.id, 1);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getInvoiceDetails('/p'), returnsNormally);
      });
    });

    // Error mapping: representative getSecurityDepositList (throws Exception)
    group('error mapping', () {
      test('T1 DioException maps to Exception (getSecurityDepositList)', () async {
        final dio = capturingDio((options, handler) {
          handler.reject(DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response(requestOptions: options, statusCode: 400, data: <String, dynamic>{'message': 'boom'}),
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getSecurityDepositList(), throwsA(isA<Exception>()));
      });

      test('T2 non-200 status throws (getSecurityDepositList)', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 404));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);
        expect(() => repo.getSecurityDepositList(), throwsA(isA<Exception>()));
      });

      test('T3 DioException maps to Either.failure (manageOfflinePayment)', () async {
        final dio = capturingDio((options, handler) {
          handler.reject(DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response(requestOptions: options, statusCode: 400, data: <String, dynamic>{'message': 'boom'}),
          ));
        });
        final client = await makeHttpClient(dio: dio);
        await client.setToken('test-token', false);
        final repo = PaymentsRepository(client);

        final tempFile = File('${Directory.systemTemp.path}/receipt3.png')
          ..writeAsBytesSync(<int>[1, 2, 3]);
        addTearDown(() {
          if (tempFile.existsSync()) tempFile.deleteSync();
        });

        final result = await repo.manageOfflinePayment(
          gatewayId: 1,
          invoiceId: 2,
          invoiceReceipt: tempFile,
          paymentType: 'offline',
        );
        expect(result.isFailure, isTrue);
      });
    });
  });
}
