# SPEC 05 (P5-4) — Crash reporting sin datos sensibles

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1, P5-2, P5-3)
> **Date:** 2026-11-30
> **Objective:** Integrar crash reporting remoto (Sentry) sin exponer datos sensibles, detrás de una interfaz testable, activo solo en release y con consentimiento del usuario, manteniendo `fvm flutter analyze --fatal-infos` y `fvm flutter test` en verde.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `sentry_flutter` | no instalado | Obligatoria | Medio | Alto (monitoreo de errores) | 0.5 d | Añadir `^10.7.0` (pub.dev) |
| `sentry_dio` | no instalado | Recomendada | Bajo | Medio (breadcrumbs HTTP) | 0.5 d | Opcional; implementar interceptor propio para evitar dependencia extra |
| `kReleaseMode` (Flutter) | incluido | Obligatoria | Bajo | Alto (gating) | — | Sin cambios |
| `String.fromEnvironment` | incluido | Obligatoria | Bajo | Alto (DSN sin hardcode) | — | Sin cambios |
| `SharedPreferences` | ^2.5.5 | Obligatoria | Bajo | Medio (consentimiento) | — | Flag `crashReportingEnabled` |
| `flutter_riverpod` | ^3.5.0 | Obligatoria | Bajo | Alto (inyección) | — | `crashReporterProvider` |
| `mocktail` | ^1.0.5 (dev) | Obligatoria | Bajo | Alto (tests) | — | Reutilizar harness P4-6 |
| Golden tests | no instalado | Opcional | Medio | Bajo | — | **Fuera de alcance** |
| `firebase_crashlytics` | no instalado | No recomendada | Alto | Bajo | — | **No adoptar**: se eligió Sentry (Q1) |

## 1. Contexto y problema

- **Problema:** No existe ningún mecanismo de crash reporting en la app. Los errores no capturados se pierden (solo `debugPrint` en debug); en producción no hay visibilidad de crashes ni de excepciones inesperadas en flujos críticos (auth, pagos, propiedades). A la vez, la app maneja datos sensibles (token, email, password, payloads de pago) que **no deben** salir del dispositivo.
- **Motivación:** Cumplir P5-4 del plan de acción: "Crash reporting sin datos sensibles — Errores monitoreados", y el hallazgo de seguridad P2-13 ("Agregar crash reporting sin datos sensibles") y deuda tecnológica §6 ("agregar crash reporting").
- **Alcance (IN):**
  1. Interfaz `CrashReporter` + `NoOpCrashReporter` + implementación `SentryCrashReporter`.
  2. Inicialización en `main.dart` solo en release, con DSN por `--dart-define`, respetando consentimiento (default on).
  3. Capa de scrubbing `CrashDataScrubber` (deny-list recursiva) aplicada en `beforeSend` y `beforeBreadcrumb`.
  4. Contexto de usuario opaco (`User.id`) cableado en `UserRepository` (set/clear).
  5. Breadcrumbs de navegación y HTTP (sanitizados, sin bodies/query).
  6. Toggle de consentimiento en settings (landlord y tenant) persistido en SharedPreferences.
  7. Interceptor de Dio para breadcrumbs HTTP.
  8. Tests unitarios del scrubber, gating y NoOp (sin red/DSN).
- **Alcance (OUT):** Firebase Crashlytics, golden tests, métricas/APM (tracing), reporte de performance, cambios de backend, widget tests de settings (diferidos a P5-5 si el acoplamiento lo requiere), captura de todos los `Either.failure` de negocio (solo excepciones inesperadas).

## 2. Objetivos

- Objetivo 1: existir una interfaz `CrashReporter` inyectable con implementación Sentry y NoOp.
- Objetivo 2: en release con DSN presente y consentimiento on, los crashes no capturados se envían a Sentry; en debug o sin DSN, NoOp (sin red).
- Objetivo 3: ningún dato sensible (email, phone, token, password, headers, body, query params, nombres, direcciones, file paths) sale en eventos ni breadcrumbs.
- Objetivo 4: el contexto de usuario se limita a un id opaco, limpiado en logout/revocación.
- Objetivo 5: el usuario puede desactivar el envío desde settings; la elección persiste y se respeta en el siguiente arranque.
- Objetivo 6: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Sistema (arranque) | Evalúa `kReleaseMode`, DSN y consentimiento | Inicializa Sentry o NoOp |
| App (crash no capturado) | FlutterError/PlatformDispatcher/runZonedGuarded | Evento enviado (release) o impreso (debug) |
| Repositorio crítico | Captura excepción inesperada | `captureException` con contexto saneado |
| `UserRepository` | Login/getUser/signOut/onRevoke | `setUser(id)` / `clearUser()` |
| Dio | Request/response | Breadcrumb HTTP sanitizado |
| Usuario | Toggle en settings | Persiste preferencia; desactiva envíos futuros |
| Desarrollador/QA | Build release con DSN + crash de prueba | Evento visible en Sentry sin PII |
| Tests | Instancian scrubber/NoOp | Sin red ni DSN |

## 4. Requisitos funcionales

### 4.1 Dependencia

- RF-1: Añadir a `pubspec.yaml`:
  ```yaml
  sentry_flutter: ^10.7.0
  ```
  (sin `sentry_dio`; se implementa interceptor propio para controlar el scrubbing.)

### 4.2 Interfaz y implementaciones

- RF-2: Crear `lib/app/services/crash_reporting/_crash_reporter.dart`:
  ```dart
  abstract class CrashReporter {
    bool get isEnabled;
    Future<void> setEnabled(bool value);
    Future<void> setUser({int? id});
    Future<void> clearUser();
    void captureException(Object exception, {StackTrace? stackTrace, Map<String, Object?>? context});
    void captureMessage(String message, {Map<String, Object?>? context, CrashLevel level = CrashLevel.info});
    void addBreadcrumb(String category, String message, {Map<String, Object?>? data, CrashBreadcrumbType type = CrashBreadcrumbType.defaultType});
    Future<void> close();
  }
  ```
  con `enum CrashLevel { debug, info, warning, error, fatal }` y `enum CrashBreadcrumbType { defaultType, http, navigation, user }`.

- RF-3: `NoOpCrashReporter` (const) implementa la interfaz sin hacer nada y con `isEnabled = false`. Usado en debug, sin DSN, sin consentimiento y en tests.

- RF-4: `SentryCrashReporter` en `_sentry_crash_reporter.dart`:
  - Factory estática `Future<SentryCrashReporter?> init({required String dsn, required CrashDataScrubber scrubber, required bool enabled})` que:
    1. Si `!enabled` retorna `null`.
    2. Llama `SentryFlutter.init((options) { options.dsn = dsn; options.sendDefaultPii = false; options.beforeSend = (event, hint) => scrubber.scrubEvent(event); options.beforeBreadcrumb = (breadcrumb, hint) => scrubber.scrubBreadcrumb(breadcrumb); options.tracesSampleRate = 0.0; })`.
    3. Retorna `SentryCrashReporter(sentry: ..., scrubber: scrubber, enabled: true)`.
  - `isEnabled` refleja el flag interno (mutado por `setEnabled`).
  - `setEnabled(false)` marca disabled; métodos de captura se vuelven no-op; `setEnabled(true)` reactiva (sin re-init).
  - `setUser` llama `Sentry.configureScope((scope) => scope.setUser(id == null ? null : SentryUser(id: id.toString())))`.
  - `clearUser` llama con `null`.
  - `captureException` llama `Sentry.captureException(exception, stackTrace: stackTrace, hint: Hint.withMap({'context': scrubber.scrubMap(context)})` solo si `isEnabled`.
  - `captureMessage` análogo con `Sentry.captureMessage`.
  - `addBreadcrumb` llama `Sentry.addBreadcrumb(Breadcrumb(...))` con data saneada, solo si `isEnabled`.
  - `close` llama `Sentry.close()`.

- RF-5: Barrel `lib/app/services/crash_reporting/crash_reporting.dart` exporta la interfaz, enums, NoOp, Sentry impl, scrubber y provider.

### 4.3 Scrubber (sin datos sensibles)

- RF-6: Crear `lib/app/services/crash_reporting/_crash_data_scrubber.dart` con `CrashDataScrubber`:
  - Constante `sensitiveKeys` (lowercase): `email`, `phone`, `telephone`, `mobile`, `token`, `access_token`, `refresh_token`, `auth`, `authorization`, `password`, `passwd`, `secret`, `api_key`, `apikey`, `key`, `bearer`, `cookie`, `set-cookie`, `body`, `payload`, `request`, `response`, `query`, `query_params`, `headers`, `name`, `first_name`, `last_name`, `full_name`, `address`, `street`, `city`, `zip`, `postal_code`, `file`, `file_path`, `path`, `filename`, `receipt`, `note`, `payment_note`, `card`, `cvv`, `iban`, `account`.
  - `bool isSensitiveKey(String key)` (case-insensitive, match por igualdad o contains).
  - `Object? scrubValue(Object? value, {int depth = 0})`:
    - si `depth > 6` → `'[truncated]'`.
    - si es `Map` → nuevo Map con cada clave saneada: si la clave es sensible → `'[redacted]'`; si no → `scrubValue(v, depth+1)`.
    - si es `List` → lista con cada elemento saneado.
    - si es `String` → si longitud > 500 → truncar a 500 + `'…[truncated]'`; si parece email/teléfono/token (regex) → `'[redacted]'`; en otro caso devolver tal cual (los strings de stack trace no se redactan aquí, Sentry los maneja).
    - otros (num, bool, null) → tal cual.
  - `Map<String, Object?> scrubMap(Map<String, Object?>? input)` → scrubValue + cast.
  - `SentryEvent? scrubEvent(SentryEvent event)`:
    - `event.user`: mantener solo `id`; poner `email/username/ipAddress` etc. a null (reconstruir `SentryUser(id: event.user?.id)`).
    - `event.request`: mantener `method` y `url` con query string eliminada (path only); `headers = null`, `data = null`, `cookies = null`.
    - `event.contexts`: scrub recursivo de cada contexto (Map).
    - `event.extra`: scrub recursivo.
    - `event.tags`: eliminar tags cuya clave sea sensible; scrub valores.
    - `event.breadcrumbs`: aplicar `scrubBreadcrumb` a cada uno.
    - devolver event.
  - `Breadcrumb? scrubBreadcrumb(Breadcrumb breadcrumb)`:
    - `breadcrumb.data`: scrub recursivo.
    - `breadcrumb.message`: si contiene patrones de email/token → `'[redacted]'` (heurística simple).
    - devolver breadcrumb.
  - Regex de email: `RegExp(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}')`.
  - Regex de token largo: `RegExp(r'[A-Za-z0-9_\-]{32,}')`.

### 4.4 Riverpod provider y consentimiento

- RF-7: Crear `lib/app/services/crash_reporting/_crash_reporting_provider.dart`:
  - `final crashReporterProvider = Provider<CrashReporter>((ref) => const NoOpCrashReporter());` (override en main).
  - `final crashReportingEnabledProvider = StateNotifierProvider<CrashReportingEnabledNotifier, bool>((ref) { final prefs = ref.watch(sharedPreferencesProvider); return CrashReportingEnabledNotifier(prefs); });` o simpler: un `Notifier<bool>` que lee/escribe SharedPreferences.
    - Si no existe `sharedPreferencesProvider`, usar `SharedPreferences.getInstance()` en el notifier (async init). Para mantener simplicidad, crear `crashReportingPrefsProvider`? 
    - Alternativa: `final crashReportingEnabledProvider = FutureProvider<bool>(...)` + `StateProvider`. 
    - Decisión: usar un `AsyncNotifier<bool>` o `Notifier<bool>` con init síncrono recibiendo prefs por override. En main, override `crashReportingEnabledProvider` con el valor inicial; pero toggle necesita escribir. 
    - Mejor: `class CrashReportingConsentNotifier extends Notifier<bool>` con `build()` leyendo `SharedPreferences.getInstance()` via `ref.read(sharedPreferencesProvider)`; si no existe, añadir `sharedPreferencesProvider` a services (o reutilizar). Verificar si existe. (Exploración: no existe; añadir export en services o en main override.)
    - Para no añadir provider nuevo global, el notifier puede llamar `SharedPreferences.getInstance()` en `build()` con `ref` y cachear. Pero `build()` debe ser síncrono. Usar `FutureProvider` + `StateProvider<bool>` combinado es más complejo.
    - Recomendación del spec: añadir `final sharedPreferencesProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError());` override en main (consistente con httpDioClientProvider override), y `CrashReportingConsentNotifier extends Notifier<bool>` que en `build()` retorna `ref.read(sharedPreferencesProvider).getBool(DAppSPrefsKeys.crashReportingEnabled) ?? true`, y `setEnabled(bool v)` escribe y `state = v`, además de llamar `ref.read(crashReporterProvider).setEnabled(v)`.
  - `crashReporterProvider` se lee en UserRepository y Dio interceptor.

- RF-8: En `main.dart`, tras calcular `reporter`, hacer `prefs.setBool` no necesario; leer consentimiento antes de init:
  ```dart
  final crashConsent = prefs.getBool(DAppSPrefsKeys.crashReportingEnabled) ?? true;
  final dsn = const String.fromEnvironment('CRASH_REPORTING_DSN', defaultValue: '');
  final CrashReporter reporter;
  if (kReleaseMode && dsn.isNotEmpty && crashConsent) {
    final r = await SentryCrashReporter.init(dsn: dsn, scrubber: CrashDataScrubber(), enabled: true);
    reporter = r ?? const NoOpCrashReporter();
  } else {
    reporter = const NoOpCrashReporter();
  }
  ```
  Overrides: `crashReporterProvider.overrideWithValue(reporter)`, `sharedPreferencesProvider.overrideWithValue(prefs)`, `crashReportingEnabledProvider` inicializado con consentimiento (el notifier lee prefs, así que no necesita override de valor, pero necesita prefs provider).

- RF-9: Toggle en settings: añadir un `SwitchListTile` (o `SettingsNavTile` extendido) al final de la lista de navegación en `LandlordSettingsView` y `TenantSettingsView`:
  ```dart
  SwitchListTile(
    title: Text(context.t.common.crashReporting), // o 'Enviar diagnóstico'
    subtitle: Text(context.t.common.crashReportingSubtitle),
    value: ref.watch(crashReportingEnabledProvider),
    onChanged: (v) => ref.read(crashReportingEnabledProvider.notifier).setEnabled(v),
  )
  ```
  Si no existe clave i18n, usar literal en inglés con TODO de i18n? Mejor añadir keys a slang? Eso toca archivos generados; para evitar, usar literales en inglés en este spec y registrar en §13 que i18n se completa en P5-5. Actually settings usan `context.t.common.*`. Para no romper analyze, usar strings literales es válido. Recomendación: usar literales `'Send diagnostic data'` y `'Helps improve the app'` con comentario `// TODO(i18n): mover a slang en P5-5`.

### 4.5 HTTPDioClient y breadcrumbs

- RF-10: Modificar `HTTPDioClient.initClient` para aceptar `CrashReporter? crashReporter` (opcional) y almacenarlo. Añadir un interceptor `CrashBreadcrumbInterceptor` que en `onResponse` y `onError` llame:
  ```dart
  crashReporter?.addBreadcrumb('http', '${requestOptions.method} ${_sanitizePath(requestOptions.uri)}', data: {'status_code': response.statusCode}, type: CrashBreadcrumbType.http);
  ```
  donde `_sanitizePath` elimina query string. En `onError`, incluir status code si disponible. No registrar bodies/headers. Solo si `crashReporter?.isEnabled == true`.

- RF-11: Exportar `CrashReporter`/`crashReporterProvider` desde `services.dart` para que `UserRepository` y views los importen.

### 4.6 UserRepository (contexto de usuario)

- RF-12: En `UserRepository`:
  - Tras `getUser()` exitoso con `_model.data`: `unawaited(ref.read(crashReporterProvider).setUser(id: _model.data?.id))`.
  - En `signOut()` y `clearUser()`: `unawaited(ref.read(crashReporterProvider).clearUser())`.
  - En `GlobalOverlayService.onRevoke` path (ya limpia user): la limpieza de user se mantiene; añadir `clearUser()` del reporter (o delegar a UserRepository.clearUser que ya lo hace). Asegurar que `clearUser()` del notifier no lanza.
  - Capturar excepciones inesperadas en `getUser`/`signIn`/`signOut` con `ref.read(crashReporterProvider).captureException(e, stackTrace: st)` en el catch (además del debugPrint), solo para excepciones no-Dio o Dio 5xx; no capturar errores de negocio (401/422). Para simplicidad: capturar en el `catch (e)` general de cada método, pero evitar capturar `DioException` con status < 500. Implementar helper `bool _shouldReport(Object e)`.

### 4.7 Captura explícita en repositorios críticos (Q2)

- RF-13: En `PropertyRepository`, `PaymentsRepository` (withdraw/refund/offline/online), `MaintenanceRepository`, `ApplicationRepository`: en bloques `catch` de métodos que hoy solo hacen `debugPrint`, añadir `ref.read(crashReporterProvider).captureException(e, stackTrace: st)` cuando `_shouldReport(e)` (excepciones inesperadas o 5xx), con contexto saneado (nombre del método, id de entidad si es numérico). No capturar errores de validación/4xx.

### 4.8 Breadcrumbs de navegación

- RF-14: En `AcnooApp` o router, añadir un observer `CrashBreadcrumbRouteObserver` (implementa `RouteObserver<PageRoute>`) que en `didPush`/`didPop` llama `crashReporter.addBreadcrumb('navigation', '${route.settings.name}', type: navigation)`. Registrarlo en `MaterialApp.router` (observers). Solo si reporter isEnabled (NoOp no hace nada).

### 4.9 Configuración y gating

- RF-15: DSN por `String.fromEnvironment('CRASH_REPORTING_DSN', defaultValue: '')` (sin default real). Activación:
  ```
  enabled = kReleaseMode && dsn.isNotEmpty && consent
  ```
  En debug, reporter = NoOp (sin envío). En release sin DSN, NoOp (degradación segura).
- RF-16: `SentryFlutter.init` se llama solo si `enabled`. Opciones:
  - `sendDefaultPii = false`
  - `beforeSend`, `beforeBreadcrumb` (scrubber)
  - `tracesSampleRate = 0.0` (sin APM en este spec)
  - `environment = kReleaseMode ? 'production' : 'debug'` (siempre production aquí)
  - `release = 'rent_pro_own@${packageInfo.version}'` (usar `PackageInfo.fromPlatform()` si disponible; si no, omitir).
  - `attachStacktrace = true`
  - `maxBreadcrumbs = 50`.

### 4.10 Tests

- RF-17: Crear `test/services/crash_data_scrubber_test.dart` (o `test/core/...`) con casos:
  - Mapa con claves sensibles → redactadas.
  - Lista anidada → saneada.
  - Email en string → redactado.
  - Token largo (≥32 chars) → redactado.
  - Claves no sensibles → preservadas.
  - `scrubEvent` mantiene solo `user.id`.
  - `scrubEvent` elimina query string de `request.url`.
  - Profundidad > 6 → truncado.
- RF-18: Crear `test/services/crash_reporter_noop_test.dart` verificando que `NoOpCrashReporter` no lanza en todos los métodos.
- RF-19: Crear `test/services/crash_reporting_gating_test.dart` (puro, sin Flutter binding si es posible) verificando la función `isCrashReportingEnabled(kReleaseMode, dsn, consent)` retorna true solo en las 3 condiciones.
- RF-20: Los tests usan el harness existente; sin red ni DSN.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios preservados; firmas públicas solo se extienden con parámetros opcionales (`crashReporter` en `HTTPDioClient.initClient`).
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (privacidad): ningún dato sensible en payloads; verificado por tests del scrubber y por inspección manual del evento en Sentry.
- RNF-4 (aislamiento): tests deterministas, sin red, sin DSN, sin backend.
- RNF-5 (degradación): si DSN vacío o !release o !consent, la app funciona igual (NoOp).
- RNF-6 (performance): breadcrumbs limitados a 50; scrubbing O(n) sobre payload; sin impacto perceptible.
- RNF-7 (estilo): nombres en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.

## 6. Flujos principales

### Flujo 1: Bootstrap
1. `main()` lee prefs/secure storage.
2. Lee consentimiento y DSN.
3. Si `kReleaseMode && dsn.isNotEmpty && consent` → `SentryCrashReporter.init(...)`; si no → `NoOpCrashReporter()`.
4. `HTTPDioClient.initClient(..., crashReporter: reporter)`.
5. `runApp` con overrides (`crashReporterProvider`, `sharedPreferencesProvider`).
6. Registra `CrashBreadcrumbRouteObserver` en router.

### Flujo 2: Crash no capturado
1. Ocurre excepción en framework.
2. Sentry captura (release) / se imprime (debug).
3. `beforeSend` sanea el evento (user solo id, request sin headers/body/query, contexts/extra scrubbed).
4. Evento enviado.

### Flujo 3: Excepción inesperada en repositorio crítico
1. Método captura `DioException` 5xx o excepción genérica.
2. Llama `crashReporter.captureException(e, stackTrace: st, context: {'repository': '...', 'method': '...'})`.
3. Scrubber sanea el contexto.
4. (release) evento enviado; (debug) NoOp.

### Flujo 4: Contexto de usuario
1. `UserRepository.getUser()` éxito → `crashReporter.setUser(id: user.id)`.
2. `signOut()`/`clearUser()`/`onRevoke` → `crashReporter.clearUser()`.

### Flujo 5: Breadcrumb HTTP
1. Dio interceptor `onResponse`/`onError`.
2. Si reporter isEnabled → `addBreadcrumb('http', 'METHOD /path', data: {'status_code': code})`.
3. Scrubber sanea data.

### Flujo 6: Toggle de consentimiento
1. Usuario cambia switch en settings.
2. `CrashReportingConsentNotifier.setEnabled(v)` escribe prefs y llama `reporter.setEnabled(v)`.
3. Si `v == false`, capturas futuras son no-op; preferencia persiste para el próximo arranque.

### Flujo 7: Validación
1. `fvm flutter analyze --fatal-infos` → 0.
2. `fvm flutter test` → verde.
3. Smoke manual (CA) en build release.

## 7. Flujos alternativos / casos de error

- Si `SentryFlutter.init` lanza → capturar, hacer `debugPrint`, usar `NoOpCrashReporter` (la app sigue funcionando).
- Si DSN vacío en release → NoOp, sin crash.
- Si el scrubber recibe un tipo no soportado → devolver `'[unsupported]'` (no lanzar).
- Si `setUser` se llama sin usuario logueado → no-op.
- Si toggle off en runtime → capturas se vuelven no-op; eventos ya encolados por Sentry pueden enviarse (limitación aceptada; documentar).
- Si un repositorio captura un `DioException` 4xx → no reportar (error de negocio/validación).

## 8. Modelo de datos / contratos

### Archivos nuevos

- `lib/app/services/crash_reporting/crash_reporting.dart`
- `lib/app/services/crash_reporting/_crash_reporter.dart`
- `lib/app/services/crash_reporting/_crash_data_scrubber.dart`
- `lib/app/services/crash_reporting/_sentry_crash_reporter.dart`
- `lib/app/services/crash_reporting/_crash_reporting_provider.dart`
- `lib/app/services/crash_reporting/_crash_breadcrumb_interceptor.dart` (o dentro de api client)
- `lib/app/services/crash_reporting/_crash_breadcrumb_route_observer.dart`
- `test/services/crash_data_scrubber_test.dart`
- `test/services/crash_reporter_noop_test.dart`
- `test/services/crash_reporting_gating_test.dart`

### Archivos modificados

- `pubspec.yaml` — añadir `sentry_flutter`.
- `lib/app/services/services.dart` — exportar `crash_reporting/crash_reporting.dart`.
- `lib/app/core/static/shared_prefs/_shared_prefs_keys.dart` — añadir `crashReportingEnabled`.
- `lib/main.dart` — bootstrap del reporter, overrides.
- `lib/app/services/api_client/_api_http_client.dart` — parámetro `crashReporter`, interceptor.
- `lib/app/data/repositories/user_repository/user_repository.dart` — setUser/clearUser + captura.
- Repositorios críticos (property, payments, maintenance, application) — captura en catch.
- `lib/app/pages/landlord/landlord_settings/landlord_settings_view.dart` y `tenant/.../tenant_settings_view.dart` — toggle.
- `lib/app/routes/app_routes.dart` (o `AcnooApp`) — registrar route observer.

### Clases/funciones

- `CrashReporter`, `NoOpCrashReporter`, `SentryCrashReporter`, `CrashDataScrubber`, `CrashReportingConsentNotifier`, `CrashBreadcrumbInterceptor`, `CrashBreadcrumbRouteObserver`, `isCrashReportingEnabled(kReleaseMode, dsn, consent)`.

### Contratos preservados

- Interfaces `I*Repository` sin cambios.
- Firmas de notifiers sin cambios.
- `HTTPDioClient.initClient` se extiende con parámetro opcional (retrocompatible).

## 9. Criterios de aceptación

- [x] CA-1: Existe `CrashReporter` con `NoOpCrashReporter` y `SentryCrashReporter`.
- [x] CA-2: `pubspec.yaml` incluye `sentry_flutter: ^10.7.0` y `fvm flutter pub get` pasa.
- [x] CA-3: En debug, el reporter es `NoOp` (sin red, sin DSN requerido).
- [x] CA-4: En release con DSN y consentimiento, `SentryFlutter.init` se invoca con `sendDefaultPii = false`.
- [x] CA-5: `CrashDataScrubber` redacta todas las claves sensibles (tests CA-17).
- [x] CA-6: `scrubEvent` mantiene solo `user.id` y elimina query string de `request.url`.
- [x] CA-7: `UserRepository` setea/limpia el contexto de usuario opaco.
- [x] CA-8: Toggle en ambas vistas de settings persiste y llama `setEnabled`.
- [x] CA-9: Interceptor de Dio registra breadcrumbs HTTP sanitizados (sin bodies/headers/query).
- [x] CA-10: `CrashBreadcrumbRouteObserver` registra breadcrumbs de navegación.
- [x] CA-11: Captura explícita en repositorios críticos solo para excepciones inesperadas/5xx.
- [x] CA-12: `fvm flutter analyze --fatal-infos` → 0 issues.
- [x] CA-13: `fvm flutter test` en verde (existentes + nuevos).
- [x] CA-14: No se añadieron dependencias además de `sentry_flutter`.
- [x] CA-15: No se modificaron firmas públicas de repositorios (solo extensión opcional en `HTTPDioClient.initClient`).
- [ ] CA-16: Smoke manual (opcional, pre-release): build release con DSN + crash controlado → evento en Sentry sin PII; toggle off → sin envío.

## 10. Fuera de alcance

- Firebase Crashlytics u otros proveedores.
- APM/tracing/performance (`tracesSampleRate = 0`).
- Reporte de todos los `Either.failure` de negocio.
- Golden tests y widget tests de settings (diferidos a P5-5 si es necesario).
- Cambios en backend Laravel.
- Ofuscación adicional (ya activa desde P1-5).

## 11. Riesgos y dependencias

- **Riesgo:** `sentry_flutter` 10.7.0 requiere Flutter estable reciente; compatible con 3.50.1 (verificar en `pub get`). Mitigación: pin a `^10.7.0` y ajustar si falla.
- **Riesgo:** `beforeSend` muta el evento in place (API v9+); asegurar que se retorne el evento.
- **Riesgo:** Toggle off en runtime no detiene envíos ya encolados por Sentry (limitación del SDK); documentar.
- **Riesgo:** `UserRepository` es `AsyncNotifier`; leer `crashReporterProvider` dentro de métodos asíncronos es seguro porque el provider está overridden en root.
- **Riesgo:** i18n: las strings del toggle se añaden como literales en este spec; mover a slang en P5-5. No rompe analyze.
- **Dependencia:** P5-1 (dependencias estables) implementado.
- **Dependencia:** P4-6 (harness) implementado.
- **Dependencia de seguimiento:** P5-5 documentará la política de privacidad y el toggle; P5-6 puede añadir un check de que no se commitee DSN.

## 12. Plan de implementación (alto nivel)

- Fase 1: Añadir dependencia + `pub get` (RF-1).
- Fase 2: Crear módulo `crash_reporting` (interfaz, NoOp, scrubber) (RF-2, RF-3, RF-6).
- Fase 3: Implementar `SentryCrashReporter` (RF-4, RF-15, RF-16).
- Fase 4: Provider + consentimiento + prefs key (RF-7, RF-8).
- Fase 5: Bootstrap en `main.dart` (RF-8, RF-15).
- Fase 6: `HTTPDioClient` interceptor (RF-10).
- Fase 7: `UserRepository` setUser/clearUser + captura (RF-12).
- Fase 8: Captura en repositorios críticos (RF-13).
- Fase 9: Breadcrumbs de navegación (RF-14).
- Fase 10: Toggle en settings (RF-9).
- Fase 11: Tests (RF-17…RF-20).
- Fase 12: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en grill-me: proveedor Sentry; scope crashes + no-fatales explícitos; solo release; scrubbing deny-list propio; contexto de usuario opaco; breadcrumbs HTTP + navegación; consentimiento opt-out con toggle; DSN por dart-define; interfaz + NoOp; tests puros; smoke manual.)
- (Pendiente de implementación: verificar compatibilidad de `sentry_flutter 10.7.0` con Flutter 3.50.1 en `pub get`; si falla, ajustar versión.)
- (Pendiente de implementación: confirmar que `UserRepository` puede leer `crashReporterProvider` sin ciclo; si el provider no está disponible (tests), usar `NoOp` por defecto.)
- (Diferimiento: strings i18n del toggle se añaden como literales; mover a slang en P5-5.)
- (Diferimiento: widget tests del toggle se añaden en P5-5/P5-2 si se requiere; este spec cubre el servicio y el scrubber.)
