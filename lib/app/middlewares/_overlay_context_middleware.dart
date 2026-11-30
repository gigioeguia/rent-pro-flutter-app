import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/services.dart';

class OverlayContextMiddleware extends AutoRouteGuard {
  OverlayContextMiddleware(this.ref);
  final WidgetRef ref;
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = router.navigatorKey.currentContext;
      if (ctx == null) return;
      ref.read(globalOverlayService).setContext(ctx);
    });
    return resolver.next();
  }

  void handleContextUsages(StackRouter router) {
    final ctx = router.navigatorKey.currentContext;
    if (ctx == null) return;
    ref.read(globalOverlayService).setContext(ctx);
  }
}
