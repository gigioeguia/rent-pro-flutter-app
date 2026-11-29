import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/data/models/models.dart';

void main() {
  group('Paginated list models (P4-7)', () {
    test('PaginatedListModel.fromJson happy path', () {
      final json = <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{
          'current_page': 1,
          'last_page': 2,
          'per_page': 10,
          'total': 15,
          'data': <Map<String, dynamic>>[
            <String, dynamic>{'id': 1},
            <String, dynamic>{'id': 2},
          ],
        },
      };

      final model = PaginatedListModel<Map<String, dynamic>>.fromJson(
        json,
        (j) => j,
      );

      expect(model.message, 'ok');
      expect(model.data, isNotNull);
      expect(model.data!.currentPage, 1);
      expect(model.data!.lastPage, 2);
      expect(model.data!.data, hasLength(2));
    });

    test('PaginatedListModel.fromJson empty map does not throw', () {
      expect(
        () => PaginatedListModel<Map<String, dynamic>>.fromJson(
          <String, dynamic>{},
          (j) => j,
        ),
        returnsNormally,
      );
    });

    test('PaginatedData.fromJson happy path', () {
      final json = <String, dynamic>{
        'current_page': 2,
        'last_page': 3,
        'per_page': 5,
        'total': 12,
        'data': <Map<String, dynamic>>[
          <String, dynamic>{'id': 7},
        ],
      };

      final data = PaginatedData<Map<String, dynamic>>.fromJson(
        json,
        (j) => j,
      );

      expect(data.currentPage, 2);
      expect(data.total, 12);
      expect(data.data, hasLength(1));
    });

    test('PaginatedData.fromJson empty map does not throw', () {
      expect(
        () => PaginatedData<Map<String, dynamic>>.fromJson(
          <String, dynamic>{},
          (j) => j,
        ),
        returnsNormally,
      );
    });
  });
}