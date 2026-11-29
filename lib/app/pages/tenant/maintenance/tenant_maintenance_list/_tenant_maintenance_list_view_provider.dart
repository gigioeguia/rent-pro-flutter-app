part of 'tenant_maintenance_list_view.dart';


class TenantMaintenanceListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<Maintenance> {
  TenantMaintenanceListViewNotifier(this._repo) {
    initPaging();
    _eventSub = gEventListener.on<MaintenanceEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final MaintenanceRepository _repo;
  EventSub<MaintenanceEvent>? _eventSub;

  late final searchController = TextEditingController();

  @override
  Future<PaginatedListModel<Maintenance>> fetchData(int page) {
    return Future.microtask(
      () => _repo.getMaintenanceList(
        page: page,
        search: searchController.text,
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

final tenantMaintenanceListViewProvider = ChangeNotifierProvider.autoDispose(
  (ref) => TenantMaintenanceListViewNotifier(
    ref.read(maintenanceRepoProvider),
  ),
);
