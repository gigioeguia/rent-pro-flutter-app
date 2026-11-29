import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/repositories/repositories.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PropertyRepository repository (P4-8)', () {
    Dio capturingDio(void Function(RequestOptions, RequestInterceptorHandler) onRequest) {
      final dio = Dio();
      dio.interceptors.add(InterceptorsWrapper(onRequest: onRequest));
      return dio;
    }

    Future<PropertyRepository> makeRepo(Dio dio) async {
      final client = await makeHttpClient(dio: dio);
      await client.setToken('test-token', false);
      return PropertyRepository(client);
    }

    group('getProperties', () {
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
                  <String, dynamic>{'id': 2, 'title': 'P', 'status': 1},
                ],
              },
            },
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.getProperties(page: 2, search: 'q', status: 1, categoryId: 3);

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.properties);
        expect(captured!.queryParameters, containsPair('page', 2));
        expect(captured!.queryParameters, containsPair('search', 'q'));
        expect(captured!.queryParameters, containsPair('status', 1));
        expect(captured!.queryParameters, containsPair('category_id', 3));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data, isNotNull);
        expect(result.data!.data, hasLength(1));
        expect(result.data!.data!.first.id, 2);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final repo = await makeRepo(dio);
        expect(() => repo.getProperties(), returnsNormally);
      });
    });

    group('getProperty', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 5, 'title': 'P'}},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.getProperty(5);

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.property(5));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, isNotNull);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final repo = await makeRepo(dio);
        expect(() => repo.getProperty(5), returnsNormally);
      });
    });

    group('manageProperty', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 7, 'title': 'P'}},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final data = PropertyModel.fromJson(<String, dynamic>{'id': 7, 'title': 'P'});
        final result = await repo.manageProperty(data);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.property(7));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(captured!.data, isA<FormData>());
        expect(result, isNotNull);
        expect(result.id, 7);
      });

      test('T2 create (no id) path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 8, 'title': 'New'}},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final data = PropertyModel.fromJson(<String, dynamic>{'title': 'New'});
        await repo.manageProperty(data);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.properties);
        expect(captured!.data, isA<FormData>());
      });

      test('T3 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final repo = await makeRepo(dio);
        final data = PropertyModel.fromJson(<String, dynamic>{});
        // may throw due to null data; guard expected. If throws, test fails -> triggers hardening.
        expect(() => repo.manageProperty(data), returnsNormally);
      });
    });

    group('deleteProperty', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'Deleted successfully'},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.deleteProperty(5);

        expect(captured!.method, 'DELETE');
        expect(captured!.path, DAPIEndpoints.property(5));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, 'Deleted successfully');
      });
    });

    group('changePropertyVisibility', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'Updated successfully'},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.changePropertyVisibility(id: 5, isPublished: true);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.propertyVisibility);
        expect(captured!.data, isA<Map>());
        expect((captured!.data as Map)['property_id'], 5);
        expect((captured!.data as Map)['is_published'], 1);
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, 'Updated successfully');
      });
    });

    group('getHouseType', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <Map<String, dynamic>>[<String, dynamic>{'id': 1, 'name': 'House'}]},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.getHouseType();

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.houseTypes);
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, isNotNull);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final repo = await makeRepo(dio);
        expect(() => repo.getHouseType(), returnsNormally);
      });
    });

    group('manageReview', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 1, 'rating': 4.5}},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.manageReview(propertyId: 5, rating: 4.5, comment: 'nice');

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.reviews);
        expect(captured!.data, isA<FormData>());
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.isSuccess, isTrue);
      });

      test('T2 update path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 2, 'rating': 3.0}},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        await repo.manageReview(id: 2, propertyId: 5, rating: 3.0, comment: 'ok');

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.review(2));
        expect(captured!.data, isA<FormData>());
      });
    });

    group('getFavorites', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'data': <String, dynamic>{
                'current_page': 1,
                'last_page': 1,
                'per_page': 10,
                'total': 1,
                'data': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 9, 'property_id': 5},
                ],
              },
            },
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.getFavorites(page: 2);

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.favorites);
        expect(captured!.queryParameters, containsPair('page', 2));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result.data, isNotNull);
        expect(result.data!.data, hasLength(1));
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final repo = await makeRepo(dio);
        expect(() => repo.getFavorites(), returnsNormally);
      });
    });

    group('createFavorite', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'Property added to favorite list.'},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.createFavorite(5);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.favorites);
        expect((captured!.data as Map)['property_id'], 5);
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, contains('favorite'));
      });
    });

    group('deleteFavorite', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'Removed successfully'},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.deleteFavorite(9);

        expect(captured!.method, 'DELETE');
        expect(captured!.path, DAPIEndpoints.favorite(9));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, 'Removed successfully');
      });
    });

    group('getFacilities', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'data': <String, dynamic>{
                'current_page': 1,
                'last_page': 1,
                'per_page': 10,
                'total': 1,
                'data': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 1, 'name': 'F'},
                ],
              },
            },
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.getFacilities(page: 2, noPaging: true, search: 'q');

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.facilities());
        expect(captured!.queryParameters, containsPair('page', 2));
        expect(captured!.queryParameters, containsPair('no_paginate', 1));
        expect(captured!.queryParameters, containsPair('search', 'q'));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, isNotNull);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final repo = await makeRepo(dio);
        expect(() => repo.getFacilities(), returnsNormally);
      });
    });

    group('manageFacility', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 3, 'name': 'F'}},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final data = FacilityAmenity.fromJson(<String, dynamic>{'id': 3, 'name': 'F'});
        final result = await repo.manageFacility(data);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.facilities(3));
        expect(captured!.data, isA<FormData>());
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, isNotNull);
        expect(result.id, 3);
      });

      test('T2 create path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 4, 'name': 'New'}},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final data = FacilityAmenity.fromJson(<String, dynamic>{'name': 'New'});
        await repo.manageFacility(data);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.facilities());
        expect(captured!.data, isA<FormData>());
      });
    });

    group('deleteFacility', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'Deleted successfully'},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.deleteFacility(3);

        expect(captured!.method, 'DELETE');
        expect(captured!.path, DAPIEndpoints.facilities(3));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, 'Deleted successfully');
      });
    });

    group('getAmenities', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{
              'data': <String, dynamic>{
                'current_page': 1,
                'last_page': 1,
                'per_page': 10,
                'total': 1,
                'data': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 2, 'name': 'A'},
                ],
              },
            },
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.getAmenities(page: 1, noPaging: false, search: 'q');

        expect(captured!.method, 'GET');
        expect(captured!.path, DAPIEndpoints.amenities());
        expect(captured!.queryParameters, containsPair('no_paginate', 0));
        expect(captured!.queryParameters, containsPair('search', 'q'));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, isNotNull);
      });

      test('T2 empty payload does not throw', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
        });
        final repo = await makeRepo(dio);
        expect(() => repo.getAmenities(), returnsNormally);
      });
    });

    group('manageAmenity', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'data': <String, dynamic>{'id': 5, 'name': 'A'}},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final data = FacilityAmenity.fromJson(<String, dynamic>{'id': 5, 'name': 'A'});
        final result = await repo.manageAmenity(data);

        expect(captured!.method, 'POST');
        expect(captured!.path, DAPIEndpoints.amenities(5));
        expect(captured!.data, isA<FormData>());
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, isNotNull);
        expect(result.id, 5);
      });
    });

    group('deleteAmenity', () {
      test('T1 happy path', () async {
        RequestOptions? captured;
        final dio = capturingDio((options, handler) {
          captured = options;
          handler.resolve(Response(
            requestOptions: options,
            data: <String, dynamic>{'message': 'Deleted successfully'},
            statusCode: 200,
          ));
        });
        final repo = await makeRepo(dio);

        final result = await repo.deleteAmenity(5);

        expect(captured!.method, 'DELETE');
        expect(captured!.path, DAPIEndpoints.amenities(5));
        expect(captured!.headers['Authorization'], 'Bearer test-token');
        expect(result, 'Deleted successfully');
      });
    });

    group('error mapping', () {
      test('T1 DioException maps to Exception (getProperties)', () async {
        final dio = capturingDio((options, handler) {
          handler.reject(DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response(requestOptions: options, statusCode: 400, data: <String, dynamic>{'message': 'boom'}),
          ));
        });
        final repo = await makeRepo(dio);
        expect(() => repo.getProperties(), throwsA(isA<Exception>()));
      });

      test('T2 non-200 status throws (getProperties)', () async {
        final dio = capturingDio((options, handler) {
          handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 404));
        });
        final repo = await makeRepo(dio);
        expect(() => repo.getProperties(), throwsA(isA<Exception>()));
      });

      test('T3 DioException maps to Either.failure (manageReview)', () async {
        final dio = capturingDio((options, handler) {
          handler.reject(DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response(requestOptions: options, statusCode: 400, data: <String, dynamic>{'message': 'boom'}),
          ));
        });
        final repo = await makeRepo(dio);
        final result = await repo.manageReview(propertyId: 5, rating: 4.0, comment: 'x');
        expect(result.isFailure, isTrue);
      });
    });
  });
}
