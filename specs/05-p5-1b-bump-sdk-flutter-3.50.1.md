# SPEC 05 (P5-1b) — Bump SDK Flutter 3.35.0 → 3.50.1 + Dart 3.9 → 3.14 + migración a `material_ui`

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades)
> **Date:** 2026-11-29
> **Objective:** Subir el SDK Flutter a 3.50.1 (Dart 3.14.0), migrar la app de `package:flutter/material.dart` a `package:material_ui/material_ui.dart` (paquete standalone oficial), resolver las fronteras de tipo con dependencias legacy, migrar localizaciones, aplicar `MaterialUiCompatibilityBridge` y dejar `fvm flutter analyze --fatal-infos` y `fvm flutter test` en verde, sin romper contratos con el backend.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se propone el bump solo porque exista una versión más nueva. Se verificó compatibilidad con el árbol actual de dependencias, breaking changes reales (deprecación de `material.dart` → `material_ui`), beneficio (API soportada, Material 3 Expressive disponible) y riesgo de regresión (170 archivos + 12 archivos con errores de tipo en fronteras).

### 0.1 Hechos verificados en el entorno (2026-11-29)

| Hecho | Resultado |
|---|---|
| Flutter 3.50.1 / Dart 3.14.0 instalables con FVM | Sí (instalado en `~/.fvm/versions/3.50.1`) |
| `fvm flutter analyze --fatal-infos` con SDK 3.50.1 sin migrar imports | 173 `deprecated_member_use` (infos) por `package:flutter/material.dart`, + 4 warnings, 0 errores |
| Archivos que importan `package:flutter/material.dart` | 170 (lib + test) |
| `dart fix --apply --code=migrate_design_widgets` | Propone 170 fixes en 170 archivos + 1 `missing_dependency` en `pubspec.yaml` |
| Análisis tras fix automático | 31 errores, 3 warnings, 2 infos (ver §0.2) |
| `material_ui` en pub.dev | v1.11.1 (flutter.dev, publicado 2026-11-16); deps: collection, cupertino_ui, flutter, flutter_localizations, intl, material_color_utilities, vector_math |
| `cupertino_ui` | No se importa en el proyecto (0 archivos); viene transitivo vía `material_ui` |
| `GlobalMaterialLocalizations` | Usado en `lib/main.dart:132` (`GlobalMaterialLocalizations.delegates`) → import ambiguo post-migración |
| Imports de `package:flutter/cupertino.dart` | 0 |
| `scribbleEnabled` / `toolbarOptions` (deprecaciones no cubiertas por el fix) | `_phone_form_field.dart:59,78` (2 infos) |

### 0.2 Errores residuales tras el fix automático (a resolver manualmente)

| Código | Cantidad | Archivos afectados | Causa |
|---|---|---|---|
| `argument_type_not_assignable` | 26 | `_app_theme.dart`, `_shared_widgets.dart`, `_dialogs.dart`, `_acnoo_date_filter_dropdown.dart`, `_custom_dropdown.dart`, `_paginated_dropdown_search_field.dart`, `_search_field.dart`, `_common_dropdowns.dart`, `landlord_bottom_nav_view.dart`, `tenant_bottom_nav_view.dart`, `_mortgage_calculator.dart`, `lib/main.dart` | Tipos de `flutter` (InputDecoration, InputBorder, DropdownMenuItem, SnackBarBehavior) en call sites que ahora esperan tipos de `material_ui` (o viceversa) |
| `ambiguous_import` | 1 | `lib/main.dart` | `GlobalMaterialLocalizations` definido en `flutter_localizations` y `material_ui` |
| `list_element_type_not_assignable` | 1 | `_acnoo_date_filter_dropdown.dart` | Lista de `DropdownMenuItem` de `flutter` pasada donde se espera la de `material_ui` |
| `return_of_invalid_type` | 1 | `_src`/tema | Devolución de tipo `flutter` donde se espera `material_ui` |
| `return_of_invalid_type_from_closure` | 2 | `_dialogs.dart`, `_search_field.dart` | Closures que devuelven tipos de `flutter` |

Archivos del proyecto con errores (12): `_app_theme.dart`, `_mortgage_calculator.dart`, `_shared_widgets.dart`, `landlord_bottom_nav_view.dart`, `_common_dropdowns.dart`, `tenant_bottom_nav_view.dart`, `_acnoo_date_filter_dropdown.dart`, `_custom_dropdown.dart`, `_dialogs.dart`, `_paginated_dropdown_search_field.dart`, `_search_field.dart`, `lib/main.dart`.

### 0.3 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| Flutter SDK | 3.35.0 | 3.50.1 | Obligatoria (este spec) | Alto | Alto | 2-4 semanas | Bump `.fvmrc` + CI |
| Dart SDK | 3.9.0 | 3.14.0 | Obligatoria (incluida) | Alto | Alto | incluido | Bump `environment.sdk` |
| `package:flutter/material.dart` (imports) | 170 archivos | `package:material_ui/material_ui.dart` | Obligatoria | Alto | Alto | 1-2 días (automático) | `dart fix --apply --code=migrate_design_widgets` |
| `material_ui` (dependencia) | ausente | `^1.11.1` | Obligatoria | Medio | Alto | 0.25 d | Añadir a `pubspec.yaml` (pin, no `any`) |
| `GlobalMaterialLocalizations` | `flutter_localizations` | `material_ui` | Obligatoria | Medio | Medio | 0.5 d | Quitar import ambiguo, usar el de `material_ui` |
| `MaterialUiCompatibilityBridge` | ausente | en `MaterialApp.builder` | Recomendada | Bajo | Medio (red de seguridad para legacy) | 0.5 d | Envolver la app |
| Tipos en fronteras (InputDecoration, InputBorder, DropdownMenuItem, SnackBarBehavior) | `flutter` | `material_ui` | Obligatoria | Medio | Medio | 1-2 días | Alinear call sites en 12 archivos |
| `scribbleEnabled` / `toolbarOptions` | deprecados | `stylusHandwritingEnabled` / `contextMenuBuilder` | Obligatoria (para `--fatal-infos`) | Bajo | Bajo | 0.25 d | Fix en `_phone_form_field.dart` |
| Warnings `unawaited_return_in_try_block` (×3) + `unused_catch_stack` (×1) | presentes | corregidos | Obligatoria | Bajo | Bajo | 0.25 d | Añadir `await` / usar stack trace |
| `cupertino_ui` | no usado | no se añade directamente | No recomendada (aquí) | — | — | — | Viene transitivo vía `material_ui`; sin imports cupertino en el proyecto |
| Otros majors (Riverpod, auto_route, infinite_scroll, etc.) | sin cambio | sin cambio | Fuera de alcance | — | — | — | Specs P5-1c…P5-1q |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a Flutter 3.35.0/Dart 3.9.0 mientras el SDK soportado avanza (3.50.1/Dart 3.14.0). A partir de 3.47, `package:flutter/material.dart` está deprecado a favor de `package:material_ui/material_ui.dart`, y la CI corre con `--fatal-infos`, por lo que cada import de `material.dart` es un issue bloqueante. Mantenerse en `material.dart` acumula deuda y bloquea futuras migraciones (Material 3 Expressive, etc.).
- **Motivación:** Cumplir P5-1b del plan de acción: "Bump SDK Flutter 3.35.0 → 3.50.1 + Dart 3.9 → 3.14" incluyendo la migración a `material_ui` standalone, y preparar el terreno para los majors diferidos (P5-1c…P5-1q) sin romper el quality gate.
- **Alcance (IN):**
  1. Bump de `.fvmrc` (3.35.0 → 3.50.1) y `environment.sdk` (`^3.9.0` → `^3.14.0`).
  2. Añadir `material_ui: ^1.11.1` a `pubspec.yaml`.
  3. Migrar los 170 imports `package:flutter/material.dart` → `package:material_ui/material_ui.dart` mediante `dart fix --apply --code=migrate_design_widgets`.
  4. Regenerar `pubspec.lock` (SDKs + `material_ui` + transitivos) y commitearlo.
  5. Migrar localizaciones: usar `GlobalMaterialLocalizations.delegates` de `material_ui`; eliminar el import ambiguo de `flutter_localizations` (o acotarlo).
  6. Aplicar `MaterialUiCompatibilityBridge` en `MaterialApp.builder` como red de seguridad para dependencias legacy.
  7. Alinear los tipos de las fronteras (InputDecoration, InputBorder, DropdownMenuItem, SnackBarBehavior) a `material_ui` en los 12 archivos afectados.
  8. Corregir las 2 deprecaciones restantes (`scribbleEnabled`, `toolbarOptions`) y los 4 warnings para dejar `--fatal-infos` en 0.
  9. Ajustar CI (FVM antes de `pub get`, lockfile regenerado).
  10. Actualizar `docs/dependency-overrides.md` (si aplica) y el plan de acción.
- **Alcance (OUT):** migración de majors de dependencias (Riverpod, auto_route, infinite_scroll, etc. — P5-1c…P5-1q); backend Laravel/PHP; widget/provider tests nuevos (P5-2); cobertura por módulo (P5-3); crash reporting (P5-4); documentación de arquitectura (P5-5).

## 2. Objetivos

- Objetivo 1: `.fvmrc` y `environment.sdk` actualizados a 3.50.1 / `^3.14.0`.
- Objetivo 2: `material_ui: ^1.11.1` en `pubspec.yaml` (no `any`).
- Objetivo 3: 0 imports de `package:flutter/material.dart` en `lib/` y `test/` (todos migrados a `material_ui`).
- Objetivo 4: `pubspec.lock` regenerado y commiteado; `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 5: `lib/main.dart` sin import ambiguo; localizaciones funcionales.
- Objetivo 6: `MaterialUiCompatibilityBridge` aplicado en `MaterialApp.builder`.
- Objetivo 7: 0 errores de tipo en las 12 fronteras (InputDecoration, InputBorder, DropdownMenuItem, SnackBarBehavior).
- Objetivo 8: 0 infos y 0 warnings relevantes; `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 9: `fvm flutter test` → todos en verde (baseline 454+).
- Objetivo 10: CI (`.github/workflows/ci.yml`) verde con el nuevo SDK y lockfile.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Ejecuta `dart fix --apply --code=migrate_design_widgets` | 170 imports migrados + dependencia añadida |
| Desarrollador | Ajusta `pubspec.yaml` (pin `^1.11.1`) y regenera lockfile | Dependencia pinneada y reproducible |
| Desarrollador | Corrige fronteras de tipo y localizaciones | `analyze` en 0 |
| CI | `flutter pub get --enforce-lockfile` + `fvm flutter analyze --fatal-infos` + `flutter test` | Gate verde |
| QA | Smoke en dispositivo/emulador | Flujos críticos sin regresión visual/funcional tras el cambio de paquete de UI |
| Mantenedor | Consulta el spec | Hoja de ruta del bump y migración |

## 4. Requisitos funcionales

### 4.1 Bump de SDK

- RF-1: Cambiar `.fvmrc` `"flutter": "3.35.0"` → `"3.50.1"`.
- RF-2: Cambiar `pubspec.yaml` `environment.sdk` de `^3.9.0` a `^3.14.0`.
- RF-3: Verificar que `fvm flutter --version` reporta Flutter 3.50.1 / Dart 3.14.0 en el proyecto tras `fvm use 3.50.1`.

### 4.2 Dependencia `material_ui`

- RF-4: Añadir `material_ui: ^1.11.1` al bloque `dependencies` de `pubspec.yaml` (reemplazar el `material_ui: any` que añade `dart fix`).
- RF-5: No añadir `cupertino_ui` directamente (viene transitivo).
- RF-6: Ejecutar `fvm flutter pub get` y verificar 0 errores de resolución.

### 4.3 Migración de imports (automática)

- RF-7: Ejecutar `fvm dart fix --apply --code=migrate_design_widgets` en la raíz del proyecto.
- RF-8: Verificar que los 170 archivos de `lib/` y `test/` que importaban `package:flutter/material.dart` ahora importan `package:material_ui/material_ui.dart`.
- RF-9: Eliminar el import duplicado de `package:material_ui/material_ui.dart` en `lib/main.dart` (generado por el fix).
- RF-10: No dejar ningún import de `package:flutter/material.dart` en `lib/` ni `test/` (excepto los excluidos por `analysis_options.yaml`).

### 4.4 Regeneración de lockfile

- RF-11: Ejecutar `fvm flutter pub get` tras RF-4 y RF-7; commitear el `pubspec.lock` resultante.
- RF-12: Verificar `fvm flutter pub get --enforce-lockfile` exitoso (0 diferencias).

### 4.5 Localizaciones

- RF-13: En `lib/main.dart`, usar `GlobalMaterialLocalizations.delegates` provisto por `material_ui` (import ya presente tras RF-7).
- RF-14: Eliminar el import de `package:flutter_localizations/flutter_localizations.dart` si ningún otro archivo lo requiere; en caso contrario, acotarlo con `hide GlobalMaterialLocalizations` (verificar con `grep`).
- RF-15: Resolver el `ambiguous_import` de `GlobalMaterialLocalizations` (RF-13/RF-14).

### 4.6 Bridge para dependencias legacy

- RF-16: Envolver la app en `MaterialUiCompatibilityBridge` dentro de `MaterialApp.builder` (o `MaterialApp.router.builder`), importando desde `package:material_ui/material_ui.dart`.
- RF-17: Verificar que los widgets de terceros (`fdevs_fitkit`, `auto_route`, etc.) siguen renderizando sin error de resolución de `ThemeData`/`MaterialLocalizations`.

### 4.7 Alineación de tipos en fronteras

- RF-18: En los 12 archivos afectados, cambiar los tipos de `flutter` (`InputDecoration`, `InputBorder`, `DropdownMenuItem`, `SnackBarBehavior`) a sus equivalentes de `material_ui` en los call sites que cruzan la frontera.
- RF-19: Archivos objetivo: `_app_theme.dart`, `_mortgage_calculator.dart`, `_shared_widgets.dart`, `landlord_bottom_nav_view.dart`, `_common_dropdowns.dart`, `tenant_bottom_nav_view.dart`, `_acnoo_date_filter_dropdown.dart`, `_custom_dropdown.dart`, `_dialogs.dart`, `_paginated_dropdown_search_field.dart`, `_search_field.dart`, `lib/main.dart`.
- RF-20: Verificar que no queden `argument_type_not_assignable`, `list_element_type_not_assignable`, `return_of_invalid_type` ni `return_of_invalid_type_from_closure` tras la alineación.

### 4.8 Limpieza de deprecaciones y warnings restantes

- RF-21: En `_phone_form_field.dart`, reemplazar `scribbleEnabled` por `stylusHandwritingEnabled` y `toolbarOptions` por `contextMenuBuilder`.
- RF-22: Añadir `await` en los 3 retornos de `Future` dentro de bloques `try` (`language_view.dart:95`, `landlord_manage_property_view.dart:232`, `tenant_property_details_view.dart:270`).
- RF-23: En `_api_http_client.dart:69`, usar o eliminar la variable de stack trace `_`.

### 4.9 CI

- RF-24: Reordenar `.github/workflows/ci.yml` para que FVM esté disponible antes de `flutter pub get --enforce-lockfile` (instalar/activar FVM en un step previo, o confiar en `subosito/flutter-action` con la versión de `.fvmrc`).
- RF-25: Mantener el step de verificación de versión de Flutter vs `.fvmrc`.
- RF-26: Mantener `--enforce-lockfile` en el step de `pub get`.

### 4.10 Documentación

- RF-27: Actualizar `.analisis/plan_accion.md` marcando P5-1b como implementado (cuando se cierre) y registrando los criterios de aceptación.
- RF-28: Actualizar `docs/dependency-overrides.md` si el bump afecta overrides (no se esperan cambios; documentar la verificación).

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): no se cambian contratos con el backend; no se añaden dependencias nuevas más allá de `material_ui` (y su transitivo `cupertino_ui`).
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` → 0 issues; `fvm flutter test` en verde.
- RNF-3 (reproducibilidad): `fvm flutter pub get --enforce-lockfile` exitoso.
- RNF-4 (alcance): no se migran otros majors (Riverpod, auto_route, infinite_scroll, etc.); no se toca código de negocio.
- RNF-5 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-6 (regresión visual): smoke manual en dispositivo/emulador de los flujos críticos (landlord: crear propiedad, invitar renta; tenant: búsqueda, pago) para detectar cambios de renderizado por el cambio de paquete.

## 6. Flujos principales

### Flujo 1: Bump de SDK

1. Editar `.fvmrc` → `3.50.1`.
2. Editar `pubspec.yaml` → `environment.sdk: ^3.14.0`.
3. `fvm use 3.50.1` (o verificar que FVM resuelve la versión instalada).
4. `fvm flutter --version` → confirmar 3.50.1 / 3.14.0.

### Flujo 2: Añadir `material_ui`

1. Editar `pubspec.yaml` → `material_ui: ^1.11.1`.
2. `fvm flutter pub get` → verificar 0 errores.

### Flujo 3: Migración automática de imports

1. `fvm dart fix --apply --code=migrate_design_widgets`.
2. Verificar 170 archivos migrados.
3. Eliminar import duplicado en `lib/main.dart`.
4. `grep -r "package:flutter/material.dart" lib test` → 0 resultados.

### Flujo 4: Regeneración de lockfile

1. `fvm flutter pub get`.
2. Revisar `git diff pubspec.lock` (SDKs + `material_ui` + transitivos).
3. `fvm flutter pub get --enforce-lockfile` → exitoso.
4. Commitear `pubspec.lock`.

### Flujo 5: Localizaciones

1. En `lib/main.dart`, confirmar que `GlobalMaterialLocalizations.delegates` viene de `material_ui`.
2. Eliminar/ocultar el import de `flutter_localizations` (verificar con `grep` que ningún otro archivo lo usa).
3. `fvm flutter analyze --fatal-infos` → sin `ambiguous_import`.

### Flujo 6: Bridge legacy

1. En `lib/main.dart`, envolver en `MaterialUiCompatibilityBridge` dentro de `MaterialApp.builder`/`MaterialApp.router.builder`.
2. `fvm flutter analyze --fatal-infos` + smoke de renderizado.

### Flujo 7: Alineación de tipos en fronteras

1. En cada uno de los 12 archivos, cambiar tipos `flutter` → `material_ui` (InputDecoration, InputBorder, DropdownMenuItem, SnackBarBehavior).
2. `fvm flutter analyze --fatal-infos` → 0 errores de tipo.

### Flujo 8: Limpieza de deprecaciones y warnings

1. `_phone_form_field.dart`: `scribbleEnabled` → `stylusHandwritingEnabled`, `toolbarOptions` → `contextMenuBuilder`.
2. Añadir `await` en los 3 retornos de `Future` en bloques `try`.
3. `_api_http_client.dart`: usar o eliminar la variable de stack trace.
4. `fvm flutter analyze --fatal-infos` → 0 issues.

### Flujo 9: Ajuste de CI

1. Editar `.github/workflows/ci.yml` (FVM antes de `pub get`).
2. Push y verificar gate verde en PR de prueba.

### Flujo 10: Validación final

1. `fvm flutter analyze --fatal-infos` → 0.
2. `fvm flutter test` → todos en verde.
3. `fvm flutter pub get --enforce-lockfile` → exitoso.
4. Smoke manual en dispositivo/emulador (flujos críticos).

## 7. Flujos alternativos / casos de error

- Si `dart fix` no migra algún archivo → migrarlo manualmente y documentar en §13.
- Si un tipo de frontera no tiene equivalente directo en `material_ui` → mantener el tipo de `flutter` importado con prefijo (`package:flutter/material.dart as flutter_material`) solo en ese archivo, documentando la excepción en `docs/analysis-exceptions.md`. Evitar proliferar; preferir alinear a `material_ui`.
- Si `MaterialUiCompatibilityBridge` no resuelve un subtree legacy → envolver ese subtree específico en lugar de toda la app.
- Si algún test rompe por cambio de tipo → actualizar el test al tipo de `material_ui` (no debilitar aserciones).
- Si el lockfile regenerado introduce un bump mayor no deseado → fijar la versión en `pubspec.yaml` y regenerar; documentar en §13.
- Si la migración rompe el build release → revertir el PR y diferir; no mergear con CI rojo.

## 8. Modelo de datos / contratos

### Archivos modificados

- `.fvmrc` — versión de Flutter 3.35.0 → 3.50.1.
- `pubspec.yaml` — `environment.sdk` `^3.9.0` → `^3.14.0`; añadir `material_ui: ^1.11.1`.
- `pubspec.lock` — regenerado (SDKs + `material_ui` + transitivos).
- 170 archivos en `lib/` y `test/` — import `package:flutter/material.dart` → `package:material_ui/material_ui.dart`.
- `lib/main.dart` — eliminación de import duplicado; localizaciones migradas; `MaterialUiCompatibilityBridge`.
- 12 archivos de frontera — alineación de tipos (RF-18/RF-19).
- `lib/app/widgets/phone_form_field/_phone_form_field.dart` — deprecaciones restantes.
- 3 archivos con `unawaited_return_in_try_block` + `_api_http_client.dart` — warnings.
- `.github/workflows/ci.yml` — reorden de FVM/pub get.
- `.analisis/plan_accion.md` — marcar P5-1b implementado.

### Archivos nuevos

- Ninguno de código de aplicación.

### Clases/interfaces

- `MaterialUiCompatibilityBridge` (de `material_ui`) usado en `MaterialApp.builder`.
- Sin cambios de interfaces de repositorios ni modelos de dominio.

## 9. Criterios de aceptación

- [x] CA-1: `.fvmrc` contiene `"flutter": "3.50.1"`.
- [x] CA-2: `pubspec.yaml` `environment.sdk` es `^3.14.0`.
- [x] CA-3: `pubspec.yaml` contiene `material_ui: ^1.11.1` (no `any`).
- [x] CA-4: `fvm flutter --version` reporta Flutter 3.50.1 y Dart 3.14.0.
- [x] CA-5: `grep -r "package:flutter/material.dart" lib test` devuelve 0 resultados.
- [x] CA-6: `lib/main.dart` no tiene import duplicado de `material_ui`.
- [x] CA-7: `pubspec.lock` regenerado y commiteado; `fvm flutter pub get --enforce-lockfile` exitoso.
- [x] CA-8: `GlobalMaterialLocalizations` se resuelve sin ambigüedad (`ambiguous_import` ausente).
- [x] CA-9: `MaterialUiCompatibilityBridge` aplicado en `MaterialApp.builder`/`MaterialApp.router.builder`.
- [x] CA-10: 0 errores de tipo en las fronteras (todos resueltos; `analyze --fatal-infos` en 0).
- [x] CA-11: `_phone_form_field.dart` usa `stylusHandwritingEnabled`/`contextMenuBuilder` (sin `scribbleEnabled`/`toolbarOptions`).
- [x] CA-12: Los 3 `unawaited_return_in_try_block` y el `unused_catch_stack` están corregidos.
- [x] CA-13: `fvm flutter analyze --fatal-infos` → 0 issues.
- [x] CA-14: `fvm flutter test` → todos en verde (515 tests, 1 skipped por incompatibilidad de third-party documentada).
- [ ] CA-15: CI (`.github/workflows/ci.yml`) verde con el nuevo SDK y lockfile. (pendiente de ejecución en GitHub)
- [ ] CA-16: Smoke manual en dispositivo/emulador de flujos críticos sin regresión visual. (pendiente manual)
- [x] CA-17: No se introdujeron majors de otras dependencias ni cambios de contratos con backend.

## 10. Fuera de alcance

- Migración de majors: Riverpod (P5-1c), auto_route (P5-1d), infinite_scroll (P5-1e), flutter_secure_storage (P5-1f), google_fonts (P5-1g), file_picker (P5-1h), dropdown_button2 (P5-1i), pinput (P5-1j), permission_handler (P5-1k), device_info_plus (P5-1l), open_file (P5-1m), equatable (P5-1n), skeletonizer (P5-1o), searchfield 2.x (P5-1p), stylish_bottom_bar (P5-1q).
- Widget/provider tests nuevos (P5-2) y cobertura por módulo (P5-3).
- Crash reporting (P5-4) y documentación de arquitectura (P5-5).
- Backend Laravel/PHP/Redis/MySQL.

## 11. Riesgos y dependencias

- **Riesgo:** Migración masiva (170 archivos) puede introducir regresiones silenciosas de renderizado. Mitigación: smoke manual (CA-16) + tests existentes.
- **Riesgo:** Tipos de frontera con terceros (`fdevs_fitkit`) pueden no tener equivalente directo → excepción documentada en `docs/analysis-exceptions.md` (§7).
- **Riesgo:** `MaterialUiCompatibilityBridge` puede no cubrir todos los subtrees legacy → envolver subtrees específicos.
- **Riesgo:** El lockfile regenerado puede introducir bumps transitivos no deseados → fijar versiones y documentar.
- **Riesgo:** `--fatal-infos` bloquea si queda algún `deprecated_member_use` → verificar con `grep` y analyze.
- **Dependencia:** Fase 0-4 cerradas (CI, analyze 0, tests verdes) — prerequisito para medir regresiones.
- **Dependencia:** P5-1 cerrado (overrides pinneados, lockfile reproducible) — baseline estable.
- **Dependencia de seguimiento:** P5-1c…P5-1q consumen este spec como baseline de SDK 3.50.1/Dart 3.14.0.

## 12. Plan de implementación (alto nivel)

- Fase 1: Bump de SDK (RF-1…RF-3) + añadir `material_ui` (RF-4…RF-6).
- Fase 2: Migración automática de imports (RF-7…RF-10) + regeneración de lockfile (RF-11…RF-12).
- Fase 3: Localizaciones (RF-13…RF-15) + bridge legacy (RF-16…RF-17).
- Fase 4: Alineación de tipos en fronteras (RF-18…RF-20).
- Fase 5: Limpieza de deprecaciones y warnings (RF-21…RF-23).
- Fase 6: Ajuste de CI (RF-24…RF-26) + documentación (RF-27…RF-28).
- Fase 7: Validación final (`analyze --fatal-infos`, `test`, `--enforce-lockfile`, smoke manual).

## 13. Preguntas abiertas

- (Resueltas en grill-me: alcance = migración completa a `material_ui` (Opción A); pinning `^1.11.1`; CI con FVM antes de pub get; mecanismo = `dart fix --apply`; localizaciones migradas a `material_ui`; bridge aplicado; deprecaciones/warnings corregidos en el mismo spec; un solo PR con commits internos por etapa.)
- (Pendiente de implementación: confirmar si `flutter_localizations` se usa en algún otro archivo además de `main.dart` antes de eliminar el import — verificar con `grep`.)
- (Pendiente de implementación: identificar si algún tipo de frontera requiere excepción documentada en `docs/analysis-exceptions.md`.)
- (Pendiente de implementación: decidir si el smoke manual se ejecuta en emulador Android o dispositivo físico para P5-1b CA-16.)