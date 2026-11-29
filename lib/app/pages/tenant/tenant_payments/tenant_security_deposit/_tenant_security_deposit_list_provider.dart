part of 'tenant_security_deposit_list_view.dart';


class TenantSecurityDepositListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<SecurityDepositDetails> {
  TenantSecurityDepositListViewNotifier(this._repo) {
    initPaging();
    _eventSub = gEventListener.on<PaymentsEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final PaymentsRepository _repo;
  EventSub<PaymentsEvent>? _eventSub;

  late final searchController = TextEditingController();

  @override
  Future<PaginatedListModel<SecurityDepositDetails>> fetchData(int page) {
    return Future.microtask(() => _repo.getSecurityDepositList(page: page));
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    searchController.dispose();
    pageDispose();
    super.dispose();
  }
}

final tenantSecurityDepositListViewProvider =
    ChangeNotifierProvider.autoDispose(
  (ref) => TenantSecurityDepositListViewNotifier(
    ref.read(paymentsRepoProvider),
  ),
);
