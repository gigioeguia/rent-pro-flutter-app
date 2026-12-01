import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/core.dart' show DAppSPrefsKeys;
import '_crash_reporter.dart';

/// Provider de SharedPreferences (override en main).
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

/// Provider del reporter de crashes (override en main).
final crashReporterProvider = Provider<CrashReporter>((ref) {
  return const NoOpCrashReporter();
});

/// Notifier del consentimiento de crash reporting.
class CrashReportingConsentNotifier extends Notifier<bool> {
  @override
  bool build() {
    final prefs = ref.read(sharedPreferencesProvider);
    return prefs.getBool(DAppSPrefsKeys.crashReportingEnabled) ?? true;
  }

  Future<void> setEnabled(bool value) async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(DAppSPrefsKeys.crashReportingEnabled, value);
    await ref.read(crashReporterProvider).setEnabled(value);
    state = value;
  }
}

final crashReportingEnabledProvider =
    NotifierProvider<CrashReportingConsentNotifier, bool>(
  CrashReportingConsentNotifier.new,
);