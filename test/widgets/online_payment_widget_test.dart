import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/pages/common/pages/online_payment/_online_payment_view.dart';

import '../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('P5-2 online payment widget', () {
    testWidgets('T1 resolvePaymentResult success', (tester) async {
      final container = await pumpApp(tester, const Text('online'));
      addTearDown(container.dispose);

      final result = OnlinePaymentView.resolvePaymentResult(
        Uri.parse('https://example.com/cb?status=success'),
      );

      expect(result, isNotNull);
      expect(result!.isSuccess, isTrue);
    });

    testWidgets('T2 resolvePaymentResult failed with message', (tester) async {
      final container = await pumpApp(tester, const Text('online'));
      addTearDown(container.dispose);

      final result = OnlinePaymentView.resolvePaymentResult(
        Uri.parse('https://example.com/cb?status=failed&message=boom'),
      );

      expect(result, isNotNull);
      expect(result!.isFailure, isTrue);
    });

    testWidgets('T3 resolvePaymentResult null when no status', (tester) async {
      final container = await pumpApp(tester, const Text('online'));
      addTearDown(container.dispose);

      final result = OnlinePaymentView.resolvePaymentResult(
        Uri.parse('https://example.com/cb'),
      );

      expect(result, isNull);
    });
  });
}
