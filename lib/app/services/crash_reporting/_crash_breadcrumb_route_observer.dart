import 'package:material_ui/material_ui.dart';

import '_crash_reporter.dart';

/// RouteObserver que registra breadcrumbs de navegación.
class CrashBreadcrumbRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  CrashBreadcrumbRouteObserver(this.reporter);

  final CrashReporter reporter;

  void _record(Route<dynamic>? route) {
    if (route == null) return;
    final name = route.settings.name;
    if (name == null || name.isEmpty) return;
    reporter.addBreadcrumb(
      'navigation',
      name,
      type: CrashBreadcrumbType.navigation,
    );
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _record(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute != null) _record(previousRoute);
  }
}