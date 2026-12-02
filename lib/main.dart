import 'package:fdevs_fitkit/fdevs_fitkit.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/core/core.dart' show DAppSPrefsKeys;
import 'app/core/theme/theme.dart';
import 'app/routes/app_routes.dart';
import 'app/services/services.dart'
    show HTTPDioClient, httpDioClientProvider, AppLocaleNotifier, appLocaleProvider, SecureStorageService, CrashReporter, NoOpCrashReporter, SentryCrashReporter, CrashDataScrubber, crashReporterProvider, sharedPreferencesProvider, CrashBreadcrumbRouteObserver;
import 'i18n/strings.g.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final (_, _prefs) = await (
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]),
    SharedPreferences.getInstance(),
  ).wait;

  final _secureStorage = SecureStorageService();
  await migrateSecretsToSecureStorage(_prefs, _secureStorage);

  final crashConsent =
      _prefs.getBool(DAppSPrefsKeys.crashReportingEnabled) ?? true;
  final dsn = const String.fromEnvironment(
    'CRASH_REPORTING_DSN',
    defaultValue: '',
  );

  CrashReporter reporter = const NoOpCrashReporter();
  if (kReleaseMode && dsn.isNotEmpty && crashConsent) {
    final r = await SentryCrashReporter.init(
      dsn: dsn,
      scrubber: const CrashDataScrubber(),
      enabled: true,
    );
    if (r != null) reporter = r;
  }

  final httpClient = await HTTPDioClient.initClient(
    prefs: _prefs,
    secureStorage: _secureStorage,
    crashReporter: reporter,
  );

  runApp(
    ProviderScope(
      retry: (retryCount, error) => null,
      overrides: [
        httpDioClientProvider.overrideWithValue(httpClient),
        appLocaleProvider.overrideWith(
          (_) => AppLocaleNotifier(_prefs)..loadSaved(),
        ),
        crashReporterProvider.overrideWithValue(reporter),
        sharedPreferencesProvider.overrideWithValue(_prefs),
      ],
      child: TranslationProvider(
        child: const AcnooApp(),
      ),
    ),
  );
}

Future<void> migrateSecretsToSecureStorage(
  SharedPreferences prefs,
  SecureStorageService secure,
) async {
  final hasLegacySecrets =
      prefs.containsKey(DAppSPrefsKeys.authToken) ||
      prefs.containsKey(DAppSPrefsKeys.userEmail) ||
      prefs.containsKey(DAppSPrefsKeys.userPassword);
  if (!hasLegacySecrets) return;
  try {
    var allRemoved = true;

    final existingToken = await secure.read(SecureStorageService.authToken);
    final token = prefs.getString(DAppSPrefsKeys.authToken);
    if (token != null) {
      if (existingToken == null) {
        await secure.write(SecureStorageService.authToken, token);
      }
      final removed = await prefs.remove(DAppSPrefsKeys.authToken);
      if (!removed) allRemoved = false;
    }

    final existingEmail = await secure.read(SecureStorageService.userEmail);
    final email = prefs.getString(DAppSPrefsKeys.userEmail);
    if (email != null) {
      if (existingEmail == null) {
        await secure.write(SecureStorageService.userEmail, email);
      }
      final removed = await prefs.remove(DAppSPrefsKeys.userEmail);
      if (!removed) allRemoved = false;
    }

    final existingPassword = await secure.read(SecureStorageService.userPassword);
    final password = prefs.getString(DAppSPrefsKeys.userPassword);
    if (password != null) {
      if (existingPassword == null) {
        await secure.write(SecureStorageService.userPassword, password);
      }
      final removed = await prefs.remove(DAppSPrefsKeys.userPassword);
      if (!removed) allRemoved = false;
    }

    if (allRemoved) {
      final marked = await prefs.setBool(DAppSPrefsKeys.secureStorageMigrated, true);
      if (!marked) allRemoved = false;
    }
  } catch (e) {
    debugPrint('Secure storage migration failed: $e');
    rethrow;
  }
}

class AcnooApp extends ConsumerStatefulWidget {
  const AcnooApp({super.key});

  @override
  ConsumerState<AcnooApp> createState() => _AcnooAppState();
}

class _AcnooAppState extends ConsumerState<AcnooApp> {
  late final AppRoutes router;
  @override
  void initState() {
    super.initState();
    router = AppRoutes(ref);
  }

  @override
  Widget build(BuildContext context) {
    final appThemeProv = ref.watch(appThemeProvider);
    ref.read(appLocaleProvider);

    return DSizeUtils.init(
      context,
      builder: (_) {
        return MaterialApp.router(
          themeMode: appThemeProv.themeMode,
          theme: DAppTheme.kLightTheme,

          // darkTheme: DAppTheme.kDarkTheme,
          routerConfig: router.config(
            navigatorObservers: () => [
              CrashBreadcrumbRouteObserver(ref.read(crashReporterProvider)),
            ],
          ),

          // Bridge legacy widgets that still import package:flutter/material.dart
          // ignore: deprecated_member_use
          builder: (BuildContext context, Widget? child) {
            // ignore: deprecated_member_use
            return MaterialUiCompatibilityBridge(
              child: legacy.ScaffoldMessenger(child: child!),
            );
          },

          // Locale
          locale: TranslationProvider.of(context).flutterLocale,
          supportedLocales: AppLocaleUtils.supportedLocales,
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
        );
      },
    );
  }
}
