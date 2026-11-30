import 'package:flutter/foundation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../data/models/models.dart' show PaginatedListModel;

export 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

mixin PaginatedControllerMixin<T> {
  bool _hasMore = true;

  late final PagingController<int, T> pagingController = PagingController<int, T>(
    getNextPageKey: _getNextPageKey,
    fetchPage: _fetchPage,
  );

  Future<PaginatedListModel<T>> fetchData(int page);
  void onPageError(Object error) {}
  void getRawData(PaginatedListModel<T> data) {}

  int? _getNextPageKey(PagingState<int, T> state) {
    if (state.keys.isEmpty) {
      _hasMore = true;
      return 1;
    }
    if (!_hasMore) return null;
    return state.keys.last + 1;
  }

  Future<List<T>> _fetchPage(int pageKey) async {
    try {
      final response = await Future.microtask(() => fetchData(pageKey));

      final data = response.data;
      if (data == null) {
        throw Exception('No data found in the response.');
      }
      getRawData(response);

      _hasMore = !(data.currentPage == data.lastPage);
      return data.data ?? <T>[];
    } catch (error) {
      onPageError(error);
      rethrow;
    }
  }

  void initPaging() {
    // v6: PagingController se auto-dispara al construir el layout.
    // Se conserva el método por compatibilidad con las vistas existentes.
  }

  void initRefreshListener() {}

  @mustCallSuper
  void pageDispose() {
    pagingController.dispose();
  }
}
