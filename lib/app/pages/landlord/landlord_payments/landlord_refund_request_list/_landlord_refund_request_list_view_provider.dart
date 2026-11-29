part of 'landlord_refund_request_list_view.dart';

class LandlordRefundRequestListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<RefundRequestDetails> {
  LandlordRefundRequestListViewNotifier(this._repo) {
    initPaging();
    final _initDate = DateTime.now().formatDate(pattern: 'yyyy-MM-dd');
    _fromDate = _toDate = _initDate;
    _eventSub = gEventListener.on<PaymentsEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final PaymentsRepository _repo;
  EventSub<PaymentsEvent>? _eventSub;

  final tabFilters = [
    ...PaymentStatus.values.where(
      (status) => !{
        PaymentStatus.pending,
        PaymentStatus.refund,
      }.contains(status),
    )
  ];

  PaymentStatus selectedFilter = PaymentStatus.all;
  void changeFilter(int index) {
    final _newStatus = tabFilters[index];
    if (selectedFilter == _newStatus) return;

    selectedFilter = _newStatus;
    Future.delayed(Durations.short1, pagingController.refresh);
    notifyListeners();
  }

  String? _fromDate;
  String? _toDate;
  void changeDataFilter({String? fromDate, String? toDate}) {
    if (_fromDate == fromDate && _toDate == toDate) return;

    _fromDate = fromDate;
    _toDate = toDate;
    Future.delayed(Durations.short1, pagingController.refresh);
    notifyListeners();
  }

  @override
  Future<PaginatedListModel<RefundRequestDetails>> fetchData(int page) {
    return Future.microtask(
      () => _repo.getRefundRequestList(
        page: page,
        status: selectedFilter.status,
        fromDate: _fromDate,
        toDate: _toDate,
      ),
    );
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    pageDispose();
    super.dispose();
  }
}

final landlordRefundRequestListViewProvider =
    ChangeNotifierProvider.autoDispose(
  (ref) => LandlordRefundRequestListViewNotifier(
    ref.read(paymentsRepoProvider),
  ),
);
