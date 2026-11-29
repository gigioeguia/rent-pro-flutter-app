part of 'tenant_wishlist_view.dart';


class TenantWishListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<FavoriteProperty> {
  TenantWishListViewNotifier(this._repo) {
    initPaging();
    _eventSub = gEventListener.on<PropertyEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final PropertyRepository _repo;
  EventSub<PropertyEvent>? _eventSub;

  @override
  Future<PaginatedListModel<FavoriteProperty>> fetchData(int page) {
    return Future.microtask(() => _repo.getFavorites(page: page));
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    pageDispose();
    super.dispose();
  }
}

final tenantWishListViewProvider = ChangeNotifierProvider.autoDispose(
  (ref) => TenantWishListViewNotifier(ref.read(propertyRepoProvider)),
);
