part of 'landlord_maintenance_list_view.dart';

class LandlordMaintenanceListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<Maintenance> {
  LandlordMaintenanceListViewNotifier(this._repo) {
    initPaging();
    _eventSub = gEventListener.on<MaintenanceEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final MaintenanceRepository _repo;
  EventSub<MaintenanceEvent>? _eventSub;

  late final searchController = TextEditingController();

  MaintenanceStatus selectedStatus = MaintenanceStatus.pending;
  void changeFilter(int index) {
    final _newStatus = MaintenanceStatus.values[index];
    if (selectedStatus == _newStatus) return;

    selectedStatus = _newStatus;
    Future.delayed(Durations.short1, pagingController.refresh);
    notifyListeners();
  }

  @override
  Future<PaginatedListModel<Maintenance>> fetchData(int page) {
    return Future.microtask(
      () => _repo.getMaintenanceList(
        page: page,
        status: selectedStatus.name,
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

final landlordMaintenanceListViewProvider = ChangeNotifierProvider.autoDispose(
  (ref) => LandlordMaintenanceListViewNotifier(
    ref.read(maintenanceRepoProvider),
  ),
);
