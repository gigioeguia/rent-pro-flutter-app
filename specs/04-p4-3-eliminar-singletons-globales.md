# SPEC 04 (P4-3) — Eliminar singletons globales (DI consistente)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1, P4-2)
> **Date:** 2026-11-29
> **Objective:** Eliminar los 3 singletons globales mutables (`HTTPDioClient._instance`, `CurrencyService._container`, `GlobalOverlayService._instance` + `GlobalContextHolder`) y unificar la inyección de dependencias (DI) de los repositorios, sin cambiar contratos con backend ni firmas públicas observables.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `HTTPDioClient._instance` (mutable) | singleton estático | Obligatoria | Medio | Alto (testabilidad, aislamiento) | 0.5 día | Eliminar caché estático; `initClient` construye instancia nueva |
| `CurrencyService._container` (ProviderContainer estático) | singleton estático | Obligatoria | Bajo | Medio (anti-patrón Riverpod) | 0.5 día | Reemplazar por campo estático mutable |
| `GlobalOverlayService._instance` + `GlobalContextHolder` (BuildContext estático) | singleton estático | Obligatoria | Medio | Alto (acoplamiento a contexto global) | 1-2 días | Provider keepAlive + `setContext(BuildContext)` |
| `BaseRepository` (solo PropertyRepository) | toma `Ref` | Recomendada | Bajo | Medio (unificación de DI) | 0.5 día | Aceptar `HTTPDioClient` (sin `Ref`) |
| `AppThemeNotifier._instance` | singleton estático | Opcional | Bajo | Bajo | — | **Fuera de alcance** (P4-9/P5) |
| `gEventListener` (top-level) | instancia global | Opcional | Bajo | Bajo | — | **Fuera de alcance** (P4-9/P5) |
| `UserRepository` (AsyncNotifier, estado+datos) | mezclado | Recomendada | Medio | Alto | 3-5 días | **Fuera de alcance** de P4-3; follow-up P4-3b/P5 |

## 1. Contexto y problema

- **Problema:** `HTTPDioClient` mantiene un campo estático mutable `_instance` que cachea la primera instancia; llamadas posteriores a `initClient` reutilizan prefs/storage del primer arranque, dificultando el aislamiento en tests y ocultando dependencias. `CurrencyService` crea un `ProviderContainer` estático propio (anti-patrón Riverpod) aunque su `currencySymbolProvider` no se consume externamente. `GlobalOverlayService` es singleton con un `BuildContext` estático (`GlobalContextHolder`), acoplando servicios a un contexto global mutable y dificultando pruebas. Además, `BaseRepository` es el único repositorio que extiende una clase base y la recibe por `Ref`, mientras el resto recibe `HTTPDioClient` directo → DI inconsistente.
- **Motivación:** Cumplir P4-3 del plan de acción: "Eliminar singletons globales — DI consistente".
- **Alcance (IN):**
  1. Eliminar `_instance` de `HTTPDioClient` (caché estático).
  2. Reemplazar `CurrencyService._container` (ProviderContainer) por campo estático mutable.
  3. Eliminar `GlobalOverlayService._instance` y `GlobalContextHolder`; convertir a provider keepAlive con `setContext(BuildContext)`.
  4. Unificar `BaseRepository` para aceptar `HTTPDioClient` (sin `Ref`); `PropertyRepository` uniforme.
  5. Actualizar call sites (`main.dart`, middleware, permission handler, provider de property).
  6. Test de independencia de instancias de `HTTPDioClient`.
- **Alcance (OUT):** `AppThemeNotifier._instance`, `gEventListener`, separación estado/datos de `UserRepository`, cambio de `putAuthHeader` a headers por request, mocking con mocktail (P4-6).

## 2. Objetivos

- Objetivo 1: no existe ningún campo estático mutable `_instance`/`_container`/`_context` en los 3 componentes.
- Objetivo 2: `HTTPDioClient.initClient` construye una instancia nueva en cada llamada (sin caché), manteniendo firma `Future<HTTPDioClient>`.
- Objetivo 3: `CurrencyService` no crea `ProviderContainer`; mantiene API `symbol`/`updateSymbol`.
- Objetivo 4: `GlobalOverlayService` se provee vía `Provider<GlobalOverlayService>` (keepAlive por defecto) con método `setContext(BuildContext)`; `GlobalContextHolder` eliminado.
- Objetivo 5: `BaseRepository` acepta `HTTPDioClient` (sin `Ref`); `PropertyRepository` uniforme con el resto; provider actualizado.
- Objetivo 6: middleware y permission handler usan el provider; sin referencias a `GlobalContextHolder`.
- Objetivo 7: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde (existentes + nuevo test).

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Llama `HTTPDioClient.initClient(...)` dos veces | Dos instancias independientes; sin contaminación de token/prefs |
| Test | Inyecta `HTTPDioClient` mock en `PropertyRepository` | Constructor uniforme `PropertyRepository(client)` |
| Middleware | Navega y establece contexto | `ref.read(globalOverlayService).setContext(ctx)` registra contexto; servicio gestionado por Riverpod |
| Permission handler | Solicita permiso | Lee contexto desde `ref.read(globalOverlayService).context` |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |

## 4. Requisitos funcionales

### 4.1 HTTPDioClient

- RF-1: Eliminar el campo `static HTTPDioClient? _instance` de `HTTPDioClient`.
- RF-2: `initClient` construye siempre una nueva instancia:
  ```dart
  final _i = HTTPDioClient._(
    prefs: prefs,
    secureStorage: secureStorage,
    enableLogging: kDebugMode,
  );
  ```
  y continúa asignando `restClient`, token, logger como hoy.
- RF-3: Firma `static Future<HTTPDioClient> initClient({required SharedPreferences prefs, required SecureStorageService secureStorage})` se mantiene.
- RF-4: `httpDioClientProvider` (throw AssertionError si no override) se mantiene.

### 4.2 CurrencyService

- RF-5: Reemplazar:
  ```dart
  static final _container = ProviderContainer();
  static String get symbol => _container.read(currencySymbolProvider);
  static void updateSymbol(String newSymbol) {
    _container.read(currencySymbolProvider.notifier).state = newSymbol;
  }
  ```
  por:
  ```dart
  static String _symbol = '\$';
  static String get symbol => _symbol;
  static void updateSymbol(String newSymbol) => _symbol = newSymbol;
  ```
- RF-6: Eliminar `static final currencySymbolProvider = StateProvider<String>(...)` (sin consumidores externos).
- RF-7: La importación de `flutter_riverpod` puede eliminarse si ya no se usa en el archivo.

### 4.3 GlobalOverlayService

- RF-8: Eliminar `static GlobalOverlayService? _instance` y el factory `GlobalOverlayService.init`.
- RF-9: Constructor normal `GlobalOverlayService(this.ref)` (sin `BuildContext`); registra `AuthListener` en el constructor.
- RF-10: Campo mutable `BuildContext? _context`; getter `BuildContext get context` que lanza `StateError` si null; método `void setContext(BuildContext context)`.
- RF-11: El registro del verificador de conectividad se ejecuta la primera vez que se llama `setContext` (guard con flag `_connectivityRegistered`), para garantizar que el contexto esté disponible antes del primer `showDialog`.
- RF-12: `dispose()` cancela la suscripción de conectividad (si existe).
- RF-13: Eliminar `abstract class GlobalContextHolder` por completo.
- RF-14: Proveedor keepAlive (por defecto, usando `Provider` sin `.autoDispose`):
  ```dart
  final globalOverlayService = Provider<GlobalOverlayService>((ref) {
    final service = GlobalOverlayService(ref);
    ref.onDispose(service.dispose);
    return service;
  });
  ```
- RF-15: En `onRevoke` y `_showNoInternetDialog`, usar el getter `context` (instancia) en lugar del campo capturado.

### 4.4 BaseRepository y PropertyRepository

- RF-16: `BaseRepository` acepta `HTTPDioClient`:
  ```dart
  abstract class BaseRepository {
    final HTTPDioClient repoClient;
    final GlobalEventListener eventBus;
    late final dioClient = repoClient.restClient;
    BaseRepository(this.repoClient, {bool putAuthHeader = false})
      : eventBus = gEventListener {
      if (putAuthHeader) {
        dioClient.options.headers.addAll(repoClient.getAuthHeader);
      }
    }
  }
  ```
  (eliminar `final Ref ref`).
- RF-17: `PropertyRepository`:
  ```dart
  class PropertyRepository extends BaseRepository
      with FacilityRepoMixin, AmenityRepoMixin
      implements IPropertyRepository {
    PropertyRepository(super.repoClient) : super(putAuthHeader: true);
    ...
  }
  ```
- RF-18: Provider actualizado:
  ```dart
  final propertyRepoProvider = Provider.autoDispose<PropertyRepository>(
    (ref) => PropertyRepository(ref.watch(httpDioClientProvider)),
  );
  ```
- RF-19: `putAuthHeader` mantiene su semántica (muta headers del cliente inyectado); documentada como deuda residual (headers por request → P5).

### 4.5 Call sites

- RF-20: `main.dart` sin cambios (ya usa `initClient` async y override de provider).
- RF-21: `_overlay_context_middleware.dart`:
  ```dart
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final ctx = router.navigatorKey.currentContext;
    if (ctx == null) return;
    ref.read(globalOverlayService).setContext(ctx);
  });
  ```
  en `onNavigation` y `handleContextUsages` (eliminar `GlobalContextHolder.setContext`).
- RF-22: `_permisson_handler.dart`: `context: ref.read(globalOverlayService).context` (eliminar import/uso de `GlobalContextHolder`).

### 4.6 Tests

- RF-23: Nuevo `test/http_dio_client_p4_3_test.dart`:
  - T1: dos `initClient` con prefs/storage separados producen instancias distintas (`expect(client1, isNot(same(client2)))`).
  - T2: token establecido en `client1` no aparece en `client2` (aislamiento).
- RF-24: Tests existentes (`repository_contracts_p4_1_test`, `repository_contracts_p4_2_test`, etc.) se mantienen en verde; T2 de P4-1 (`PropertyRepository` vía `ProviderContainer`) sigue funcionando con el provider actualizado.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; no cambia firmas públicas de repositorios ni endpoints; `initClient` mantiene firma.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.
- RNF-4 (testabilidad): instancias independientes; DI uniforme por `HTTPDioClient`.
- RNF-5 (alcance): no se añaden dependencias nuevas.

## 6. Flujos principales

### Flujo 1: Eliminación de caché en HTTPDioClient
1. Se elimina `_instance`.
2. `initClient` construye instancia nueva.
3. `fvm flutter analyze` + tests verifican aislamiento.

### Flujo 2: Contexto global vía provider
1. Middleware navega → `addPostFrameCallback` → `ref.read(globalOverlayService).setContext(ctx)`.
2. Primera llamada a `setContext` registra verificador de conectividad (con contexto disponible).
3. `AuthListener` (registrado en constructor) usa `ref.read(globalOverlayService).context` al manejar 401.
4. Permission handler lee contexto del mismo provider.

### Flujo 3: Unificación de BaseRepository
1. `BaseRepository` acepta `HTTPDioClient`.
2. `PropertyRepository` constructor pasa el cliente.
3. Provider inyecta `ref.watch(httpDioClientProvider)`.
4. Test T2 de P4-1 sigue pasando.

## 7. Flujos alternativos / casos de error

- Si `setContext` no se ha llamado antes de un 401 → getter `context` lanza `StateError`; aceptable (mismo riesgo que antes con `GlobalContextHolder` no inicializado). Mitigación: el middleware se ejecuta en la primera navegación, antes de interacciones de usuario.
- Si la verificación de conectividad falla en construcción → se registra en `setContext` (contexto disponible), no en constructor.
- Si `initClient` se llama sin override del provider en un test → `httpDioClientProvider` lanza AssertionError (comportamiento existente, sin cambio).
- `PropertyRepository` con `putAuthHeader: true` muta los headers del cliente inyectado; si el mismo cliente se comparte, la mutación es visible globalmente dentro del `ProviderScope` (comportamiento existente, documentado).

## 8. Modelo de datos / contratos

### Archivos modificados
- `lib/app/services/api_client/_api_http_client.dart` — eliminar `_instance` y caché.
- `lib/app/services/currency_service/_currency_service.dart` — campo estático, eliminar provider/container.
- `lib/app/services/global_overlay/_global_overlay.dart` — eliminar singleton/`GlobalContextHolder`; provider keepAlive + `setContext`.
- `lib/app/data/repositories/repositories.dart` — `BaseRepository` acepta `HTTPDioClient`.
- `lib/app/data/repositories/property/property_repository.dart` — constructor + provider.
- `lib/app/middlewares/_overlay_context_middleware.dart` — usar provider.
- `lib/app/services/permisson_handler/_permisson_handler.dart` — leer contexto del provider.

### Archivos nuevos
- `test/http_dio_client_p4_3_test.dart`.

### Clases/interfaces
- `HTTPDioClient`: sin campo estático.
- `CurrencyService`: sin `ProviderContainer`/`StateProvider`.
- `GlobalOverlayService`: sin singleton; con `setContext`/getter `context`.
- `BaseRepository`: sin `Ref`.
- (Eliminado) `GlobalContextHolder`.

## 9. Criterios de aceptación

- [x] CA-1: No existe `static ... _instance`/`_container`/`_context` en los 3 componentes (grep).
- [x] CA-2: `HTTPDioClient.initClient` no cachea; test T1/T2 de independencia pasan.
- [x] CA-3: `CurrencyService` no importa `flutter_riverpod` ni crea `ProviderContainer`; API `symbol`/`updateSymbol` intacta.
- [x] CA-4: `GlobalContextHolder` eliminado; no hay referencias en `lib/` ni `test/`.
- [x] CA-5: `globalOverlayService` es `Provider<GlobalOverlayService>` (keepAlive) con `setContext`.
- [x] CA-6: `BaseRepository` no tiene campo `ref`; `PropertyRepository` constructor uniforme.
- [x] CA-7: `propertyRepoProvider` actualizado y T2 de P4-1 pasa.
- [x] CA-8: Middleware y permission handler usan el provider; sin `GlobalContextHolder`.
- [x] CA-9: `fvm flutter analyze --fatal-infos` 0 issues.
- [x] CA-10: `fvm flutter test` en verde (existentes + `http_dio_client_p4_3_test`).
- [x] CA-11: `AppThemeNotifier._instance` y `gEventListener` documentados como fuera de alcance (§0 y §1).
- [x] CA-12: `UserRepository` sin cambios de separación estado/datos (documentado follow-up).

## 10. Fuera de alcance

- `AppThemeNotifier._instance` (P4-9/P5).
- `gEventListener` top-level (P4-9/P5).
- Separación estado/datos de `UserRepository` (P4-3b/P5).
- Cambio de `putAuthHeader` a headers por request (P5).
- Mocking con mocktail (P4-6).
- Tests de comportamiento de repos (P4-8).
- Reducción de god files (P4-9).

## 11. Riesgos y dependencias

- **Riesgo:** middleware ejecuta `ref.read(globalOverlayService)` en `addPostFrameCallback`; si el contexto aún no está disponible, se omite (`if (ctx == null) return`) y se reintenta en la siguiente navegación. Mitigación: `handleContextUsages` permite reintentar.
- **Riesgo:** `CurrencyService.symbol` sigue siendo estado global mutable (campo estático); no se elimina por completo, solo el `ProviderContainer`. Mitigación: documentado; migración completa a DI queda para P5 (requiere threading de símbolo en extensiones).
- **Riesgo:** tests que asumían instancia compartida de `HTTPDioClient` entre llamadas a `initClient` podrían romperse. Mitigación: grep no muestra dependencia en caché; el nuevo test verifica aislamiento.
- **Dependencia:** P4-1/P4-2 implementados (contratos e interfaces).
- **Dependencia de seguimiento:** P4-6 (mocktail) consumirá la DI unificada; P5 puede completar headers por request y migración de `CurrencyService`.

## 12. Plan de implementación (alto nivel)

- Fase 1: `HTTPDioClient` — eliminar `_instance` y caché.
- Fase 2: `CurrencyService` — campo estático, eliminar provider/container.
- Fase 3: `GlobalOverlayService` — constructor normal, `setContext`, getter, provider keepAlive; eliminar `GlobalContextHolder`.
- Fase 4: `BaseRepository` + `PropertyRepository` + provider.
- Fase 5: actualizar middleware y permission handler.
- Fase 6: crear `test/http_dio_client_p4_3_test.dart`.
- Fase 7: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en sesión de grill-me: alcance = 3 singletons nombrados; HTTPDioClient sin caché; BaseRepository unificado; CurrencyService campo estático; GlobalOverlayService keepAlive + setContext; UserRepository separación diferida; tests de independencia incluidos; AppThemeNotifier/gEventListener fuera de alcance.)
- (Pendiente de decisión del mantenedor: ¿migrar `CurrencyService` a provider Riverpod completo en P5, requiriendo pasar símbolo a `quickCurrency`/`compactCurrency`? Recomendación: sí, en P5.)
