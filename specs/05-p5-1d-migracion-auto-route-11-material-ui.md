# SPEC 05 (P5-1d) — Migración `auto_route` 10 → 11 (`material_ui`)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`), SPEC 05 (P5-1c migración Riverpod 3)
> **Date:** 2026-11-29
> **Objective:** Subir `auto_route` de `^10.3.0` a `^11.2.0` (runtime) y `auto_route_generator` de `^10.3.1` a `^10.6.0`, adaptando la app a los cambios de ruptura de la línea 11.x (material_ui/cupertino_ui, `redirectUntil` void, APIs nombradas eliminadas) y regenerando `app_routes.gr.dart`, dejando `fvm flutter analyze --fatal-infos` y `fvm flutter test` en verde sin romper contratos con el backend.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales, beneficio (API soportada, migración a `material_ui` alineada con P5-1b) y riesgo de regresión.

### 0.1 Hechos verificados en el entorno (2026-11-29)

| Hecho | Resultado |
|---|---|
| `auto_route` instalado | `10.3.0` (pubspec `^10.3.0`) |
| `auto_route_generator` instalado | `10.3.1` (pubspec `^10.3.1`) |
| `auto_route` última en pub.dev | `11.2.0` (publicada 2026-09-21; depende de `material_ui`/`cupertino_ui`) |
| `auto_route_generator` última en pub.dev | `10.6.0` (depende de `auto_route ^11.1.0`) |
| Archivos en `lib/` que importan `package:auto_route/auto_route.dart` | 87 |
| Archivos en `test/` que importan `package:auto_route/auto_route.dart` | 0 |
| Vistas anotadas con `@RoutePage()` | 73 |
| Clases de ruta generadas en `app_routes.gr.dart` | 107 |
| Uso de APIs nombradas eliminadas (`pushNamed`, `replaceNamed`, `navigateNamed`, `navigateNamedTo`, `popForced`) | 0 ocurrencias (no afecta) |
| Uso de `redirectUntil` con `await` | 2 ocurrencias en `_auth_middleware.dart` (líneas 21 y 25) |
| Vistas/componentes que usan `fm.GlobalKey<fm.ScaffoldState>` (`scaffoldKey`) | 12 vistas + `CustomAppBar` (13 archivos) |
| `material_ui` exporta `ScaffoldState`/`GlobalKey` | Sí (verificado en `material_ui-1.11.1/lib/src/scaffold.dart`) |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 515 (1 skipped documentado) |
| Experimento de migración (bump + regeneración) | `analyze --fatal-infos` 0 issues; `test` 515/515 verdes |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `auto_route` (runtime) | `^10.3.0` | `^11.2.0` | Obligatoria (este spec) | Medio | Alto | 1-2 días | Bump + lockfile |
| `auto_route_generator` | `^10.3.1` | `^10.6.0` | Obligatoria (este spec) | Medio | Alto | incluido | Bump + regeneración |
| `redirectUntil` (return type) | `Future<T?>` (10.x) | `void` (11.x) | Obligatoria | Bajo | Bajo | 0.25 d | Quitar `await` en `_auth_middleware.dart` |
| `AutoRouteGuard.redirect` → `redirectUntil` | ya usa `redirectUntil` | sin cambio | No aplica | — | — | — | Sin cambios (verificado) |
| APIs nombradas eliminadas (`pushNamed`, etc.) | no usadas | no usadas | No aplica | — | — | — | Sin cambios (verificado, 0 ocurrencias) |
| `PageInfo.emptyShell` / shells | sin cambio | sin cambio | Sin cambio | — | — | — | Sin cambios |
| `scaffoldKey` (`GlobalKey<ScaffoldState>`) | `flutter/material` (`fm`) | `material_ui` | Obligatoria | Medio | Medio | 0.5-1 d | Migrar 12 vistas + `CustomAppBar` |
| `.gr.dart` generado | v10 | v11 (`material_ui`) | Obligatoria | Bajo | Alto | incluido | `build_runner` + commit |
| Tipos `fm.DropdownMenuItem` / `fm.SnackBarAction/Behavior` | `flutter/material` | sin cambio | Fuera de alcance | — | — | — | Se mantienen (compilan) |
| Otros majors (infinite_scroll, etc.) | sin cambio | sin cambio | Fuera de alcance | — | — | — | Specs P5-1e…P5-1q |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `auto_route ^10.3.0` mientras la línea soportada es `11.2.0`. La 11.x migra a `material_ui`/`cupertino_ui`, cambia el tipo de retorno de `redirectUntil` (`void`), elimina APIs nombradas deprecadas y el generador (10.6.0) emite tipos contra `material_ui`. Mantenerse en 10.x acumula deuda y bloquea la coherencia con P5-1b (app migrada a `material_ui`).
- **Motivación:** Cumplir P5-1d del plan de acción y preparar el terreno para los majors diferidos (P5-1e…P5-1q) sin romper el quality gate ni los contratos con el backend.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml` (`auto_route: ^10.3.0` → `^11.2.0`; `auto_route_generator: ^10.3.1` → `^10.6.0`) y regeneración de `pubspec.lock`.
  2. Eliminar los dos `await` sobre `resolver.redirectUntil(...)` en `_auth_middleware.dart` (ahora `void`).
  3. Migrar el tipo de `scaffoldKey` de `flutter/material` (`fm.GlobalKey<fm.ScaffoldState>`) a `material_ui` (`GlobalKey<ScaffoldState>`) en las 12 vistas afectadas y en `CustomAppBar`.
  4. Regenerar `lib/app/routes/app_routes.gr.dart` con `build_runner` y commitearlo.
  5. Verificar `fvm flutter analyze --fatal-infos` (0 issues) y `fvm flutter test` (verdes).
  6. Actualizar `.analisis/plan_accion.md` (marcar P5-1d implementado) y `docs/dependency-overrides.md` (verificación).
- **Alcance (OUT):** migración de otros majors (P5-1e…P5-1q); migración de `fm.DropdownMenuItem`/`fm.SnackBarAction/Behavior` (fuera de alcance); widget/provider tests nuevos (P5-2); cobertura por módulo (P5-3); crash reporting (P5-4); documentación de arquitectura (P5-5); backend Laravel/PHP.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `auto_route: ^11.2.0` y `auto_route_generator: ^10.6.0`.
- Objetivo 2: `pubspec.lock` regenerado y commiteado; `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 3: `_auth_middleware.dart` sin `await` sobre `redirectUntil` (0 issues `await_only_futures`/`use_of_void_result`).
- Objetivo 4: 0 archivos con `fm.GlobalKey<fm.ScaffoldState>` en las vistas/componentes afectados (migrados a `material_ui`).
- Objetivo 5: `app_routes.gr.dart` regenerado contra `material_ui` (import `package:material_ui/material_ui.dart` como `_i73`, sin `flutter/material`).
- Objetivo 6: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 7: `fvm flutter test` → todos en verde (baseline 515, 1 skipped documentado).
- Objetivo 8: CI verde con el nuevo lockfile.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencias y regeneración de lockfile | Dependencia actualizada y reproducible |
| Desarrollador | Quita `await` sobre `redirectUntil` | Compilación sin errores de `void` |
| Desarrollador | Migra `scaffoldKey` a `material_ui` | Tipos alineados con el generador v11 |
| Desarrollador | Regenera `app_routes.gr.dart` con `build_runner` | Código generado actualizado |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual en dispositivo/emulador | Flujos de navegación (auth guard, bottom nav, drawers) sin regresión |

## 4. Requisitos funcionales

### 4.1 Bump de dependencias

- RF-1: Cambiar `pubspec.yaml` `auto_route: ^10.3.0` → `^11.2.0`.
- RF-2: Cambiar `pubspec.yaml` `auto_route_generator: ^10.3.1` → `^10.6.0`.
- RF-3: Ejecutar `fvm flutter pub get` y commitear el `pubspec.lock` resultante.
- RF-4: Verificar `fvm flutter pub get --enforce-lockfile` exitoso.

### 4.2 `AuthGuard` (`redirectUntil` void)

- RF-5: En `lib/app/middlewares/_auth_middleware.dart`, eliminar `await` en las líneas 21 y 25 (`LanguageRoute()` y `OnboardRoute()`), manteniendo el `return;` posterior.
- RF-6: Mantener el resto de llamadas a `redirectUntil` (ya sin `await`) sin cambios.
- RF-7: No usar `AutoRouteGuard.redirect` (renombrado a `redirectUntil` en 11.x); verificar que no queden referencias a `.redirect(`.

### 4.3 Migración de `scaffoldKey` a `material_ui`

- RF-8: En las 12 vistas afectadas, reemplazar `fm.GlobalKey<fm.ScaffoldState>` por `GlobalKey<ScaffoldState>` (de `material_ui`) y eliminar el import `package:flutter/material.dart as fm` cuando quede sin uso.
- RF-9: Vistas afectadas:
  - `lib/app/pages/landlord/landlord_application/landlord_application_list/landlord_application_list_view.dart`
  - `lib/app/pages/landlord/landlord_bottom_nav/landlord_bottom_nav_view.dart`
  - `lib/app/pages/landlord/landlord_home/landlord_home_view.dart`
  - `lib/app/pages/landlord/landlord_maintenance/landlord_maintenance_list/landlord_maintenance_list_view.dart`
  - `lib/app/pages/landlord/landlord_property/landlord_property_list/landlord_property_list_view.dart`
  - `lib/app/pages/landlord/landlord_settings/landlord_settings_view.dart`
  - `lib/app/pages/tenant/maintenance/tenant_maintenance_list/tenant_maintenance_list_view.dart`
  - `lib/app/pages/tenant/tenant_bottom_nav/tenant_bottom_nav_view.dart`
  - `lib/app/pages/tenant/tenant_home/tenant_home_view.dart`
  - `lib/app/pages/tenant/tenant_my_rent/tenant_my_rent_list/tenant_my_rent_list_view.dart`
  - `lib/app/pages/tenant/tenant_settings/tenant_settings_view.dart`
  - `lib/app/pages/tenant/tenant_wishlist/tenant_wishlist_view.dart`
- RF-10: En `lib/app/widgets/scaffold_wrappers/_scaffold_wrappers.dart`, cambiar `fm.GlobalKey<fm.ScaffoldState>? scaffoldKey` (en `CustomAppBar`) a `GlobalKey<ScaffoldState>? scaffoldKey` y eliminar el import `fm` si queda sin uso.
- RF-11: Verificar que `material_ui` esté importado en cada archivo modificado (ya lo está en todos ellos).

### 4.4 Regeneración del código generado

- RF-12: Ejecutar `fvm dart run build_runner build` (o `build --delete-conflicting-outputs` si aplica) para regenerar `lib/app/routes/app_routes.gr.dart`.
- RF-13: Verificar que el archivo generado importe `package:material_ui/material_ui.dart` (como `_i73`) y no `package:flutter/material.dart` para `GlobalKey`/`ScaffoldState`.
- RF-14: Commitear `app_routes.gr.dart` regenerado.

### 4.5 Verificación de APIs eliminadas

- RF-15: Verificar con `grep` que no existan referencias a `pushNamed`, `replaceNamed`, `navigateNamed`, `navigateNamedTo` ni `popForced` en `lib/` (0 ocurrencias; ya verificado).
- RF-16: Verificar que no existan referencias a `AutoRouteGuard.redirect(` (método renombrado) en `lib/`.

### 4.6 Documentación

- RF-17: Actualizar `.analisis/plan_accion.md` marcando P5-1d como implementado y registrando los criterios de aceptación.
- RF-18: Actualizar `docs/dependency-overrides.md` verificando que el bump no introduce nuevos overrides.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): no se cambian contratos con el backend; no se añaden dependencias nuevas más allá del bump.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` → 0 issues; `fvm flutter test` en verde.
- RNF-3 (reproducibilidad): `fvm flutter pub get --enforce-lockfile` exitoso.
- RNF-4 (alcance): no se migran otros majors ni se toca código de negocio; no se migran `fm.DropdownMenuItem`/`fm.SnackBarAction/Behavior`.
- RNF-5 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-6 (regresión): smoke manual en dispositivo/emulador de flujos críticos (login/guard, bottom nav, drawers, navegación entre páginas) para detectar regresiones por el cambio de generador.

## 6. Flujos principales

### Flujo 1: Bump de dependencias

1. Editar `pubspec.yaml` → `auto_route: ^11.2.0` y `auto_route_generator: ^10.6.0`.
2. `fvm flutter pub get`.
3. Verificar `fvm flutter pub get --enforce-lockfile`.
4. Commitear `pubspec.lock`.

### Flujo 2: `AuthGuard` (void)

1. En `_auth_middleware.dart`, quitar `await` en las dos llamadas a `redirectUntil` (Language/Onboard).
2. `fvm flutter analyze --fatal-infos` → sin `await_only_futures`/`use_of_void_result`.

### Flujo 3: Migración de `scaffoldKey`

1. En las 12 vistas afectadas, reemplazar `fm.GlobalKey<fm.ScaffoldState>` por `GlobalKey<ScaffoldState>` (material_ui).
2. Eliminar el import `package:flutter/material.dart as fm` donde quede sin uso.
3. En `CustomAppBar`, aplicar el mismo cambio.
4. `fvm flutter analyze --fatal-infos` → sin errores de `argument_type_not_assignable`.

### Flujo 4: Regeneración del `.gr.dart`

1. `fvm dart run build_runner build`.
2. Verificar que `app_routes.gr.dart` importe `material_ui` (y no `flutter/material`) para `GlobalKey`/`ScaffoldState`.
3. Commitear el archivo generado.

### Flujo 5: Verificación de APIs eliminadas

1. `grep -rn "pushNamed\|replaceNamed\|navigateNamed\|navigateNamedTo\|popForced" lib/` → 0.
2. `grep -rn "AutoRouteGuard.*\.redirect(" lib/` → 0.

### Flujo 6: Validación final

1. `fvm flutter analyze --fatal-infos` → 0.
2. `fvm flutter test` → todos en verde.
3. `fvm flutter pub get --enforce-lockfile` → exitoso.
4. Smoke manual en dispositivo/emulador (flujos críticos).

## 7. Flujos alternativos / casos de error

- Si `build_runner` falla por caché → usar `fvm dart run build_runner clean` y regenerar.
- Si aparecen nuevos errores de tipo en vistas no listadas → migrarlas a `material_ui` y documentar en §13.
- Si algún caller de `CustomAppBar` pasa un `GlobalKey<ScaffoldState>` de `flutter/material` → migrar ese caller a `material_ui` (no mantener el tipo de `flutter`).
- Si un test rompe por cambio de tipo → actualizar el test al tipo de `material_ui` (no debilitar aserciones).
- Si el lockfile regenerado introduce un bump mayor no deseado → fijar la versión en `pubspec.yaml` y regenerar; documentar en §13.
- Si la migración rompe el build release → revertir el PR y diferir; no mergear con CI rojo.

## 8. Modelo de datos / contratos

### Archivos modificados

- `pubspec.yaml` — `auto_route: ^10.3.0` → `^11.2.0`; `auto_route_generator: ^10.3.1` → `^10.6.0`.
- `pubspec.lock` — regenerado.
- `lib/app/middlewares/_auth_middleware.dart` — eliminación de 2 `await` sobre `redirectUntil`.
- 12 vistas (listadas en RF-9) — migración de `scaffoldKey` a `material_ui`.
- `lib/app/widgets/scaffold_wrappers/_scaffold_wrappers.dart` — `CustomAppBar.scaffoldKey` migrado a `material_ui`.
- `lib/app/routes/app_routes.gr.dart` — regenerado contra `material_ui`.
- `.analisis/plan_accion.md` — marcar P5-1d implementado.
- `docs/dependency-overrides.md` — verificación.

### Archivos nuevos

- Ninguno de código de aplicación.

### Clases/interfaces

- Sin cambios de interfaces de repositorios ni modelos de dominio.
- `AutoRouteGuard`/`NavigationResolver` se consumen con la nueva firma (`redirectUntil` retorna `void`).

## 9. Criterios de aceptación

- [x] CA-1: `pubspec.yaml` contiene `auto_route: ^11.2.0`.
- [x] CA-2: `pubspec.yaml` contiene `auto_route_generator: ^10.6.0`.
- [x] CA-3: `pubspec.lock` regenerado; `fvm flutter pub get --enforce-lockfile` exitoso.
- [x] CA-4: `_auth_middleware.dart` sin `await` sobre `redirectUntil` (0 issues `await_only_futures`/`use_of_void_result`).
- [x] CA-5: 0 archivos con `fm.GlobalKey<fm.ScaffoldState>` en las 12 vistas + `CustomAppBar`.
- [x] CA-6: `app_routes.gr.dart` regenerado; importa `package:material_ui/material_ui.dart` (y no `flutter/material`) para `GlobalKey`/`ScaffoldState`.
- [x] CA-7: `grep -rn "pushNamed\|replaceNamed\|navigateNamed\|navigateNamedTo\|popForced" lib/` devuelve 0 resultados.
- [x] CA-8: `fvm flutter analyze --fatal-infos` → 0 issues.
- [x] CA-9: `fvm flutter test` → todos en verde (515, 1 skipped documentado).
- [ ] CA-10: CI verde con el nuevo lockfile. (pendiente de ejecución en GitHub)
- [ ] CA-11: Smoke manual en dispositivo/emulador de flujos críticos sin regresión de navegación. (pendiente manual)
- [x] CA-12: No se introdujeron majors de otras dependencias ni cambios de contratos con backend.

## 10. Fuera de alcance

- Migración de otros majors (P5-1e…P5-1q).
- Migración de `fm.DropdownMenuItem`/`fm.SnackBarAction`/`fm.SnackBarBehavior` a `material_ui` (compilan, no requeridos por auto_route v11).
- Widget/provider tests nuevos (P5-2) y cobertura por módulo (P5-3).
- Crash reporting (P5-4) y documentación de arquitectura (P5-5).
- Backend Laravel/PHP/Redis/MySQL.

## 11. Riesgos y dependencias

- **Riesgo:** El generador v11 emite tipos contra `material_ui`; cualquier vista que mantenga `flutter/material` para `scaffoldKey` deja de compilar. Mitigación: migrar las 12 vistas + `CustomAppBar` (RF-8…RF-10) y verificar con `analyze`.
- **Riesgo:** `redirectUntil` ahora es `void`; mantener `await` rompe la compilación. Mitigación: RF-5 y verificación con `analyze`.
- **Riesgo:** El lockfile regenerado puede introducir bumps transitivos no deseados → fijar versiones y documentar.
- **Riesgo:** El smoke manual puede detectar regresiones visuales/funcionales en bottom nav/drawers; mitigación: CA-11.
- **Dependencia:** P5-1b cerrado (SDK 3.50.1/Dart 3.14.0, `material_ui`) — prerequisito.
- **Dependencia:** P5-1c cerrado (Riverpod 3.5.0) — prerequisito.
- **Dependencia:** Fase 0-4 cerradas (CI, analyze 0, tests verdes) — baseline para medir regresiones.
- **Dependencia de seguimiento:** P5-1e…P5-1q consumen este spec como baseline de `auto_route` 11.2.0.

## 12. Plan de implementación (alto nivel)

- Fase 1: Bump de dependencias (RF-1…RF-4) + regeneración de lockfile.
- Fase 2: `AuthGuard` void (RF-5…RF-7).
- Fase 3: Migración de `scaffoldKey` a `material_ui` (RF-8…RF-11).
- Fase 4: Regeneración del `.gr.dart` (RF-12…RF-14).
- Fase 5: Verificación de APIs eliminadas (RF-15…RF-16) + documentación (RF-17…RF-18).
- Fase 6: Validación final (`analyze --fatal-infos`, `test`, `--enforce-lockfile`, smoke manual).

## 13. Preguntas abiertas

- (Resueltas en grill-me: versión objetivo `auto_route ^11.2.0` / `auto_route_generator ^10.6.0`; migración de `scaffoldKey` a `material_ui` en 12 vistas + `CustomAppBar`; eliminación de `await` sobre `redirectUntil`; regeneración y commit del `.gr.dart`; alcance acotado (no migrar `fm.DropdownMenuItem`/`fm.SnackBar*`); documentación de plan/overrides; un PR con commits por etapa; smoke manual no bloqueante.)
- (Pendiente de implementación: confirmar si alguna vista adicional usa `scaffoldKey` con tipo de `flutter/material` fuera de las 12 listadas — verificar con `grep 'fm.GlobalKey<fm.ScaffoldState>'`.)
- (Pendiente de implementación: decidir si el smoke manual se ejecuta en emulador Android o dispositivo físico (CA-11).)
- (Pendiente de implementación: verificar que `docs/dependency-overrides.md` no requiera cambios tras el bump.)