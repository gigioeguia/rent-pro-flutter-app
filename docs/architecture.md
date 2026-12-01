# Arquitectura y convenciones — Rent Pro (Flutter)

> **Estado:** Vigente
> **Fecha:** 2026-12-01
> **Flutter:** 3.50.1 · **Dart:** 3.14.0 (ver `.fvmrc` y `pubspec.yaml`)
> **Audiencia:** desarrolladores nuevos y agentes de codificación
> **Complementa:** [`AGENTS.md`](../AGENTS.md) (convenciones para agentes), [`CONTRIBUTING.md`](../CONTRIBUTING.md) (comandos y toolchain)

## Tabla de contenidos

1. [Visión general](#1-visión-general)
2. [Stack tecnológico](#2-stack-tecnológico)
3. [Estructura de directorios](#3-estructura-de-directorios)
4. [Capas y responsabilidades](#4-capas-y-responsabilidades)
5. [Contratos de repositorio](#5-contratos-de-repositorio)
6. [Estado con Riverpod](#6-estado-con-riverpod)
7. [Navegación con auto_route](#7-navegación-con-auto_route)
8. [Manejo de errores](#8-manejo-de-errores)
9. [Paginación](#9-paginación)
10. [Seguridad](#10-seguridad)
11. [Tests y cobertura](#11-tests-y-cobertura)
12. [Convenciones de código](#12-convenciones-de-código)
13. [Git y Pull Requests](#13-git-y-pull-requests)
14. [Decisiones clave](#14-decisiones-clave)
15. [Glosario](#15-glosario)
16. [Cómo mantener esta guía](#16-cómo-mantener-esta-guía)
17. [Referencias](#17-referencias)

---

## 1. Visión general

Rent Pro es una aplicación Flutter para **landlords** (propietarios) y **tenants** (inquilinos): gestión de propiedades, rentas, pagos, mantenimiento, aplicaciones y perfiles. El backend es Laravel (URL en producción documentada en `.analisis/pila_tecnologica.md`).

La app sigue una arquitectura por capas con repositorios detrás de interfaces inyectables (P4-1/P4-2), estado con Riverpod 3 (P5-1c) y navegación declarativa con auto_route 11 (P5-1d).

## 2. Stack tecnológico

| Componente | Versión | Fuente |
|---|---|---|
| Flutter | 3.50.1 | `.fvmrc` |
| Dart | ^3.14.0 | `pubspec.yaml` (`environment.sdk`) |
| Riverpod | ^3.5.0 | `pubspec.yaml` |
| auto_route | ^11.2.0 | `pubspec.yaml` |
| Dio | ^5.11.1 | `pubspec.yaml` |
| infinite_scroll_pagination | ^6.0.0 | `pubspec.yaml` |
| flutter_secure_storage | ^10.3.4 | `pubspec.yaml` |
| sentry_flutter | ^10.7.0 | `pubspec.yaml` |
| slang / slang_flutter | ^4.19.2 / ^4.19.0 | `pubspec.yaml` |
| mocktail (dev) | ^1.0.5 | `pubspec.yaml` |
| Material UI | ^1.11.1 | `pubspec.yaml` (P5-1b) |

## 3. Estructura de directorios

```
lib/
├── app/
│   ├── core/               # helpers, calculators, static config, theme, styles, types
│   ├── data/
│   │   ├── models/         # modelos de dominio por módulo
│   │   └── repositories/   # contratos (contracts/) + implementaciones por módulo
│   ├── middlewares/        # auth middleware, overlay context
│   ├── pages/              # UI por feature: auth, common, landlord, tenant
│   ├── routes/             # auto_route (app_routes.dart, .gr.dart generado)
│   ├── services/           # api_client, crash_reporting, secure_storage, currency, etc.
│   └── widgets/            # widgets reutilizables
├── dev_tool/               # scripts de personalización (CodeCanyon)
├── i18n/                   # traducciones slang (.i18n.json)
└── main.dart               # entry point

test/
├── core/                   # tests de lógica pura
├── helpers/                # harness (makeContainer, pumpApp, mocks)
├── models/                 # parsing de modelos
├── providers/              # tests de notifiers
├── repositories/           # tests de repositorios
├── services/               # tests de servicios
└── widgets/                # widget tests
```

## 4. Capas y responsabilidades

```mermaid
flowchart TD
    UI[UI / Pages] --> P[Providers / Notifiers]
    P --> R[Repositorios - interfaces]
    R --> RI[Implementaciones]
    RI --> S[Servicios - HTTPDioClient, secure storage]
    RI --> M[Modelos]
    P --> CR[CrashReporter]
    UI --> W[Widgets compartidos]
    C[Core - helpers, types, theme] -.-> UI
    C -.-> P
    C -.-> RI
```

**Regla de dependencia:** la UI nunca llama a repositorios directamente; siempre a través de un provider/notifier. Los repositorios dependen de servicios (HTTP, storage), no de UI ni de `BuildContext`.

- **UI/Pages:** renderizado, bindings de formularios, navegación. Sin lógica de negocio.
- **Providers/Notifiers:** estado, orquestación, llamadas a repositorios, side effects (crash reporting, currency).
- **Repositorios:** acceso a datos (API), mapeo request/response, validación de status codes.
- **Servicios:** cliente HTTP (`HTTPDioClient`), secure storage, currency, crash reporting.
- **Core:** helpers puros (`_http_error_message.dart`, `_pagination_mixin.dart`, formatters, types, theme).

## 5. Contratos de repositorio

Los repositorios críticos implementan interfaces definidas en `lib/app/data/repositories/contracts/_repository_contracts.dart` (P4-1/P4-2): `IPaymentsRepository`, `IPropertyRepository`, `IMyRentRepository`, `IMaintenanceRepository`, `IApplicationRepository`, `ICommonRepository`, `IDashboardRepository`, `IWithdrawRepository`, `ITenantRepository`, `ILaborRepository`.

Esto permite sustituir implementaciones por mocks en tests (mocktail).

**Snippet canónico — interface + provider:**

```dart
// contracts/_repository_contracts.dart
abstract class IFooRepository {
  Future<FooModel> getFoo(int id);
  Future<Either<String, FooModel>> manageFoo(FooModel data);
}

// implementación
class FooRepository implements IFooRepository {
  FooRepository(this._http);
  final HTTPDioClient _http;

  @override
  Future<FooModel> getFoo(int id) async { /* ... */ }
}

// provider
final fooRepositoryProvider = Provider<IFooRepository>((ref) {
  return FooRepository(ref.watch(httpDioClientProvider));
});
```

## 6. Estado con Riverpod

- Preferir `AsyncNotifier`/`Notifier` para estado mutable con lógica; `FutureProvider` para lecturas simples; `ChangeNotifier` solo en código legado pendiente de migración.
- Inyección vía `ref.watch`/`ref.read`; evitar singletons globales (P4-3): `HTTPDioClient`, `CurrencyService` y `GlobalOverlayService` se consumen a través de providers.
- En tests usar `makeContainer`/`pumpApp` del harness (`test/helpers/`) con overrides.

**Snippet canónico — AsyncNotifier mínimo:**

```dart
class FooNotifier extends AsyncNotifier<FooModel?> {
  @override
  FutureOr<FooModel?> build() async {
    return ref.read(fooRepositoryProvider).getFoo(1);
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(fooRepositoryProvider).getFoo(1),
    );
  }
}

final fooProvider = AsyncNotifierProvider<FooNotifier, FooModel?>(FooNotifier.new);
```

## 7. Navegación con auto_route

- Rutas declarativas en `lib/app/routes/app_routes.dart` (generado `app_routes.gr.dart`).
- Guards/middleware de auth en `lib/app/middlewares/`.
- Usar `replace` en lugar de `push` cuando no se quiere `SignInRoute` en el back stack (P0).
- Inyectar `CrashReporter` para breadcrumbs de navegación si aplica.

## 8. Manejo de errores

```mermaid
sequenceDiagram
    participant UI as UI/Page
    participant P as Provider/Notifier
    participant R as Repositorio
    participant H as HTTPDioClient
    participant B as Backend
    UI->>P: acción del usuario
    P->>R: llamada al método
    R->>H: request (getAuthHeader)
    H->>B: HTTP request
    B-->>H: response / error
    H-->>R: DioException o Response
    R-->>P: Either.failure o modelo
    P-->>UI: estado actualizado
```

- Parsing null-safe de `e.response?.data` (P1-7): nunca acceder a `data['message']` sin null-check.
- No enviar `Bearer null` en headers (P1-4): `getAuthHeader` debe devolver `null` o omitir el header si no hay token.
- Diferenciar errores de negocio (`Either.failure`) de excepciones inesperadas (capturar con `CrashReporter.captureException`).
- Usar `httpErrorMessage(e, fallback: ...)` del core para mensajes amigables.

**Snippet canónico — parsing null-safe:**

```dart
String httpErrorMessage(Object error, {String fallback = 'Something went wrong'}) {
  if (error is DioException) {
    final data = error.response?.data;
    if (data is Map<String, dynamic>) {
      final msg = data['message'];
      if (msg is String && msg.isNotEmpty) return msg;
    }
    return error.message ?? fallback;
  }
  return fallback;
}
```

## 9. Paginación

Uso obligatorio del mixin unificado `PaginatedControllerMixin` (`lib/app/core/helpers/_pagination_mixin.dart`, P4-4). No implementar paginación manual con `PagingController` suelto.

- Llamar `pageDispose()` en `dispose()` del provider/controller.
- `initPaging()` se conserva por compatibilidad (v6 auto-dispara).

**Snippet canónico:**

```dart
class FooListProvider with PaginatedControllerMixin<FooModel> {
  @override
  Future<PaginatedListModel<FooModel>> fetchData(int page) {
    return ref.read(fooRepositoryProvider).getFooList(page: page);
  }

  @override
  void dispose() {
    pageDispose();
    super.dispose();
  }
}
```

## 10. Seguridad

- Tokens/credenciales en `flutter_secure_storage` (P1-3), nunca en `SharedPreferences`.
- Sin secretos hardcoded (Envato token, purchase code) (P1-1); se pasan por `--dart-define`.
- `getAuthHeader`, `signOut` y `onRevoke` completos (P1-4).
- minify/shrink en release (P1-5); permisos mínimos (P1-6).
- Crash reporting sin PII (P5-4): scrubber deny-list, solo `User.id` opaco, DSN por `--dart-define`.

**Snippet canónico — uso de CrashReporter:**

```dart
try {
  await ref.read(fooRepositoryProvider).doSomething();
} catch (e, st) {
  ref.read(crashReporterProvider).captureException(
    e,
    stackTrace: st,
    context: <String, Object?>{'feature': 'foo', 'action': 'doSomething'},
  );
  rethrow;
}
```
- HTTPS en producción; base URL por entorno.

## 11. Tests y cobertura

- Estructura: `test/core`, `test/providers`, `test/widgets`, `test/models`, `test/repositories`, `test/services`, `test/helpers`.
- Harness: `makeContainer`, `pumpApp`, mocks (P4-6/P5-2) en `test/helpers/`.
- Mocks con mocktail; sin HTTP real ni backend.
- Grupos nombrados `P5-x <flujo>` para trazabilidad.
- Umbrales: global ≥ 15% (actual), ratchet a ≥ 20% → 30% → 60% en core/auth/pagos (P5-3).
- Comandos: `make coverage`, `make coverage-check`, `fvm flutter test --coverage`.
- Reporte por módulo: `tool/coverage_modules.json` + `coverage/modules.json`.

## 12. Convenciones de código

- Código en inglés (nombres de variables, funciones, clases). Comentarios en español, solo cuando aporten valor.
- Clean code: funciones pequeñas, DRY, SOLID. Sin magia ni comentarios superfluos.
- No romper contratos con backend.
- Cambios incrementales en PRs pequeños; cada corrección incluye tests o evidencia manual.
- Archivos privados con prefijo `_` (ej. `_foo_repository.dart`).
- `fvm flutter analyze --fatal-infos` debe reportar 0 issues; excepciones documentadas en `docs/analysis-exceptions.md`.
- Anti-patrones a evitar: singletons globales con estado mutable, paginación manual, error parsing frágil (`data['message']` sin null-check), `Bearer null`, credenciales en `SharedPreferences`, listeners sin cancelar en `dispose`.

## 13. Git y Pull Requests

- No hacer push directo a `main`. Todo entra por PR desde rama feature (`spec-XX-...` o `feat/...`).
- `main` protegida: requiere PR, status check `quality-gate` en verde, sin force-push ni bypass.
- Una rama por spec/tarea; no acumular cambios no relacionados.
- Branch naming: `spec-NN-slug` (specs) o `feat/...`, `fix/...`.
- Quality gates: ver `docs/quality-gates.md`.

## 14. Decisiones clave

| Decisión | Razón |
|---|---|
| Sentry (no Firebase Crashlytics) | Control de scrubbing PII, DSN por `--dart-define`, sin lock-in (P5-4) |
| Riverpod 3 | API moderna, `Notifier`/`AsyncNotifier`, mejor testabilidad (P5-1c) |
| auto_route 11 | Compatibilidad con material_ui y SDK 3.50 (P5-1d) |
| Paginación unificada (mixin) | Elimina 14 implementaciones manuales y leaks (P4-4) |
| Interfaces de repositorio | Testabilidad y sustitución por mocks (P4-1/P4-2) |
| Secure storage para tokens | Evita robo de sesión en texto plano (P1-3) |
| No ADRs separados | Decisiones inline en esta guía (P5-5) |
| No dartdoc/Storybook | Fuera de alcance; costo/beneficio bajo (P5-5) |

## 15. Glosario

- **Landlord:** propietario que gestiona propiedades, rentas, pagos y mantenimiento.
- **Tenant:** inquilino que busca propiedades, firma acuerdos y paga renta.
- **Unit:** unidad dentro de una propiedad (flat/apartment) con su propia renta.
- **Rent invitation:** invitación de renta enviada por el landlord a un tenant.
- **Refund request:** solicitud de devolución de depósito.
- **Security deposit:** depósito de garantía asociado a una renta.
- **Maintenance:** solicitud de mantenimiento de una propiedad/unidad.
- **Application:** aplicación de un tenant a una propiedad (con acuerdo firmado).

## 16. Cómo mantener esta guía

- Actualizar esta guía en el mismo PR que cambie la estructura de directorios, un patrón canónico, una dependencia major o una convención.
- Verificar rutas y versiones contra `pubspec.yaml`, `.fvmrc` y el árbol real antes de mergear.
- No duplicar contenido sustancial de `AGENTS.md`; mantener referencias cruzadas.
- Si un patrón canónico cambia (ej. nueva versión de Riverpod), actualizar la sección correspondiente y la tabla de decisiones.

## 17. Referencias

- [`AGENTS.md`](../AGENTS.md) — contexto y convenciones para agentes.
- [`CONTRIBUTING.md`](../CONTRIBUTING.md) — comandos, setup, coverage.
- [`README.md`](../README.md) — quickstart y estado del proyecto.
- [`.analisis/plan_accion.md`](../.analisis/plan_accion.md) — plan por fases.
- [`.analisis/deuda_tecnologica.md`](../.analisis/deuda_tecnologica.md) — deuda técnica.
- [`.analisis/seguridad_vulnerabilidades.md`](../.analisis/seguridad_vulnerabilidades.md) — seguridad.
- [`docs/coverage.md`](coverage.md) — cobertura.
- [`docs/quality-gates.md`](quality-gates.md) — quality gates.
- [`docs/analysis-exceptions.md`](analysis-exceptions.md) — excepciones de analyzer.
- [`docs/dependency-overrides.md`](dependency-overrides.md) — overrides de dependencias.
- [`specs/`](../specs/) — specs por fase.
