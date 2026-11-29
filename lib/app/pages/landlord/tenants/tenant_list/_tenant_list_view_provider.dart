part of 'tenant_list_view.dart';

class TenantListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<Tenant> {
  TenantListViewNotifier(this._repo) {
    initPaging();
    _eventSub = gEventListener.on<LandlordTenantEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final LandlordTenantRepository _repo;
  EventSub<LandlordTenantEvent>? _eventSub;

  late final searchController = TextEditingController();

  TenantType selectedFilter = TenantType.newTenant;
  void changeFilter(int index) {
    final _newStatus = TenantType.values[index];
    if (selectedFilter == _newStatus) return;

    selectedFilter = _newStatus;
    Future.delayed(Durations.short1, pagingController.refresh);
    notifyListeners();
  }

  @override
  Future<PaginatedListModel<Tenant>> fetchData(int page) {
    return Future.microtask(
      () => _repo.getTenants(
        page: page,
        search: searchController.text,
        filter: selectedFilter.filterValue,
      ),
    );
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    searchController.dispose();
    pageDispose();
    super.dispose();
  }
}

final tenantListViewProvider = ChangeNotifierProvider.autoDispose(
  (ref) => TenantListViewNotifier(ref.read(landlordTenantRepoProvider)),
);
