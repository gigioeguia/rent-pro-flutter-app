part of 'tenant_refund_request_list_view.dart';


class TenantRefundRequestListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<RefundRequestDetails> {
  TenantRefundRequestListViewNotifier(this._repo) {
    initPaging();
    _eventSub = gEventListener.on<PaymentsEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final PaymentsRepository _repo;
  EventSub<PaymentsEvent>? _eventSub;

  @override
  Future<PaginatedListModel<RefundRequestDetails>> fetchData(int page) {
    return Future.microtask(() => _repo.getRefundRequestList(page: page));
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    pageDispose();
    super.dispose();
  }
}

final tenantRefundRequestListViewProvider = ChangeNotifierProvider.autoDispose(
  (ref) => TenantRefundRequestListViewNotifier(
    ref.read(paymentsRepoProvider),
  ),
);
