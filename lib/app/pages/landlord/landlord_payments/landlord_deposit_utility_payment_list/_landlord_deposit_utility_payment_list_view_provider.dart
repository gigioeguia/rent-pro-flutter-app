part of 'landlord_deposit_utility_payment_list_view.dart';

class LandlordDepositUtilityPaymentListViewNotifier extends ChangeNotifier
    with PaginatedControllerMixin<SecurityDepositDetails> {
  LandlordDepositUtilityPaymentListViewNotifier(this._repo) {
    initPaging();
    final _initDate = DateTime.now().formatDate(pattern: 'yyyy-MM-dd');
    _fromDate = _toDate = _initDate;
    _eventSub = gEventListener.on<PaymentsEvent>().listen((_) {
      return pagingController.refresh();
    });
  }
  final PaymentsRepository _repo;
  EventSub<PaymentsEvent>? _eventSub;

  final tabFilters = [...PaymentStatus.values];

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
  Future<PaginatedListModel<SecurityDepositDetails>> fetchData(int page) {
    return Future.microtask(
      () => _repo.getSecurityDepositList(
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

final landlordDepositUtilityPaymentListViewProvider =
    ChangeNotifierProvider.autoDispose(
  (ref) => LandlordDepositUtilityPaymentListViewNotifier(
    ref.read(paymentsRepoProvider),
  ),
);
