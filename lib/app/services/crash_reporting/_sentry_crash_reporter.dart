// ignore_for_file: prefer_initializing_formals
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:sentry_flutter/sentry_flutter.dart';

import '_crash_data_scrubber.dart';
import '_crash_reporter.dart';

class SentryCrashReporter implements CrashReporter {
  SentryCrashReporter({
    required this.scrubber,
    required bool enabled,
  }) : _enabled = enabled;

  final CrashDataScrubber scrubber;
  bool _enabled;

  static Future<SentryCrashReporter?> init({
    required String dsn,
    required CrashDataScrubber scrubber,
    required bool enabled,
  }) async {
    if (!enabled || dsn.isEmpty) return null;
    try {
      await SentryFlutter.init((options) {
        options.dsn = dsn;
        options.sendDefaultPii = false;
        options.beforeSend = (event, hint) => scrubber.scrubEvent(event);
        options.beforeBreadcrumb = (breadcrumb, hint) =>
            scrubber.scrubBreadcrumb(breadcrumb);
        options.tracesSampleRate = 0.0;
        options.attachStacktrace = true;
        options.maxBreadcrumbs = 50;
      });
      return SentryCrashReporter(scrubber: scrubber, enabled: true);
    } catch (e) {
      debugPrint('Sentry init failed: $e');
      return null;
    }
  }

  @override
  bool get isEnabled => _enabled;

  @override
  Future<void> setEnabled(bool value) async {
    _enabled = value;
  }

  @override
  Future<void> setUser({int? id}) async {
    if (!_enabled) return;
    await Sentry.configureScope((scope) {
      scope.setUser(id == null ? null : SentryUser(id: id.toString()));
    });
  }

  @override
  Future<void> clearUser() async {
    if (!_enabled) return;
    await Sentry.configureScope((scope) {
      scope.setUser(null);
    });
  }

  @override
  void captureException(
    Object exception, {
    StackTrace? stackTrace,
    Map<String, Object?>? context,
  }) {
    if (!_enabled) return;
    Sentry.captureException(
      exception,
      stackTrace: stackTrace,
      hint: Hint.withMap(<String, dynamic>{
        'context': scrubber.scrubMap(context),
      }),
    );
  }

  @override
  void captureMessage(
    String message, {
    Map<String, Object?>? context,
    CrashLevel level = CrashLevel.info,
  }) {
    if (!_enabled) return;
    Sentry.captureMessage(
      message,
      level: _mapLevel(level),
      hint: Hint.withMap(<String, dynamic>{
        'context': scrubber.scrubMap(context),
      }),
    );
  }

  @override
  void addBreadcrumb(
    String category,
    String message, {
    Map<String, Object?>? data,
    CrashBreadcrumbType type = CrashBreadcrumbType.defaultType,
  }) {
    if (!_enabled) return;
    Sentry.addBreadcrumb(
      Breadcrumb(
        category: category,
        message: message,
        data: scrubber.scrubMap(data),
        type: _mapBreadcrumbType(type),
      ),
    );
  }

  @override
  Future<void> close() async {
    if (!_enabled) return;
    await Sentry.close();
    _enabled = false;
  }

  SentryLevel _mapLevel(CrashLevel level) {
    switch (level) {
      case CrashLevel.debug:
        return SentryLevel.debug;
      case CrashLevel.info:
        return SentryLevel.info;
      case CrashLevel.warning:
        return SentryLevel.warning;
      case CrashLevel.error:
        return SentryLevel.error;
      case CrashLevel.fatal:
        return SentryLevel.fatal;
    }
  }

  String _mapBreadcrumbType(CrashBreadcrumbType type) {
    switch (type) {
      case CrashBreadcrumbType.http:
        return 'http';
      case CrashBreadcrumbType.navigation:
        return 'navigation';
      case CrashBreadcrumbType.user:
        return 'user';
      case CrashBreadcrumbType.defaultType:
        return 'default';
    }
  }
}