import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

import 'package:rent_pro_own/i18n/strings.g.dart';

import 'test_helpers.dart';

/// Pumps [widget] wrapped in the standard test harness (i18n + `MaterialApp` +
/// `ProviderScope` backed by a real [ProviderContainer]) and returns that
/// container for assertions.
///
/// Does not use `auto_route` nor `AcnooApp`. The caller is responsible for
/// calling `TestWidgetsFlutterBinding.ensureInitialized()` in `main()` when
/// needed; this helper calls it defensively.
Future<ProviderContainer> pumpApp(
  WidgetTester tester,
  Widget widget, {
  List<Override> overrides = const [],
  AppLocale? locale,
  bool settle = true,
}) async {
  TestWidgetsFlutterBinding.ensureInitialized();

  if (locale != null) {
    LocaleSettings.setLocale(locale);
  }

  final container = makeContainer(overrides: overrides);
  final app = makeApp(widget, container: container);

  await tester.pumpWidget(app);
  if (settle) {
    await tester.pumpAndSettle();
  }
  return container;
}

/// Builds the widget tree for [child] without pumping it.
Widget makeApp(
  Widget child, {
  required ProviderContainer container,
  AppLocale? locale,
}) {
  if (locale != null) {
    LocaleSettings.setLocale(locale);
  }
  return UncontrolledProviderScope(
    container: container,
    child: TranslationProvider(
      child: MaterialApp(home: child),
    ),
  );
}
