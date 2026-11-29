part of 'tenant_rent_payment_list_view.dart';


class TenantRentPaymentListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<RentPaymentDetails> {
  TenantRentPaymentListViewNotifier(this._repo) {
    initPaging();
    _eventSub = gEventListener.on<PaymentsEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final PaymentsRepository _repo;
  EventSub<PaymentsEvent>? _eventSub;

  late final searchController = TextEditingController();

  @override
  Future<PaginatedListModel<RentPaymentDetails>> fetchData(int page) {
    return Future.microtask(() => _repo.getRentPaymentList(page: page));
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    searchController.dispose();
    pageDispose();
    super.dispose();
  }
}

final tenantRentPaymentListViewProvider = ChangeNotifierProvider.autoDispose(
  (ref) => TenantRentPaymentListViewNotifier(
    ref.read(paymentsRepoProvider),
  ),
);
