/// Contrato abstracto para reporte de crashes/errores.
///
/// Permite intercambiar la implementación real (Sentry) por un no-op
/// en tests, debug o cuando no hay DSN/configuración.
abstract class CrashReporter {
  bool get isEnabled;

  Future<void> setEnabled(bool value);

  Future<void> setUser({int? id});

  Future<void> clearUser();

  void captureException(
    Object exception, {
    StackTrace? stackTrace,
    Map<String, Object?>? context,
  });

  void captureMessage(
    String message, {
    Map<String, Object?>? context,
    CrashLevel level = CrashLevel.info,
  });

  void addBreadcrumb(
    String category,
    String message, {
    Map<String, Object?>? data,
    CrashBreadcrumbType type = CrashBreadcrumbType.defaultType,
  });

  Future<void> close();
}

enum CrashLevel { debug, info, warning, error, fatal }

enum CrashBreadcrumbType { defaultType, http, navigation, user }

/// Función pura de gating para crash reporting.
bool isCrashReportingEnabled({
  required bool isRelease,
  required String dsn,
  required bool consent,
}) {
  return isRelease && dsn.isNotEmpty && consent;
}

/// Implementación que no hace nada. Usada en debug, sin DSN, sin
/// consentimiento y en tests.
class NoOpCrashReporter implements CrashReporter {
  const NoOpCrashReporter();

  @override
  bool get isEnabled => false;

  @override
  Future<void> setEnabled(bool value) async {}

  @override
  Future<void> setUser({int? id}) async {}

  @override
  Future<void> clearUser() async {}

  @override
  void captureException(
    Object exception, {
    StackTrace? stackTrace,
    Map<String, Object?>? context,
  }) {}

  @override
  void captureMessage(
    String message, {
    Map<String, Object?>? context,
    CrashLevel level = CrashLevel.info,
  }) {}

  @override
  void addBreadcrumb(
    String category,
    String message, {
    Map<String, Object?>? data,
    CrashBreadcrumbType type = CrashBreadcrumbType.defaultType,
  }) {}

  @override
  Future<void> close() async {}
}