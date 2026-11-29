# SPEC 05 (P5-1) — Plan de upgrades de dependencias (app Flutter)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 00 (P0-11 reproducibilidad)
> **Date:** 2026-11-29
> **Objective:** Clasificar cada dependencia de la app Flutter (Obligatoria/Recomendada/Opcional/No recomendada), eliminar overrides muertos y pinnear refs git, aplicar un batch seguro de patch/minor dentro de las restricciones actuales, y diferir los majors a specs dedicados, sin tocar el SDK Flutter 3.35.0 ni romper analyze/tests.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se propone una actualización solo porque exista una versión más nueva. Se verifica compatibilidad con SDK 3.35.0 / Dart 3.9.0, breaking changes, beneficio real y riesgo de regresión. El SDK se mantiene en 3.35.0 (conservador); por eso el objetivo realista es la columna **Upgradable** (dentro de restricciones), no **Latest**.

### 0.1 Reproducibilidad / overrides / dependencias git (Obligatoria)

| Componente | Actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan de migración |
|---|---|---|---|---|---|---|
| Override `intl: ^0.18.1` en `pubspec.yaml` | inactivo (resuelto 0.20.2) | Obligatoria | Bajo | Medio (limpieza) | 0.25 d | Confirmado inactivo por precedencia de `pubspec_overrides.yaml`. Eliminar la línea del override. |
| Override `collection: ^1.19.1` en `pubspec.yaml` | inactivo/redundante | Obligatoria | Bajo | Bajo | 0.25 d | Eliminar la línea del override; la dependencia directa ya es `^1.19.1`. |
| Precedencia `pubspec_overrides.yaml` vs `pubspec.yaml` | sin validar empíricamente | Obligatoria | Medio | Alto (reproducibilidad) | 0.5 d | Rama de prueba: eliminar temporalmente `pubspec_overrides.yaml`, `flutter pub get`, verificar que `intl`/`collection` resuelven igual; documentar resultado. |
| `stylish_bottom_bar` (git `master`) | resolved `6561f21…` | Obligatoria | Medio (ref mutable) | Medio | 0.25 d | Pinnear ref a commit/tag (`6561f21…`); documentar en `docs/dependency-overrides.md`. |
| `searchfield` (git `fix-issue-248`) | resolved `80038fd…` | Obligatoria | Medio (ref mutable, fix no publicado) | Medio | 0.25 d | Pinnear ref a commit; mantener fork hasta que el fix se publique en pub.dev. |
| `country_code_picker` (git `main`) | resolved `6855a73…` | Obligatoria | Medio (ref mutable) | Medio | 0.25 d | Pinnear ref a commit; evaluar volver a pub.dev. |
| Check `flutter pub get --enforce-lockfile` en CI | ausente | Obligatoria | Bajo | Alto (reproducibilidad) | 0.25 d | Agregar step en `.github/workflows/ci.yml` que falle si `pubspec.lock` está desactualizado. |
| FVM pin (`.fvmrc` 3.35.0) | fijado | No recomendada (cambiar) | — | — | — | Mantener 3.35.0 en este spec (conservador). El bump de SDK es P5-1b. |

### 0.2 Patch/minor dentro de restricciones (Recomendada — batch único)

Objetivo: refrescar el lockfile con bumps de bajo riesgo (columna **Upgradable**), manteniendo analyze 0 y tests verdes. Un solo PR "lockfile refresh".

| Componente | Actual | Upgradable | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `auto_route` | 10.2.0 | 10.3.0 | Recomendada | Bajo | Bajo | incluido en batch | Bump constraint `^10.3.0`; regenerar rutas; analyze. |
| `connectivity_plus` | 7.0.0 | 7.3.1 | Recomendada | Bajo | Bajo | incluido | Bump constraint. |
| `device_info_plus` | 12.2.0 | 12.4.0 | Recomendada | Bajo | Bajo | incluido | Bump constraint. |
| `dio` | 5.9.0 | 5.11.1 | Recomendada | Bajo | Medio (HTTP core) | incluido | Bump constraint; verificar interceptors. |
| `equatable` | 2.0.7 | 2.1.0 | Recomendada | Bajo | Bajo | incluido | Bump constraint. |
| `file_picker` | 10.3.3 | 10.3.10 | Recomendada | Bajo | Bajo | incluido | Bump patch. |
| `fl_chart` | 1.1.1 | 1.3.2 | Recomendada | Bajo-Medio | Medio (charts) | incluido | Bump; revisar API de charts usados. |
| `flag` | 7.0.2 | 7.1.0 | Recomendada | Bajo | Bajo | incluido | Bump. |
| `flutter_widget_from_html` | 0.17.1 | 0.17.4 | Recomendada | Bajo | Bajo | incluido | Bump. |
| `google_fonts` | 6.3.2 | 6.3.3 | Recomendada | Bajo | Bajo | incluido | Bump patch. |
| `image_picker` | 1.2.0 | 1.2.2 | Recomendada | Bajo | Bajo | incluido | Bump. |
| `lottie` | 3.3.2 | 3.3.3 | Recomendada | Bajo | Bajo | incluido | Bump patch. |
| `open_file` | 3.5.10 | 3.5.11 | Recomendada | Bajo | Bajo | incluido | Bump patch. |
| `permission_handler` | 12.0.1 | 12.0.3 | Recomendada | Bajo | Bajo | incluido | Bump patch. |
| `shared_preferences` | 2.5.3 | 2.5.5 | Recomendada | Bajo | Bajo | incluido | Bump patch. |
| `slang` | 4.9.2 | 4.19.2 | Recomendada | Medio (codegen) | Medio | incluido (con regen) | Bump; regenerar `*.g.dart` (slang gen); verificar analyze. |
| `slang_flutter` | 4.9.0 | 4.19.0 | Recomendada | Medio | Medio | incluido | Bump junto a slang. |
| `universal_image` | 1.0.11 | 1.0.12 | Recomendada | Bajo | Bajo | incluido | Bump patch. |
| `form_builder_validators` | 11.2.0 | 11.2.0 | Opcional | Bajo | Bajo | — | Sin bump within-constraint; latest 11.3.0 no resoluble sin bump de constraint → ver 0.3. |
| `auto_route_generator` (dev) | 10.2.5 | 10.3.1 | Recomendada | Bajo | Bajo | incluido | Bump; regenerar rutas. |
| `build_runner` (dev) | 2.10.1 | 2.15.1 | Recomendada | Bajo | Bajo | incluido | Bump; verificar codegen. |
| `rename_app` (dev) | 1.6.5 | 1.6.7 | Opcional | Bajo | Bajo | incluido | Bump patch. |

### 0.3 Majors diferidos (No recomendada en este spec — specs dedicados)

Estos requieren migración de código o bump de SDK; no se tocan en P5-1. Cada uno será su propio spec (P5-1a, P5-1b, …) con grill-me propio.

| Componente | Actual | Latest | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| Flutter SDK | 3.35.0 | 3.50.1 | No recomendada (aquí) | Alto | Alto | 2-4 semanas | Spec dedicado P5-1b: bump SDK + Dart 3.14 + material_ui standalone. |
| Dart | 3.9.0 | 3.14.0 | No recomendada (aquí) | Alto | Alto | incluido en P5-1b | Incluido en P5-1b. |
| `flutter_riverpod` | 2.6.1 | 3.5.0 | No recomendada (aquí) | Alto (Ref API) | Alto | 1-2 semanas | Spec P5-1c: migración Ref/providers; 26 ChangeNotifier a revisar. |
| `auto_route` | 10.x | 11.2.0 | No recomendada (aquí) | Medio (material_ui) | Medio | 3-5 días | Spec P5-1d: migración a material_ui. |
| `infinite_scroll_pagination` | 4.1.0 | 6.0.0 | No recomendada (aquí) | Alto (API nueva) | Medio | 1-2 semanas | Spec P5-1e: 14 impl. manuales + 9 con mixin → unificar. |
| `flutter_secure_storage` | 9.2.4 | 10/11 | No recomendada (aquí) | Medio (nativo) | Medio | 2-3 días | Spec P5-1f: migración de API nativa (ya usado en P1-3). |
| `google_fonts` | 6.3.x | 8/9 | No recomendada (aquí) | Medio | Bajo | 1-2 días | Spec P5-1g: evaluar si vale el bump (assets locales mejor). |
| `file_picker` | 10.3.x | 11/13 | No recomendada (aquí) | Medio | Bajo | 1-2 días | Spec P5-1h. |
| `dropdown_button2` | 2.3.9 | 3/4 | No recomendada (aquí) | Bajo | Bajo | 1 día | Spec P5-1i. |
| `pinput` | 5.0.x | 6/7 | No recomendada (aquí) | Bajo | Bajo | 1 día | Spec P5-1j. |
| `permission_handler` | 12.0.x | 13.0.2 | No recomendada (aquí) | Medio (nativo) | Bajo | 1-2 días | Spec P5-1k. |
| `device_info_plus` | 12.2.x | 13.3.0 | No recomendada (aquí) | Bajo | Bajo | 1 día | Spec P5-1l. |
| `open_file` | 3.5.x | 4.0.0 | No recomendada (aquí) | Bajo | Bajo | 1 día | Spec P5-1m. |
| `equatable` | 2.1.0 | 3.0.0 | No recomendada (aquí) | Bajo | Bajo | 1 día | Spec P5-1n. |
| `skeletonizer` | 2.1.x | 3.0.0 | No recomendada (aquí) | Bajo | Bajo | 1 día | Spec P5-1o. |
| `searchfield` (fork) | 1.3.3 | 2.0.0 | No recomendada (aquí) | Medio | Bajo | 2-3 días | Spec P5-1p: evaluar volver a pub.dev 2.x (breaking de API). |
| `country_code_picker` (fork) | 3.4.0 | 3.4.1 | Opcional | Bajo | Bajo | 0.5 día | Evaluar volver a pub.dev; si no, mantener fork pinneado. |
| `slang` | 4.19.x (tras batch) | 4.19.x | — | — | — | — | Ya al día tras batch; majors no aplican. |

### 0.4 Paquetes a evaluar para reemplazo (Opcional)

| Componente | Actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `stylish_bottom_bar` (git fork) | 1.1.1-beta-1 | Opcional | Medio (fork puede desaparecer) | Bajo | 2-4 días | Evaluar reemplazo por `BottomNavigationBar`/`NavigationBar` estándar o paquete mantenido. Spec P5-1q. |
| `fdevs_fitkit` | 0.0.1+3 | Opcional | Bajo | Bajo | — | Versión muy temprana; monitorear. Sin acción en P5-1. |
| `universal_image` | 1.0.12 (tras batch) | Opcional | Bajo | Bajo | — | Sin acción. |
| `flutter_chat_bubble` | 2.0.2 | Opcional | Bajo | Bajo | — | Sin acción. |
| `photo_view` | 0.15.0 | Opcional | Bajo | Bajo | — | Sin acción. |

## 1. Contexto y problema

- **Problema:** El proyecto acumula overrides manuales (intl, collection), dependencias git con refs mutables (stylish_bottom_bar, searchfield, country_code_picker) y un lockfile desfasado respecto a patch/minors disponibles. La reproducibilidad está en riesgo (P0-11) y no hay un plan único de modernización. Los majors (Riverpod, auto_route, infinite_scroll) están muy desfasados y bloquean futuras migraciones, pero tocarlos sin plan es de alto riesgo.
- **Motivación:** Cumplir P5-1 del plan de acción: "Plan de upgrades de dependencias — Eliminar overrides manuales", y preparar el terreno para los majors (P5-1b…P5-1q) sin romper el quality gate.
- **Alcance (IN):**
  1. Eliminar overrides muertos de `pubspec.yaml` (`intl`, `collection`).
  2. Validar empíricamente la precedencia de `pubspec_overrides.yaml`.
  3. Pinnear refs git (stylish_bottom_bar, searchfield, country_code_picker) a commits.
  4. Aplicar batch seguro de patch/minor within-constraint (lockfile refresh).
  5. Agregar check `--enforce-lockfile` en CI.
  6. Documentar clasificación y roadmap de majors diferidos.
  7. Actualizar `docs/dependency-overrides.md` y `pubspec.yaml` comentarios.
- **Alcance (OUT):** bump de SDK Flutter/Dart, migración de majors (Riverpod, auto_route, infinite_scroll, etc.), backend Laravel/PHP, widget/provider tests, cobertura por módulo (P5-2/P5-3), crash reporting (P5-4).

## 2. Objetivos

- Objetivo 1: no quedan overrides muertos ni redundantes en `pubspec.yaml`.
- Objetivo 2: todos los refs git están pinneados a commits (no branches).
- Objetivo 3: precedencia de `pubspec_overrides.yaml` validada y documentada.
- Objetivo 4: lockfile refrescado con patch/minor within-constraint; `flutter pub get` reproducible.
- Objetivo 5: CI falla si `pubspec.lock` está desactualizado (`--enforce-lockfile`).
- Objetivo 6: majors diferidos con specs dedicados registrados en el plan de acción.
- Objetivo 7: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde tras el batch.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Elimina overrides muertos y pinea refs | `pubspec.yaml`/`pubspec_overrides.yaml` reproducibles |
| Desarrollador | Ejecuta batch patch/minor | Lockfile actualizado, analyze/tests verdes |
| CI | `flutter pub get --enforce-lockfile` | Falla si lockfile desactualizado |
| Mantenedor | Consulta roadmap | Lista de specs dedicados (P5-1b…P5-1q) con estimaciones |
| QA | Ejecuta smoke en dispositivo | Flujos críticos sin regresión tras batch |

## 4. Requisitos funcionales

### 4.1 Overrides muertos

- RF-1: Eliminar del bloque `dependency_overrides` de `pubspec.yaml` las líneas de `intl` y `collection`.
- RF-2: Eliminar la sección `dependency_overrides` completa de `pubspec.yaml` si queda vacía (mantener solo `pubspec_overrides.yaml`).
- RF-3: Actualizar comentarios inline y `docs/dependency-overrides.md` (marcar intl/collection como eliminados, fase P5-1).

### 4.2 Validación de precedencia

- RF-4: En una rama de prueba, eliminar temporalmente `pubspec_overrides.yaml` y ejecutar `fvm flutter pub get`; registrar versiones resueltas de `intl` y `collection`.
- RF-5: Documentar resultado en `docs/dependency-overrides.md` §4.2 (confirmar o corregir el hallazgo P0-11).
- RF-6: Restaurar `pubspec_overrides.yaml` al final (no dejar la rama en estado inconsistente).

### 4.3 Pinning de refs git

- RF-7: Cambiar en `pubspec.yaml`:
  - `stylish_bottom_bar` git ref de `master` a `6561f211a36a39579379190c31a4ff6fb83b3c68`.
  - (en `pubspec_overrides.yaml`) `searchfield` ref de `fix-issue-248` a `80038fd6d7e9c17a351263de68949cc761bb33e7`.
  - `country_code_picker` ref de `main` a `6855a733fe5be3df038ca1c0f5361be1d1003ad0`.
- RF-8: Ejecutar `fvm flutter pub get` y verificar que `pubspec.lock` no cambia de resolved-ref.
- RF-9: Actualizar `docs/dependency-overrides.md` §4.1 con los commits pinneados.

### 4.4 Batch patch/minor

- RF-10: Actualizar constraints en `pubspec.yaml` para los paquetes listados en §0.2 (Upgradable) manteniéndose en la misma major (sin bump de major).
- RF-11: Para `slang`/`slang_flutter`/`auto_route_generator`, regenerar código (`build_runner`/`slang` gen) tras el bump.
- RF-12: Ejecutar `fvm flutter pub get` y verificar 0 errores de resolución.
- RF-13: Ejecutar `fvm flutter analyze --fatal-infos` → 0 issues.
- RF-14: Ejecutar `fvm flutter test` → todos en verde (26+ baseline).

### 4.5 CI `--enforce-lockfile`

- RF-15: Agregar a `.github/workflows/ci.yml` un step `fvm flutter pub get --enforce-lockfile` (o equivalente) que falle si el lockfile está desactualizado.
- RF-16: Documentar en `docs/quality-gates.md` (si aplica) el nuevo gate.

### 4.6 Registro de majors diferidos

- RF-17: Agregar al plan de acción (`.analisis/plan_accion.md`) las entradas P5-1b…P5-1q con una línea cada una (spec dedicado, estimación, dependencia de P5-1).
- RF-18: Crear placeholder de specs (`specs/05-p5-1b-*.md` …) solo con header y objetivo, o dejarlos como "pendiente de grill-me" documentados en §0.3.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): no se cambia el SDK Flutter (3.35.0) ni Dart (^3.9.0); no se introducen majors.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (reproducibilidad): `fvm flutter pub get --enforce-lockfile` exitoso.
- RNF-4 (alcance): no se añaden dependencias nuevas; no se cambian contratos con backend.
- RNF-5 (estilo): nombres en inglés; comentarios en español solo si aportan valor.

## 6. Flujos principales

### Flujo 1: Limpieza de overrides

1. Eliminar líneas de `intl` y `collection` del bloque `dependency_overrides` de `pubspec.yaml`.
2. Si el bloque queda vacío, eliminarlo.
3. `fvm flutter pub get` → verificar que resuelve igual (intl 0.20.2, collection 1.19.1).
4. Actualizar `docs/dependency-overrides.md`.

### Flujo 2: Validación de precedencia (rama de prueba)

1. Crear rama `chore/p5-1-validate-override-precedence`.
2. Eliminar temporalmente `pubspec_overrides.yaml`.
3. `fvm flutter pub get` → registrar versiones de intl/collection.
4. Restaurar `pubspec_overrides.yaml` (commit solo el doc).
5. Documentar resultado.

### Flujo 3: Pinning de refs git

1. Editar `pubspec.yaml` y `pubspec_overrides.yaml` con commits pinneados.
2. `fvm flutter pub get` → verificar resolved-ref sin cambios.
3. Actualizar docs.

### Flujo 4: Batch patch/minor

1. Editar constraints en `pubspec.yaml` (§0.2).
2. `fvm flutter pub get`.
3. Regenerar slang/auto_route (`build_runner`).
4. `fvm flutter analyze --fatal-infos`.
5. `fvm flutter test`.
6. PR único "chore: lockfile refresh (patch/minor)".

### Flujo 5: CI `--enforce-lockfile`

1. Editar `.github/workflows/ci.yml`.
2. Push y verificar gate.

## 7. Flujos alternativos / casos de error

- Si un bump patch/minor rompe analyze → revertir ese paquete del batch y diferirlo a un spec dedicado (documentar en §13).
- Si `slang` codegen falla tras bump → regenerar con `fvm dart run slang` y revisar diffs; si persiste, diferir slang.
- Si pinning de un ref git rompe la resolución (commit no accesible) → mantener branch ref y documentar; no bloquear el batch.
- Si la validación de precedencia muestra que los overrides de intl/collection SÍ estaban activos → no eliminarlos; documentar razón real y ajustar.

## 8. Modelo de datos / contratos

### Archivos modificados

- `pubspec.yaml` — eliminar overrides muertos; pinnear ref de stylish_bottom_bar; bump constraints patch/minor.
- `pubspec_overrides.yaml` — pinnear refs de searchfield y country_code_picker.
- `docs/dependency-overrides.md` — actualizar tablas (eliminados, pinneados, precedencia validada).
- `.github/workflows/ci.yml` — step `--enforce-lockfile`.
- `.analisis/plan_accion.md` — registrar P5-1b…P5-1q.

### Archivos nuevos

- Ninguno de código. Posibles placeholders de specs en `specs/` (solo headers).

### Clases/interfaces

- Sin cambios de código de aplicación.

## 9. Criterios de aceptación

- [x] CA-1: `pubspec.yaml` no contiene overrides de `intl` ni `collection`.
- [x] CA-2: Si el bloque `dependency_overrides` queda vacío, fue eliminado.
- [x] CA-3: `stylish_bottom_bar`, `searchfield` y `country_code_picker` usan ref pinneado a commit (no branch).
- [x] CA-4: `pubspec.lock` resuelve los mismos commits tras el pinning (diff vacío en resolved-ref).
- [x] CA-5: Precedencia de `pubspec_overrides.yaml` validada y documentada en `docs/dependency-overrides.md`.
- [x] CA-6: Constraints patch/minor de §0.2 actualizados en `pubspec.yaml`.
- [x] CA-7: `fvm flutter pub get` exitoso (0 errores).
- [x] CA-8: `fvm flutter analyze --fatal-infos` → 0 issues.
- [x] CA-9: `fvm flutter test` → todos en verde.
- [x] CA-10: CI incluye step `--enforce-lockfile` y falla si lockfile desactualizado.
- [x] CA-11: `docs/dependency-overrides.md` actualizado (eliminados, pinneados, precedencia).
- [x] CA-12: Roadmap de majors (P5-1b…P5-1q) registrado en plan de acción.
- [x] CA-13: No se introdujeron majors ni cambios de SDK.

## 10. Fuera de alcance

- Bump de SDK Flutter/Dart (P5-1b).
- Migración de majors: Riverpod, auto_route, infinite_scroll, flutter_secure_storage, google_fonts, file_picker, dropdown_button2, pinput, permission_handler, device_info_plus, open_file, equatable, skeletonizer, searchfield 2.x (P5-1c…P5-1p).
- Reemplazo de paquetes (stylish_bottom_bar) (P5-1q).
- Backend Laravel/PHP/Redis/MySQL.
- Widget/provider tests y cobertura por módulo (P5-2/P5-3).
- Crash reporting (P5-4).
- Documentación de arquitectura (P5-5).

## 11. Riesgos y dependencias

- **Riesgo:** Un bump patch/minor puede introducir regresión silenciosa (ej. slang codegen). Mitigación: batch único + analyze + tests + smoke manual.
- **Riesgo:** Forks git pueden desaparecer; pinning reduce pero no elimina el riesgo. Mitigación: evaluar reemplazos en P5-1q.
- **Riesgo:** La validación de precedencia podría revelar que los overrides SÍ estaban activos → cambiar plan (no eliminar). Mitigación: rama de prueba antes de modificar.
- **Riesgo:** `--enforce-lockfile` en CI puede bloquear PRs legítimos si alguien olvida regenerar el lockfile. Mitigación: documentar en CONTRIBUTING.md.
- **Dependencia:** Fase 0-4 cerradas (CI, analyze 0, tests verdes) — prerequisito para medir regresiones.
- **Dependencia de seguimiento:** P5-1b…P5-1q consumen este spec como baseline; cada uno requiere su propio grill-me.

## 12. Plan de implementación (alto nivel)

- Fase 1: Eliminar overrides muertos (RF-1…RF-3) + validar precedencia (RF-4…RF-6).
- Fase 2: Pinnear refs git (RF-7…RF-9).
- Fase 3: Batch patch/minor (RF-10…RF-14).
- Fase 4: CI `--enforce-lockfile` (RF-15…RF-16).
- Fase 5: Registrar majors diferidos (RF-17…RF-18).
- Fase 6: `fvm flutter analyze --fatal-infos` + `fvm flutter test` + smoke manual.

## 13. Preguntas abiertas

- (Resueltas en grill-me: alcance = solo app Flutter; objetivo = solo plan/clasificación; SDK conservador 3.35.0; majors diferidos; overrides eliminados/justificados; validación analyze+tests.)
- (Pendiente de decisión del mantenedor: ¿aplicar el batch patch/minor en un solo PR o por grupos (UI, HTTP, codegen)? Recomendación: un solo PR "lockfile refresh" para minimizar churn, con commits separados por paquete.)
- (Pendiente: ¿crear los placeholders de specs P5-1b…P5-1q ahora o al iniciar cada uno? Recomendación: registrar solo en plan_accion.md ahora; crear spec cuando se grilée.)
- (Pendiente: ¿evaluar reemplazo de `stylish_bottom_bar` antes o después de pinnear? Recomendación: pinnear ahora (bajo costo), evaluar reemplazo en P5-1q.)
