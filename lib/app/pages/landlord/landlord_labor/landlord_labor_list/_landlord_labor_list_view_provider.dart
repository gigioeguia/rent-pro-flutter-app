part of 'landlord_labor_list_view.dart';

class LandlordLaborListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<Labor> {
  LandlordLaborListViewNotifier(this._repo) {
    initPaging();
    _eventSub = gEventListener.on<LandlordLaborEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final LandlordLaborRepository _repo;
  EventSub<LandlordLaborEvent>? _eventSub;

  @override
  Future<PaginatedListModel<Labor>> fetchData(int page) {
    return Future.microtask(() => _repo.getLabors(page: page));
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    pageDispose();
    super.dispose();
  }
}

final landlordLaborListViewProvider = ChangeNotifierProvider.autoDispose(
  (ref) => LandlordLaborListViewNotifier(ref.read(landlordLaborRepoProvider)),
);
