part of '_offline_payment_view.dart';

class OfflinePaymentViewNotifier extends ChangeNotifier {
  OfflinePaymentViewNotifier(this._repo);
  final PaymentsRepository _repo;

  File? paymentReceipt;
  void handleSelectReceipt(File? file) {
    paymentReceipt = file;
    notifyListeners();
  }

  OfflinePaymentMethod? selectedMethod;
  void handleSelectPaymentMethod(OfflinePaymentMethod? value) {
    selectedMethod = value;
    notifyListeners();
  }

  // Nota de pago (opcional). Se lee en handleFormSubmit.
  late final paymentNoteController = TextEditingController();

  // Normaliza la nota: trim y null si queda vacía.
  static String? normalizePaymentNote(String? raw) {
    final _trimmed = raw?.trim();
    if (_trimmed == null || _trimmed.isEmpty) return null;
    return _trimmed;
  }

  Future<Either<String, String>> handleFormSubmit({
    required int invoiceId,
    required String paymentType,
  }) async {
    return await _repo.manageOfflinePayment(
      gatewayId: selectedMethod!.id!,
      invoiceId: invoiceId,
      invoiceReceipt: paymentReceipt!,
      paymentType: paymentType,
      paymentNote: normalizePaymentNote(paymentNoteController.text),
    );
  }

  bool _disposed = false;

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    paymentNoteController.dispose();
    super.dispose();
  }
}

final offlinePaymentViewProvider = ChangeNotifierProvider.autoDispose(
  (ref) => OfflinePaymentViewNotifier(ref.read(paymentsRepoProvider)),
);
