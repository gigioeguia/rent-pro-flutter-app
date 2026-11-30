# SPEC 05 (P5-1c) — Migración flutter_riverpod 2 → 3 (Ref API)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1)
> **Date:** 2026-11-29
> **Objective:** Subir `flutter_riverpod` de `^2.6.1` a `^3.5.0`, adaptar la app a la nueva Ref API y a los cambios de ruptura de Riverpod 3.0 (legacy providers, `valueOrNull`→`value`, AutoDispose interfaces, `ref.mounted`), dejando `fvm flutter analyze --fatal-infos` y `fvm flutter test` en verde sin romper contratos con el backend.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales, beneficio (API soportada, pausa/reintento, Ref unificado) y riesgo de regresión.

### 0.1 Hechos verificados en el entorno (2026-11-29)

| Hecho | Resultado |
|---|---|
| `flutter_riverpod` instalable en SDK 3.50.1/Dart 3.14.0 | Sí (pub.dev `3.5.0`) |
| `fvm flutter pub get` tras bump `^3.5.0` | OK (cambia 2 deps) |
| `fvm flutter analyze --fatal-infos` sin cambios de código | 130 issues (legacy classes, `valueOrNull`, AutoDispose, `Override`/`ProviderBase`, fronteras) |
| Archivos que importan `flutter_riverpod` | 129 |
| Uso de `ChangeNotifierProvider` | 33 archivos (66 `ChangeNotifier`) |
| Uso de `StateNotifier`/`StateNotifierProvider` | 1 archivo (`onboard`) |
| Uso de `StateProvider` | 2 archivos (`landlord_home`, `tenant_home`) |
| Uso de `.valueOrNull` | 37 ocurrencias en `lib/` y `test/` |
| Uso de `AutoDispose…Family` | 2 typedefs (`DashboardProvide`, `PaginatedDropdownSearchProvider`) |
| Uso de `ProviderBase`/`Override` en tests/helpers | `test/helpers/*`, `_shared_widgets.dart` |
| Providers con `state = AsyncValue.data(...)` tras `await` | `UserRepository` (2 puntos) |
| `ProviderObserver` | 0 (no afecta) |
| Codegen `@riverpod` | 0 (no afecta) |
| Baseline de tests | 515 (1 skipped documentado) |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `flutter_riverpod` | `^2.6.1` | `^3.5.0` | Obligatoria (este spec) | Alto | Alto | 1-2 semanas | Bump + imports legacy |
| `ChangeNotifierProvider`/`StateProvider`/`StateNotifier*` | API principal | `package:flutter_riverpod/legacy.dart` | Obligatoria | Medio | Alto | 1-2 días | Import legacy en archivos y parents de `part` |
| `.valueOrNull` (AsyncValue) | getter existente | `.value` | Obligatoria | Bajo | Medio | 0.5 d | Reemplazo mecánico (37 ocurrencias) |
| AutoDispose interfaces (`AutoDisposeFutureProviderFamily`) | clase pública | `FutureProviderFamily` (misc) | Obligatoria | Bajo | Bajo | 0.25 d | Reemplazo + ignore en typedefs o refactor a `.family` |
| `Override`/`ProviderBase` | export principal | `package:flutter_riverpod/misc.dart` | Obligatoria | Bajo | Bajo | 0.25 d | Import misc en helpers/views |
| `ref.mounted` tras `await` | no necesario (2.x) | guard obligatorio (3.x) | Obligatoria | Medio | Medio | 1-2 d | Auditoría de notifiers/repositorios |
| Reintento automático | no existía | hasta 10 por defecto | Desactivado globalmente | Medio | Medio | 0.25 d | `retry: (retryCount, error) => null` en `ProviderScope` |
| Pausa fuera de vista | no existía | por defecto | Mantenido por defecto | Bajo | Medio | 0 d | Documentar salida de emergencia (`TickerMode`) |
| `ProviderException` | error original | envuelto | Sin cambios de código | Bajo | Bajo | 0 d | Solo documentar |
| Migración completa a `Notifier` | fuera de alcance | diferida | No recomendada aquí | — | — | — | Spec posterior |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `flutter_riverpod ^2.6.1` mientras la línea soportada es `3.5.0`. Riverpod 3.0 introduce breaking changes (Ref unificado, providers legacy movidos, `valueOrNull` eliminado, interfaces AutoDispose unificadas, `UnmountedRefException`) y nuevos comportamientos (reintento automático, pausa fuera de vista, `ProviderException`). Con `--fatal-infos` en CI, un bump sin adaptación no compila.
- **Motivación:** Cumplir P5-1c del plan de acción y preparar el terreno para los majors diferidos (P5-1d…P5-1q) sin romper el quality gate ni los contratos con el backend.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml` (`flutter_riverpod: ^2.6.1` → `^3.5.0`) y regeneración de `pubspec.lock`.
  2. Imports `package:flutter_riverpod/legacy.dart` donde se usen `ChangeNotifierProvider`, `StateProvider`, `StateNotifier`, `StateNotifierProvider` (incluidos los archivos padre de `part` que los contienen).
  3. Reemplazo mecánico `.valueOrNull` → `.value` (37 ocurrencias).
  4. Reemplazo `AutoDisposeFutureProviderFamily` → `FutureProviderFamily` en los 2 typedefs, más refactor de `DashboardProvide` a `FutureProvider.family<…, …>(…, isAutoDispose: true)` para evitar el warning de miembro interno; el typedef de paginación mantiene `FutureProviderFamily` con `// ignore: invalid_use_of_internal_member` documentado.
  5. Imports `package:flutter_riverpod/misc.dart` donde se usen `Override`, `ProviderBase` o `FutureProviderFamily` (`test/helpers/*`, `_shared_widgets.dart`, `_paginated_dropdown_search_field.dart`).
  6. Guards `if (ref.mounted)` en los métodos async de `UserRepository` que mutan `state` tras `await` (y auditoría equivalente en otros notifiers/repositorios).
  7. Desactivación global del reintento automático (`retry: (retryCount, error) => null`) en `ProviderScope` de `main.dart` y en `makeContainer` de tests.
  8. Documentación de los cambios de comportamiento (pausa fuera de vista, `ProviderException`) en `docs/` y/o spec.
  9. Actualización de `docs/dependency-overrides.md` y del plan de acción.
- **Alcance (OUT):** migración completa a `Notifier`/`AsyncNotifier` (eliminar legacy); otros majors (P5-1d…P5-1q); backend Laravel/PHP; widget/provider tests nuevos (P5-2); cobertura por módulo (P5-3); crash reporting (P5-4); documentación de arquitectura (P5-5).

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `flutter_riverpod: ^3.5.0` y `pubspec.lock` regenerado/commiteado.
- Objetivo 2: 0 errores de compilación por clases legacy, `.valueOrNull`, interfaces AutoDispose, `Override`/`ProviderBase`.
- Objetivo 3: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 4: `fvm flutter test` → todos en verde (baseline 515, 1 skipped documentado).
- Objetivo 5: `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 6: sin `UnmountedRefException` en flujos críticos (guards `ref.mounted`).
- Objetivo 7: CI verde con el nuevo lockfile.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencia y regeneración de lockfile | Dependencia actualizada y reproducible |
| Desarrollador | Añade imports `legacy.dart`/`misc.dart` y reemplazos mecánicos | Compilación sin errores de API |
| Desarrollador | Aplica guards `ref.mounted` en notifiers/repositorios | Sin `UnmountedRefException` tras `await` |
| Desarrollador | Desactiva reintento global en `ProviderScope` | Paridad de comportamiento con 2.x |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual en dispositivo/emulador | Flujos críticos sin regresión por pausa/reintento |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar `pubspec.yaml` `flutter_riverpod: ^2.6.1` → `^3.5.0`.
- RF-2: Ejecutar `fvm flutter pub get` y commitear el `pubspec.lock` resultante.
- RF-3: Verificar `fvm flutter pub get --enforce-lockfile` exitoso.

### 4.2 Providers legacy

- RF-4: Añadir `import 'package:flutter_riverpod/legacy.dart';` en todo archivo que use directamente `ChangeNotifierProvider`, `StateProvider`, `StateNotifier` o `StateNotifierProvider`.
- RF-5: Añadir el mismo import en los archivos padre de `part` cuyos `part` usen clases legacy (p. ej. `sign_in_view.dart`, `onboard_view.dart`, `landlord_home_view.dart`, `tenant_home_view.dart`).
- RF-6: Mantener `ChangeNotifier`/`StateNotifier` sin migrar a `Notifier` (fuera de alcance de este spec).

### 4.3 Ref API mecánica

- RF-7: Reemplazar `.valueOrNull` por `.value` en `lib/` y `test/` (37 ocurrencias).
- RF-8: Reemplazar `AutoDisposeFutureProviderFamily` por `FutureProviderFamily` en `lib/app/data/repositories/landlord/dashboard/_dashboard_repository.dart` y `lib/app/widgets/paginated_dropdown_search_field/_paginated_dropdown_search_field.dart`.
- RF-9: En `_dashboard_repository.dart`, refactorizar el typedef `DashboardProvide<T>` a llamadas `FutureProvider.family<DashboardDataModel<T>, DashboardFilterModel>(…, isAutoDispose: true)` para evitar el warning de miembro interno; eliminar el typedef.
- RF-10: En `_paginated_dropdown_search_field.dart`, mantener el typedef con `FutureProviderFamily` y `// ignore: invalid_use_of_internal_member`, documentado en `docs/analysis-exceptions.md`.
- RF-11: Añadir `import 'package:flutter_riverpod/misc.dart';` donde se usen `Override`, `ProviderBase` o `FutureProviderFamily` (`test/helpers/test_helpers.dart`, `test/helpers/widget_test_helpers.dart`, `lib/app/pages/common/widgets/_shared_widgets.dart`, `_paginated_dropdown_search_field.dart`).

### 4.4 Guards `ref.mounted`

- RF-12: En `UserRepository`, guardar `state = AsyncValue.data(...)` tras `await` con `if (ref.mounted)`.
- RF-13: Auditar todos los notifiers/repositorios (`AsyncNotifier`, `Notifier`) y ChangeNotifier providers que llamen a `ref.read`/muten estado tras `await`; añadir guard o cancelación con `ref.onDispose`.
- RF-14: Documentar en el spec/PR los puntos guardados.

### 4.5 Comportamiento global

- RF-15: Desactivar reintento automático globalmente en `lib/main.dart` (`ProviderScope(retry: (retryCount, error) => null, …)`).
- RF-16: Aplicar el mismo `retry` en `makeContainer` de `test/helpers/test_helpers.dart`.
- RF-17: Documentar la pausa fuera de vista y la opción `TickerMode(enabled: true)` por subtree en `docs/` o en este spec (§11).
- RF-18: Documentar que los fallos de providers se reexpresan como `ProviderException` y que el consumo actual vía `AsyncValue`/`Either` no requiere cambios.

### 4.6 Limpieza

- RF-19: Eliminar imports ahora no usados (p. ej. `package:flutter_riverpod/flutter_riverpod.dart` en `lib/app/services/language_service/_locale_service.dart` y `lib/app/core/theme/theme.dart` si quedan sin uso).
- RF-20: Actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` (marcar P5-1c implementado).

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): no se cambian contratos con el backend; no se añaden dependencias nuevas más allá del bump.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` → 0 issues; `fvm flutter test` en verde.
- RNF-3 (reproducibilidad): `fvm flutter pub get --enforce-lockfile` exitoso.
- RNF-4 (alcance): no se migran otros majors ni se toca código de negocio; se mantiene la API legacy.
- RNF-5 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-6 (regresión): smoke manual de flujos críticos (login, crear propiedad, invitar renta, pago offline/online, refund) por cambios de comportamiento (pausa/reintento).

## 6. Flujos principales

### Flujo 1: Bump y lockfile

1. Editar `pubspec.yaml` → `flutter_riverpod: ^3.5.0`.
2. `fvm flutter pub get`.
3. Verificar `fvm flutter pub get --enforce-lockfile`.
4. Commitear `pubspec.lock`.

### Flujo 2: Imports legacy/misc

1. Añadir `legacy.dart` en archivos con clases legacy y en padres de `part`.
2. Añadir `misc.dart` donde se usen `Override`/`ProviderBase`/`FutureProviderFamily`.
3. `fvm flutter analyze --fatal-infos` para detectar residuos.

### Flujo 3: Reemplazos mecánicos

1. `.valueOrNull` → `.value` (37 ocurrencias).
2. `AutoDisposeFutureProviderFamily` → `FutureProviderFamily` (2 typedefs).
3. Refactor `DashboardProvide` a `FutureProvider.family`.
4. `fvm flutter analyze --fatal-infos`.

### Flujo 4: Guards `ref.mounted`

1. Auditar notifiers/repositorios.
2. Añadir guards en `UserRepository` y demás puntos detectados.
3. Ejecutar tests de repositorios (`user_repository_test.dart`, etc.).

### Flujo 5: Comportamiento global

1. Añadir `retry` a `ProviderScope` en `main.dart` y a `makeContainer`.
2. Documentar pausa fuera de vista y `ProviderException`.

### Flujo 6: Validación final

1. `fvm flutter analyze --fatal-infos` → 0.
2. `fvm flutter test` → todos en verde.
3. `fvm flutter pub get --enforce-lockfile` → exitoso.
4. Smoke manual de flujos críticos.

## 7. Flujos alternativos / casos de error

- Si un archivo `part` usa clases legacy y el padre no importa `legacy.dart` → añadir el import en el padre (no en el `part`).
- Si `.value` devuelve `null` donde antes se usaba `valueOrNull` en un contexto no-nullable → usar `!` o manejar null; documentar en §13.
- Si un notifier muta `state` tras `await` y el provider está dispuesto → guard con `ref.mounted` o cancelar con `ref.onDispose`.
- Si `FutureProviderFamily` genera warning de miembro interno → mantener `// ignore: invalid_use_of_internal_member` documentado o refactorizar a `FutureProvider.family`.
- Si algún test rompe por cambio de tipo (`Override`, `ProviderBase`) → actualizar el test al import de `misc.dart` (no debilitar aserciones).
- Si el reintento desactivado globalmente rompe un flujo que dependía del reintento → reactivar por provider con `retry`.
- Si la pausa fuera de vista rompe un subtree → envolverlo en `TickerMode(enabled: true)`.

## 8. Modelo de datos / contratos

### Archivos modificados

- `pubspec.yaml` — `flutter_riverpod: ^2.6.1` → `^3.5.0`.
- `pubspec.lock` — regenerado.
- ~60 archivos en `lib/` y `test/` — imports legacy/misc, reemplazos `.valueOrNull`, guards `ref.mounted`, limpieza de imports.
- `lib/app/data/repositories/landlord/dashboard/_dashboard_repository.dart` — refactor `DashboardProvide` → `FutureProvider.family`.
- `lib/app/data/repositories/user_repository/user_repository.dart` — guards `ref.mounted`.
- `lib/app/pages/common/widgets/_shared_widgets.dart` — import misc.
- `lib/app/widgets/paginated_dropdown_search_field/_paginated_dropdown_search_field.dart` — import misc + ignore documentado.
- `lib/main.dart` — `retry` en `ProviderScope`.
- `test/helpers/test_helpers.dart`, `test/helpers/widget_test_helpers.dart` — import misc + `retry`.
- `test/auth_p1_4_test.dart` — `.valueOrNull` → `.value`.
- `.analisis/plan_accion.md`, `docs/dependency-overrides.md` — documentación.

### Archivos nuevos

- Ninguno de código de aplicación.

### Clases/interfaces

- Sin cambios de interfaces de repositorios ni modelos de dominio.
- Se mantiene `ChangeNotifier`/`StateNotifier` vía `legacy.dart`.

## 9. Criterios de aceptación

- [x] CA-1: `pubspec.yaml` contiene `flutter_riverpod: ^3.5.0`.
- [x] CA-2: `pubspec.lock` regenerado y commiteado; `fvm flutter pub get --enforce-lockfile` exitoso.
- [x] CA-3: 0 imports de `package:flutter/material.dart` no afectados (sin cambios ajenos).
- [x] CA-4: `fvm flutter analyze --fatal-infos` → 0 issues.
- [x] CA-5: `fvm flutter test` → todos en verde (515, 1 skipped documentado).
- [x] CA-6: 0 ocurrencias de `.valueOrNull` en `lib/` y `test/`.
- [x] CA-7: 0 ocurrencias de `AutoDisposeFutureProviderFamily` (reemplazadas o refactorizadas).
- [x] CA-8: `UserRepository` no lanza `UnmountedRefException` en tests de repositorio.
- [x] CA-9: `ProviderScope` en `main.dart` con `retry: (retryCount, error) => null`.
- [ ] CA-10: Smoke manual en dispositivo/emulador de flujos críticos sin regresión por pausa/reintento. (pendiente manual)
- [ ] CA-11: CI verde con el nuevo SDK/lockfile. (pendiente de ejecución en GitHub)
- [x] CA-12: No se introdujeron majors de otras dependencias ni cambios de contratos con backend.

## 10. Fuera de alcance

- Migración completa a `Notifier`/`AsyncNotifier` (eliminar legacy) — spec posterior.
- Otros majors (P5-1d…P5-1q).
- Widget/provider tests nuevos (P5-2) y cobertura por módulo (P5-3).
- Crash reporting (P5-4) y documentación de arquitectura (P5-5).
- Backend Laravel/PHP/Redis/MySQL.

## 11. Riesgos y dependencias

- **Riesgo:** El bump masivo (≈60 archivos) puede introducir regresiones silenciosas por pausa/reintento. Mitigación: smoke manual (CA-10) + tests existentes + reintento desactivado.
- **Riesgo:** `ref.mounted` puede ocultar actualizaciones de estado si el provider se dispone durante `await`; mitigación: cancelación con `ref.onDispose` donde aplique y tests de repositorios.
- **Riesgo:** `FutureProviderFamily` es `@publicInMisc` pero miembro interno → warning si se usa directamente; mitigación: refactor a `FutureProvider.family` o ignore documentado.
- **Riesgo:** `ProviderException` puede cambiar el tipo de error capturado por código que haga `try/catch` sobre providers; mitigación: auditoría (no se detectaron casos en `lib/`).
- **Dependencia:** P5-1b cerrado (SDK 3.50.1/Dart 3.14.0, `material_ui`) — prerequisito.
- **Dependencia:** Fase 0-4 cerradas (CI, analyze 0, tests verdes) — baseline para medir regresiones.
- **Dependencia de seguimiento:** P5-1d…P5-1q consumen este spec como baseline de Riverpod 3.5.0.

## 12. Plan de implementación (alto nivel)

- Fase 1: Bump de dependencia (RF-1…RF-3) + regeneración de lockfile.
- Fase 2: Imports legacy/misc (RF-4…RF-6, RF-11).
- Fase 3: Reemplazos mecánicos (RF-7…RF-10).
- Fase 4: Guards `ref.mounted` (RF-12…RF-14).
- Fase 5: Comportamiento global y limpieza (RF-15…RF-20).
- Fase 6: Validación final (`analyze --fatal-infos`, `test`, `--enforce-lockfile`, smoke manual).

## 13. Preguntas abiertas

- (Resueltas en grill-me: versión objetivo 3.5.0; alcance mínimo (Opción A); reintento desactivado globalmente; pausa por defecto con salida de emergencia documentada; guards `ref.mounted` con auditoría completa; `ProviderException` sin cambios de código; un PR con commits por etapa; smoke manual no bloqueante.)
- (Pendiente de implementación: confirmar si algún `.value` requiere `!` por nullabilidad en vistas específicas — verificar con `analyze`.)
- (Pendiente de implementación: identificar todos los puntos de `ref.read`/mutación de `state` tras `await` fuera de `UserRepository` durante la auditoría.)
- (Pendiente de implementación: decidir si el smoke manual se ejecuta en emulador Android o dispositivo físico (CA-10).)