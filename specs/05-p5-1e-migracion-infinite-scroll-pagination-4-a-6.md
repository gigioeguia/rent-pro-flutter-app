# SPEC 05 (P5-1e) — Migración `infinite_scroll_pagination` 4 → 6

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`), SPEC 05 (P5-1c migración Riverpod 3), SPEC 05 (P5-1d migración auto_route 11)
> **Date:** 2026-11-29
> **Objective:** Subir `infinite_scroll_pagination` de la versión vendoreada 4.1.0 (override de path) a `^6.0.0` de pub.dev, reescribiendo `PaginatedControllerMixin` como adaptador sobre `PagingController` v6 y envolviendo los 23 consumidores con `PagingListener`, dejando `fvm flutter analyze --fatal-infos` y `fvm flutter test` en verde sin romper contratos con el backend.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales (v4→v5→v6), beneficio (API soportada, alineación con `material_ui`/Flutter 3.50) y riesgo de regresión.

### 0.1 Hechos verificados en el entorno (2026-11-29)

| Hecho | Resultado |
|---|---|
| `infinite_scroll_pagination` instalado | `4.1.0` (pubspec `^4.1.0` + override de path a `vendor/infinite_scroll_pagination`) |
| Vendor | `vendor/infinite_scroll_pagination` versión `4.1.0` (fork vendoreado) |
| `infinite_scroll_pagination` última en pub.dev | `6.0.0` (requiere Flutter ≥3.44 y `material_ui`) |
| Archivos en `lib/` que usan `PaginatedControllerMixin` | 23 (12 vistas + 11 providers `ChangeNotifier`) |
| Archivos en `lib/` que instancian `PagingController` directamente | 1 (solo el mixin) |
| Usos de `PagedListView` / `PagedListView.separated` | 23 vistas |
| Usos de `PagedChildBuilderDelegate` | 23 |
| Usos de `cacheExtent` / `invisibleItemsThreshold` / `firstPageErrorIndicatorBuilder` | 0 (no aplica) |
| Uso de `noItemsFoundIndicatorBuilder` | 23 (firma `WidgetBuilder`, sin cambio en v6) |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 515 (1 skipped documentado por esta incompatibilidad) |
| Test bloqueado | `test/landlord_manage_property_init_edit_p3_9_test.dart` (`@Skip` por incompatibilidad 4.1.0 con Flutter 3.50) |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `infinite_scroll_pagination` (runtime) | `^4.1.0` (vendor) | `^6.0.0` (pub.dev) | Obligatoria (este spec) | Alto | Alto | 1-2 semanas | Bump + lockfile |
| Override de path a `vendor/` | activo | eliminado | Obligatoria | Bajo | Medio | 0.25 d | Quitar override + vendor |
| `PagingController` (constructor) | `firstPageKey` + `addPageRequestListener` | `getNextPageKey` + `fetchPage` | Obligatoria | Alto | Alto | 2-3 d | Reescribir mixin |
| `appendPage` / `appendLastPage` | usados en mixin | eliminados (automático) | Obligatoria | Medio | Medio | incluido | Adaptador en mixin |
| `PagedListView` (parámetro `pagingController`) | `pagingController:` | `state:` + `fetchNextPage:` | Obligatoria | Medio | Alto | 3-5 d | `PagingListener` wrapper en 23 vistas |
| `PagedChildBuilderDelegate.firstPageErrorIndicatorBuilder` / `newPageErrorIndicatorBuilder` | `WidgetBuilder?` | `ErrorIndicatorBuilder?` (context, error) | No aplica | — | — | — | No usados (0 ocurrencias) |
| `noItemsFoundIndicatorBuilder` | `WidgetBuilder?` | `WidgetBuilder?` (sin cambio) | Sin cambio | — | — | — | Sin cambios |
| `cacheExtent` | `double?` | `scrollCacheExtent: ScrollCacheExtent` | No aplica | — | — | — | 0 usos |
| `PagingState.pages/keys/items` | nullable | non-nullable (empty lists) | No aplica directo | — | — | — | Encapsulado en mixin |
| Otros majors (auto_route, etc.) | sin cambio | sin cambio | Fuera de alcance | — | — | — | Specs P5-1f…P5-1q |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `infinite_scroll_pagination 4.1.0` vendoreado (override de path), mientras la línea soportada es `6.0.0`. La 4.x usa `PagingController` con `addPageRequestListener`/`appendPage`/`appendLastPage`, que fueron eliminados en v5, y requiere Flutter <3.44. Además, el override de path impide reproducibilidad y bloquea el quality gate en Flutter 3.50 (test `landlord_manage_property_init_edit_p3_9_test.dart` está `@Skip` por esta incompatibilidad).
- **Motivación:** Cumplir P5-1e del plan de acción y alinear la paginación con el stack ya migrado (Flutter 3.50.1 + `material_ui` + Riverpod 3 + auto_route 11). Reducir deuda técnica (paginación unificada, sin override vendor).
- **Alcance (IN):**
  1. Bump de `pubspec.yaml` (`infinite_scroll_pagination: ^4.1.0` → `^6.0.0`) y eliminación del override de path en `pubspec_overrides.yaml`.
  2. Eliminación del directorio `vendor/infinite_scroll_pagination` del repositorio.
  3. Reescritura de `PaginatedControllerMixin` como adaptador sobre `PagingController` v6, conservando la firma `fetchData(int page)` → `Future<PaginatedListModel<T>>` y el callback `getRawData`.
  4. Envoltura de los 23 consumidores (`PagedListView` / `PagedListView.separated`) con `PagingListener`, pasando `state` y `fetchNextPage`.
  5. Re-habilitación del test `landlord_manage_property_init_edit_p3_9_test.dart` (eliminar `@Skip`).
  6. Regeneración de `pubspec.lock` y verificación `--enforce-lockfile`.
  7. Actualización de `.analisis/plan_accion.md` (marcar P5-1e implementado) y `docs/dependency-overrides.md`.
- **Alcance (OUT):** migración de otros majors (P5-1f…P5-1q); refactor a `PagingState` directo en estado (se mantiene `PagingController`); widget/provider tests nuevos (P5-2); cobertura por módulo (P5-3); crash reporting (P5-4); backend Laravel/PHP.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `infinite_scroll_pagination: ^6.0.0`.
- Objetivo 2: `pubspec_overrides.yaml` sin entrada para `infinite_scroll_pagination`; `vendor/infinite_scroll_pagination` eliminado.
- Objetivo 3: `pubspec.lock` regenerado; `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 4: `PaginatedControllerMixin` usa `PagingController` v6 (`getNextPageKey` + `fetchPage`) y ya no referencia `addPageRequestListener`, `appendPage`, `appendLastPage` ni `firstPageKey`.
- Objetivo 5: 0 archivos con `pagingController:` como parámetro nombrado de `PagedListView`/`PagedListView.separated` (ahora usan `state:` + `fetchNextPage:` dentro de `PagingListener`).
- Objetivo 6: 23 consumidores envueltos con `PagingListener(controller: ..., builder: (context, state, fetchNextPage) => ...)`.
- Objetivo 7: `pageDispose()` sigue invocándose en `dispose()` (controller v6 dispone igual).
- Objetivo 8: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 9: `fvm flutter test` → todos en verde, incluyendo el test re-habilitado.
- Objetivo 10: Sin cambios de contratos con el backend ni de UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencias y eliminación del override/vendor | Dependencia resuelta desde pub.dev, reproducible |
| Desarrollador | Reescribe el mixin como adaptador v6 | Lógica fetch/append/error unificada, sin APIs eliminadas |
| Desarrollador | Envuelve cada `PagedListView` con `PagingListener` | Paginación funcional con `state` + `fetchNextPage` |
| Desarrollador | Re-habilita test skipped | Cobertura restaurada |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual de listas paginadas (scroll, refresh, retry, vacío) | Comportamiento idéntico al anterior |

## 4. Requisitos funcionales

### 4.1 Bump de dependencias y override

- RF-1: Cambiar `pubspec.yaml` `infinite_scroll_pagination: ^4.1.0` → `^6.0.0`.
- RF-2: Eliminar la entrada `infinite_scroll_pagination:` (path: `vendor/infinite_scroll_pagination`) de `pubspec_overrides.yaml`.
- RF-3: Eliminar el directorio `vendor/infinite_scroll_pagination`.
- RF-4: Ejecutar `fvm flutter pub get` y commitear el `pubspec.lock` resultante.
- RF-5: Verificar `fvm flutter pub get --enforce-lockfile` exitoso.

### 4.2 Reescritura del mixin (`PaginatedControllerMixin`)

Archivo: `lib/app/core/helpers/_pagination_mixin.dart`.

- RF-6: Reemplazar el campo `final PagingController<int, T> pagingController = PagingController<int, T>(firstPageKey: 1);` por un `late final PagingController<int, T>` construido con:
  - `getNextPageKey: (state) => _getNextPageKey(state)` (devuelve `1` si `state.keys` está vacío; devuelve `state.keys.last + 1` si queda página; devuelve `null` si `_hasMore == false` y ya se obtuvo al menos una página).
  - `fetchPage: (pageKey) => _fetchPage(pageKey)` (async, devuelve `Future<List<T>>`).
- RF-7: Conservar la firma `Future<PaginatedListModel<T>> fetchData(int page);` y el callback `void getRawData(PaginatedListModel<T> data) {}` y `void onPageError(Object error) {}`. No se tocan las 34 implementaciones.
- RF-8: `_fetchPage(int pageKey)`:
  1. `final response = await Future.microtask(() => fetchData(pageKey));`
  2. Si `response.data == null` → `throw Exception('No data found in the response.');`
  3. `getRawData(response);`
  4. Actualizar `_lastPage`/`_hasMore` a partir de `data.currentPage == data.lastPage`.
  5. Devolver `response.data?.data ?? <T>[]`.
  6. En `catch`, llamar `onPageError(error)` y `rethrow`.
- RF-9: Restablecer `_hasMore = true` y `_lastPage = null` cuando `state.keys` está vacío (refresh / primera carga), para que la paginación se reinicie.
- RF-10: `initPaging()` registra el listener solo si fuera necesario; en v6 el controller se auto-fetcha. Mantener el método para compatibilidad (puede quedar como no-op o registrar `_fetchPage` vía `fetchNextPage` no aplicable). Las vistas siguen llamando `initPaging()` en `initState()`.
- RF-11: `pageDispose()` sigue llamando `pagingController.dispose()`.
- RF-12: Exportar `package:infinite_scroll_pagination/infinite_scroll_pagination.dart` (sin cambio).

### 4.3 Envoltura de consumidores con `PagingListener`

Para cada uno de los 23 archivos listados en §8:

- RF-13: Reemplazar el parámetro `pagingController: <expr>` (donde `<expr>` es `pagingController` o `controller.pagingController`) por `state: state, fetchNextPage: fetchNextPage,` dentro del `PagedListView` / `PagedListView.separated`.
- RF-14: Envolver el `PagedListView` / `PagedListView.separated` con:
  ```dart
  PagingListener(
    controller: <expr>,
    builder: (context, state, fetchNextPage) => PagedListView...(
      state: state,
      fetchNextPage: fetchNextPage,
      ...
    ),
  )
  ```
- RF-15: Mantener `RefreshIndicator.onRefresh` invocando `<expr>.refresh()` (sin cambio; v6 `refresh()` existe).
- RF-16: Mantener `noItemsFoundIndicatorBuilder` y demás builders sin cambio de firma.
- RF-17: Mantener `pageDispose()` en `dispose()` (ya añadido en P4-4a/P4-4b).

### 4.4 Re-habilitación del test bloqueado

- RF-18: Eliminar la anotación `@Skip(...)` de `test/landlord_manage_property_init_edit_p3_9_test.dart` y ajustar imports/setup si el test falla por cambios de API (sin debilitar aserciones).

### 4.5 Documentación

- RF-19: Actualizar `.analisis/plan_accion.md` marcando P5-1e como implementado.
- RF-20: Actualizar `docs/dependency-overrides.md` verificando que el override de `infinite_scroll_pagination` se eliminó.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; sin cambios de endpoints ni de UX.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` → 0 issues; `fvm flutter test` en verde.
- RNF-3 (reproducibilidad): `fvm flutter pub get --enforce-lockfile` exitoso; sin override vendor.
- RNF-4 (alcance): no se migran otros majors ni se toca código de negocio; no se refactoriza a `PagingState` directo.
- RNF-5 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-6 (regresión): smoke manual en dispositivo/emulador de listas paginadas (scroll infinito, pull-to-refresh, retry tras error, lista vacía).

## 6. Flujos principales

### Flujo 1: Bump y eliminación de override/vendor

1. Editar `pubspec.yaml` → `infinite_scroll_pagination: ^6.0.0`.
2. Eliminar entrada en `pubspec_overrides.yaml`.
3. Borrar `vendor/infinite_scroll_pagination`.
4. `fvm flutter pub get`.
5. Verificar `fvm flutter pub get --enforce-lockfile`.
6. Commitear `pubspec.lock`.

### Flujo 2: Reescritura del mixin

1. Reemplazar campo `pagingController` por `late final` con `getNextPageKey`/`fetchPage`.
2. Implementar `_fetchPage` adaptador (fetchData → items) con tracking de `_hasMore`.
3. Ajustar `initPaging()` para compatibilidad.
4. `fvm flutter analyze --fatal-infos` verifica el contrato del mixin.

### Flujo 3: Envoltura de consumidores

1. En cada archivo de §8, reemplazar `pagingController: <expr>` por `state: state, fetchNextPage: fetchNextPage,`.
2. Envolver el `PagedListView` con `PagingListener(controller: <expr>, builder: ...)`.
3. `fvm flutter analyze --fatal-infos` verifica tipos.

### Flujo 4: Re-habilitación del test

1. Eliminar `@Skip` de `landlord_manage_property_init_edit_p3_9_test.dart`.
2. Ajustar setup si falla por API (sin debilitar aserciones).
3. `fvm flutter test` verifica.

### Flujo 5: Validación final

1. `fvm flutter analyze --fatal-infos` → 0.
2. `fvm flutter test` → todos en verde.
3. `fvm flutter pub get --enforce-lockfile` → exitoso.
4. Smoke manual de listas paginadas.

## 7. Flujos alternativos / casos de error

- Si `getNextPageKey` devuelve `null` prematuramente → `_hasMore` mal calculado; mitigación: tracking en `_fetchPage` y reset en refresh (RF-9). Verificar con smoke de scroll completo.
- Si `fetchData` lanza → `_fetchPage` captura, llama `onPageError` y `rethrow`; el controller v6 asigna `state.error` y muestra retry. Sin cambio respecto a v4.
- Si una vista mantiene `pagingController:` sin envolver → error de compilación `named_parameter_not_found`; mitigación: grep en CA-5.
- Si `PagingListener` no se cierra correctamente → error de sintaxis; mitigación: `analyze`.
- Si el lockfile regenerado introduce un bump mayor no deseado → fijar versión en `pubspec.yaml` y regenerar; documentar.
- Si el test re-habilitado falla por otra causa → documentar en §13 y, si es bloqueante, re-aplicar `@Skip` con razón actualizada (último recurso).
- Si la migración rompe el build release → revertir el PR y diferir; no mergear con CI rojo.

## 8. Modelo de datos / contratos

### Archivos a modificar (23 consumidores del mixin)

| # | Archivo | Tipo | Expresión del controller | `PagedListView` |
|---|---------|------|-------------------------|-----------------|
| 1 | `lib/app/pages/landlord/landlord_rent_invitation/landlord_rent_invitation_list/landlord_rent_invitation_list_view.dart` | vista | `pagingController` | `.separated` |
| 2 | `lib/app/pages/landlord/landlord_maintenance/landlord_maintenance_list/_landlord_maintenance_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 3 | `lib/app/pages/landlord/landlord_facilities/landlord_facilities_list/landlord_facility_list_view.dart` | vista | `pagingController` | default |
| 4 | `lib/app/pages/landlord/landlord_amenities/landlord_amenities_list/landlord_amenities_list_view.dart` | vista | `pagingController` | default |
| 5 | `lib/app/pages/landlord/landlord_property/landlord_property_list/landlord_property_list_view.dart` | vista | `pagingController` | `.separated` |
| 6 | `lib/app/pages/landlord/landlord_application/landlord_application_list/landlord_application_list_view.dart` | vista | `pagingController` | `.separated` |
| 7 | `lib/app/pages/landlord/landlord_payments/landlord_rent_payment_list/_landlord_deposit_utility_payment_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 8 | `lib/app/pages/landlord/landlord_payments/landlord_withdraw/landlord_withdraw_history/landlord_withdraw_history_view.dart` | vista | `pagingController` | `.separated` |
| 9 | `lib/app/pages/landlord/landlord_payments/landlord_refund_request_list/_landlord_refund_request_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 10 | `lib/app/pages/landlord/landlord_payments/landlord_deposit_utility_payment_list/_landlord_deposit_utility_payment_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 11 | `lib/app/pages/landlord/tenants/tenant_list/_tenant_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 12 | `lib/app/pages/landlord/landlord_labor/landlord_labor_list/_landlord_labor_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 13 | `lib/app/pages/common/search_n_filter/search_view.dart` | vista | `pagingController` | `.separated` |
| 14 | `lib/app/pages/common/search_n_filter/search_results_view.dart` | vista | `pagingController` | `.separated` |
| 15 | `lib/app/pages/tenant/maintenance/tenant_maintenance_list/_tenant_maintenance_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 16 | `lib/app/pages/tenant/tenant_payments/tenant_rent_payment_list/_tenant_rent_payment_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 17 | `lib/app/pages/tenant/tenant_payments/refund_requests/tenant_refund_request_list/_tenant_refund_request_list_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 18 | `lib/app/pages/tenant/tenant_payments/tenant_security_deposit/_tenant_security_deposit_list_provider.dart` | provider | `pagingController` | n/a (provider) |
| 19 | `lib/app/pages/tenant/tenant_application/tenant_application_list/tenant_application_list_view.dart` | vista | `pagingController` | `.separated` |
| 20 | `lib/app/pages/tenant/tenant_wishlist/_tenant_wishlist_view_provider.dart` | provider | `pagingController` | n/a (provider) |
| 21 | `lib/app/pages/tenant/tenant_property/tenant_recommended_property/tenant_recommended_property_view.dart` | vista | `pagingController` | `.separated` |
| 22 | `lib/app/pages/tenant/tenant_property/tenant_all_property/tenant_all_property_view.dart` | vista | `pagingController` | `.separated` |
| 23 | `lib/app/pages/tenant/tenant_my_rent/tenant_my_rent_list/tenant_my_rent_list_view.dart` | vista | `pagingController` | `.separated` |

Nota: los views cuyo controller es un provider `ChangeNotifier` usan `controller.pagingController` en el widget (11 vistas adicionales: maintenance lists, payment lists, tenant list, labor list, refund lists, etc.). Esos también se envuelven con `PagingListener(controller: controller.pagingController, ...)`.

### Archivos adicionales

- `lib/app/core/helpers/_pagination_mixin.dart` — reescritura del mixin.
- `pubspec.yaml` — bump.
- `pubspec_overrides.yaml` — eliminar override.
- `vendor/infinite_scroll_pagination/` — eliminar.
- `pubspec.lock` — regenerado.
- `test/landlord_manage_property_init_edit_p3_9_test.dart` — eliminar `@Skip`.
- `.analisis/plan_accion.md` — marcar implementado.
- `docs/dependency-overrides.md` — verificación.

### Clases/interfaces

- `PaginatedControllerMixin<T>`: conserva `fetchData`, `getRawData`, `onPageError`, `initPaging`, `pageDispose`, `pagingController`. Internamente migra a v6.
- `PagingController<int, T>` (v6): `getNextPageKey` + `fetchPage`.
- `PagingListener`: nuevo widget usado en vistas.
- `PagedChildBuilderDelegate<T>`: sin cambios de firma usados (noItemsFoundIndicatorBuilder sigue `WidgetBuilder?`).

## 9. Criterios de aceptación

- [ ] CA-1: `pubspec.yaml` contiene `infinite_scroll_pagination: ^6.0.0`.
- [ ] CA-2: `pubspec_overrides.yaml` no contiene entrada para `infinite_scroll_pagination`.
- [ ] CA-3: El directorio `vendor/infinite_scroll_pagination` no existe.
- [ ] CA-4: `pubspec.lock` resuelve `infinite_scroll_pagination 6.0.0` (o compatible); `fvm flutter pub get --enforce-lockfile` exitoso.
- [ ] CA-5: `grep -rn "addPageRequestListener\|appendPage\|appendLastPage\|firstPageKey" lib/` devuelve 0 resultados.
- [ ] CA-6: `grep -rn "pagingController:" lib/` (como parámetro nombrado de `PagedListView`) devuelve 0 resultados.
- [ ] CA-7: `grep -rn "PagingListener" lib/` devuelve al menos 23 ocurrencias.
- [ ] CA-8: `fvm flutter analyze --fatal-infos` → 0 issues.
- [ ] CA-9: `fvm flutter test` → todos en verde, incluyendo `landlord_manage_property_init_edit_p3_9_test.dart` (sin `@Skip`).
- [ ] CA-10: `fvm flutter build apk --release` (o equivalente) exitoso (validación manual de release).
- [ ] CA-11: Smoke manual: scroll infinito, pull-to-refresh, retry tras error y lista vacía funcionan en al menos 3 pantallas representativas.
- [ ] CA-12: No se introdujeron majors de otras dependencias ni cambios de contratos con backend.

## 10. Fuera de alcance

- Migración de otros majors (P5-1f…P5-1q).
- Refactor a `PagingState` directo en estado / eliminación de `PagingController`.
- Enriquecer el mixin (searchController lifecycle, filtros, logging) → P5 (fuera de este spec).
- Widget/provider tests nuevos (P5-2) y cobertura por módulo (P5-3).
- Crash reporting (P5-4) y documentación de arquitectura (P5-5).
- Backend Laravel/PHP/Redis/MySQL.

## 11. Riesgos y dependencias

- **Riesgo:** `getNextPageKey`/`_hasMore` mal calculado puede cortar la paginación prematuramente o generar bucles. Mitigación: tracking en `_fetchPage` (RF-8) y reset en refresh (RF-9); smoke CA-11.
- **Riesgo:** `fetchPage` debe devolver `List<T>`; si `fetchData` devuelve `null` data, se lanza como en v4. Mitigación: RF-8 paso 2.
- **Riesgo:** envolver mal el `PagedListView` con `PagingListener` puede romper el árbol de widgets (paréntesis). Mitigación: `analyze` + compilación.
- **Riesgo:** vistas que usan `controller.pagingController` (11 vistas) deben referenciar el mismo controller en `PagingListener`. Mitigación: tabla §8 y revisión manual.
- **Riesgo:** el test re-habilitado puede fallar por otra causa no relacionada. Mitigación: CA-9; si bloquea, documentar y diferir.
- **Riesgo:** el lockfile regenerado puede introducir bumps transitivos no deseados → fijar versiones y documentar.
- **Dependencia:** P5-1b cerrado (Flutter 3.50.1 / `material_ui`) — prerequisito para v6.
- **Dependencia:** P5-1c cerrado (Riverpod 3) — prerequisito (providers).
- **Dependencia:** P5-1d cerrado (auto_route 11) — baseline de navegación.
- **Dependencia:** Fase 0-4 cerradas (CI, analyze 0, tests verdes) — baseline para medir regresiones.
- **Dependencia de seguimiento:** P5-1f…P5-1q consumen este spec como baseline de paginación v6.

## 12. Plan de implementación (alto nivel)

- Fase 1: Bump de dependencias + eliminación de override/vendor + lockfile (RF-1…RF-5).
- Fase 2: Reescritura del mixin (RF-6…RF-12).
- Fase 3: Envoltura de los 23 consumidores con `PagingListener` (RF-13…RF-17).
- Fase 4: Re-habilitación del test bloqueado (RF-18).
- Fase 5: Documentación (RF-19…RF-20).
- Fase 6: Validación final (`analyze --fatal-infos`, `test`, `--enforce-lockfile`, build release, smoke manual).

## 13. Preguntas abiertas

- (Resueltas en grill-me: target `^6.0.0` de pub.dev; eliminar override y vendor; estrategia `PagingListener` wrapper; conservar firma `fetchData`; re-habilitar test skipped; un PR con commits por etapa.)
- (Pendiente de implementación: confirmar que no existan otros consumidores de `PagingController`/`PagedListView` fuera de los 23 listados — verificar con `grep` antes de implementar.)
- (Pendiente de implementación: decidir si el smoke manual (CA-11) se ejecuta en emulador Android o dispositivo físico.)
- (Pendiente de implementación: verificar que `docs/dependency-overrides.md` no requiera cambios adicionales tras eliminar el override.)