import 'package:material_ui/material_ui.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../data/repositories/repositories.dart';
import '../../../../widgets/widgets.dart';

class OnlinePaymentView extends ConsumerStatefulWidget {
  const OnlinePaymentView({
    super.key,
    required this.invoiceId,
    required this.paymentType,
    this.payableAmount,
    this.onPayment,
  });

  final int invoiceId;
  final PaymentType paymentType;
  final num? payableAmount;
  final void Function(Either<String, String> result)? onPayment;

  @override
  ConsumerState<OnlinePaymentView> createState() => _OnlinePaymentViewState();

  static Either<String, String>? resolvePaymentResult(Uri? url) {
    final _status = url?.queryParameters['status'];
    if (_status == 'success') {
      return Either.success('Payment completed successfully.');
    }
    if (_status == 'failed') {
      final _message = url?.queryParameters['message'];
      return Either.failure(_message ?? 'Payment failed successfully.');
    }
    return null;
  }
}

class _OnlinePaymentViewState extends ConsumerState<OnlinePaymentView> {
  late InAppWebViewController webViewController;
  late PullToRefreshController pullToRefreshController;

  bool _paymentHandled = false;

  String get urlPath {
    final _userId = ref.read(userRepositoryProvider).valueOrNull?.id;
    final _url = switch (widget.paymentType) {
      PaymentType.rentPayment || PaymentType.securityDeposit =>
        'online-payments-gateways/${widget.invoiceId}/${_userId ?? ""}?payment_type=${widget.paymentType.status}&platform=app',
      PaymentType.subscription => 'payments-gateways/${widget.invoiceId}/${_userId ?? ""}?platform=app',
    };

    return _url;
  }

  @override
  void initState() {
    super.initState();

    pullToRefreshController = PullToRefreshController(
      onRefresh: () async {
        await webViewController.reload();
      },
      settings: PullToRefreshSettings(),
    );
  }

  @override
  void dispose() {
    pullToRefreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('Online Payment'),
      ),
      body: ScaffoldBodyWrapper(
        body: InAppWebView(
          initialUrlRequest: URLRequest(
            url: WebUri.uri(Uri.parse("${DAPIEndpoints.baseURL}/$urlPath")),
          ),
          onWebViewCreated: (controller) {
            webViewController = controller;
          },
          pullToRefreshController: pullToRefreshController,
          onLoadStart: (_, url) => _handlePaymentComplete(url),
          onLoadStop: (controller, url) async {
            pullToRefreshController.endRefreshing();
          },
          onProgressChanged: (controller, progress) {
            if (progress == 100) {
              pullToRefreshController.endRefreshing();
            }
          },
        ),
      ),
    );
  }

  void _handlePaymentComplete(WebUri? url) {
    if (_paymentHandled) return;
    final _result = OnlinePaymentView.resolvePaymentResult(url);
    if (_result == null) return;
    _paymentHandled = true;
    widget.onPayment?.call(_result);
  }
}
