# SPEC 05 (P5-1g) — Evaluación y bump `google_fonts` 6 → 9

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Evaluar si vale la pena subir `google_fonts` de `^6.3.3` a la línea 8/9, decidir la versión objetivo compatible con el stack ya migrado a `material_ui`, y aplicar el bump mínimo (o documentar la no-acción) sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales (6→8→9), beneficio (alineación con `material_ui`), riesgo de regresión y el costo real de mantener el puente deprecado.

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `google_fonts` instalado | `6.3.3` (pubspec `^6.3.3`, sin override) |
| `google_fonts` latest estable | `9.0.0` (2026-09-28, min Dart SDK 3.13 / Flutter 3.47) |
| Línea 8.x disponible | `8.2.1` (2026-07-31, min Dart SDK 3.10) |
| Archivos en `lib` que importan el paquete | 1 (`lib/app/core/theme/_app_theme.dart`) |
| APIs usadas | `GoogleFonts.latoTextTheme()`, `GoogleFonts.lato(...)` (fontSize, fontWeight, color) |
| Fuentes usadas | Solo familia `Lato` |
| Tests que tocan fuentes | Ninguno (no hay tests de tema) |
| `material_ui` instalado | `1.11.1` (directo) |
| Requisito de `google_fonts` 9.0.0 | `material_ui ^1.4.0` (satisfecho por `1.11.1`) + `cupertino_ui` (transitivo) |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` (`.fvmrc`, `pubspec` `sdk: ^3.14.0`) |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| Spike de compatibilidad (rama `spike/gf-9`) | Bump a `^9.0.0` + `fvm flutter pub get` → 1 dependencia cambiada; `analyze --fatal-infos` 0 issues; `flutter test` 517/517 verde |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `google_fonts` (runtime) | `^6.3.3` | `^9.0.0` | Obligatoria (este spec) | Bajo | Bajo-Medio | 0.25-0.5 d | Bump + lockfile |
| `material_ui` (dependencia de google_fonts 9) | `1.11.1` | sin cambio | Sin cambio | — | — | — | Ya satisface `^1.4.0` |
| `cupertino_ui` (transitiva de 9) | no declarada | transitiva | Sin cambio en código | Bajo | Bajo | — | Se resuelve automáticamente |
| `GoogleFonts.lato*` API | v6 | v9 | Sin cambio de firma | Bajo | Bajo | — | `_app_theme.dart` no requiere edición |
| `GoogleFontsLite` (tree-shaking) | no usado | no adoptar | Opcional (fuera de alcance) | Bajo | Bajo | — | Mantener `GoogleFonts.lato*` por simplicidad |
| Lato bundled como asset local | no | no | No recomendada ahora | Medio | Medio | 1-2 d | Descartada: red disponible en primer arranque; el bump ya alinea el stack |
| Línea 8.x (`8.2.1`) | — | descartada | No recomendada | Medio-Alto | Medio | — | Devuelve `TextTheme` del SDK (`package:flutter/material.dart`), incompatible con `ThemeData` de `material_ui` (ver 0.3) |
| Mantener 6.3.3 | — | descartada | No recomendada | Medio | Bajo | — | Depende del puente deprecado `flutter/material.dart` y acumula deuda |

### 0.3 Por qué se descarta la línea 8.x

`google_fonts` 8.2.1 sigue importando `package:flutter/material.dart` y sus métodos (`latoTextTheme`, `lato`) devuelven el `TextTheme` del SDK. El proyecto ya migró `ThemeData` a `package:material_ui/material_ui.dart` (P5-1b). Asignar un `TextTheme` del SDK a un `ThemeData` de `material_ui` no compila (`TextTheme` de dos bibliotecas distintas). `google_fonts` 9.0.0 es la primera versión que migra a `material_ui`/`cupertino_ui`, por lo que es la única línea viable sin reescribir el tema o sin volver al SDK. Esta fue la razón principal de la evaluación (plan P5-1: "assets locales mejor" se consideró, pero el bump a 9 resulta más barato y coherente con el stack actual).

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1g | Bump a `google_fonts` 9.0.0 (no bundle local, no mantener 6.3.3) |
| Tipografía offline en primer arranque | No es requisito; la app requiere red para el backend |
| Adopción de `GoogleFontsLite` | No; mantener `GoogleFonts.lato*` |
| Actualización de docs de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `google_fonts 6.3.3`, cuya implementación se apoya en el puente deprecado `package:flutter/material.dart`. Tras P5-1b el proyecto ya usa `material_ui` 1.11.1 para `ThemeData`, por lo que mantener 6.3.3 acumula deuda y deja la app en una línea no alineada con el stack moderno. La línea 8.x no es viable por el desajuste de `TextTheme`; la 9.x es la primera compatible.
- **Motivación:** Cumplir P5-1g del plan de acción: evaluar el bump y, si procede, aplicarlo de forma mínima. El spike confirmó que el cambio es trivial (1 dependencia, 0 ediciones de código) y no rompe analyze ni tests.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `google_fonts: ^6.3.3` → `google_fonts: ^9.0.0`.
  2. Regeneración de `pubspec.lock` (`fvm flutter pub get`).
  3. Verificación de `fvm flutter analyze --fatal-infos` (0 issues) y `fvm flutter test` (verde).
  4. Actualización de `docs/dependency-overrides.md` y `.analisis/plan_accion.md` (marcar P5-1g implementado).
- **Alcance (OUT):** adopción de `GoogleFontsLite`/tree-shaking; bundling de Lato como asset local; migración de otras dependencias (P5-1h…P5-1q); cambios de backend; widget/provider tests nuevos (P5-2); cobertura por módulo (P5-3); crash reporting (P5-4).

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `google_fonts: ^9.0.0`.
- Objetivo 2: `pubspec.lock` resuelve `google_fonts 9.0.0` (o compatible); `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 3: `_app_theme.dart` compila sin cambios funcionales (API `GoogleFonts.lato*` estable).
- Objetivo 4: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 5: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 6: Sin cambios de contratos con el backend ni de UX.
- Objetivo 7: Roadmap de dependencias actualizado (P5-1g marcado implementado).

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencia y regeneración de lockfile | Dependencia resuelta desde pub.dev en la línea 9.x |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual de la app (tipografía Lato en temas/botones/inputs) | Renderizado idéntico al baseline |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar en `pubspec.yaml` la línea `google_fonts: ^6.3.3` por `google_fonts: ^9.0.0`.
- RF-2: No modificar constraints de `material_ui` ni de otras dependencias.
- RF-3: Regenerar `pubspec.lock` con `fvm flutter pub get` (sin `--enforce-lockfile` en local) y commitearlo.

### 4.2 Compatibilidad de código

- RF-4: No editar `lib/app/core/theme/_app_theme.dart`; la API `GoogleFonts.latoTextTheme()` y `GoogleFonts.lato(...)` se mantiene en 9.0.0.
- RF-5: No introducir imports de `cupertino_ui` en código de la app (la dependencia queda transitiva).
- RF-6: No adoptar `GoogleFontsLite` en este spec.

### 4.3 Documentación

- RF-7: Actualizar `docs/dependency-overrides.md` con la nueva versión resuelta y la justificación (alineación con `material_ui`).
- RF-8: Marcar P5-1g como implementado en `.analisis/plan_accion.md` (tabla de majors diferidos y sección de estado).

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso tras el commit del lockfile.
- RNF-4: Sin cambios en el tamaño de bundle perceptibles (la app usa una sola familia; el bump no altera assets).
- RNF-5: Sin cambios en contratos con el backend ni en UX.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (1 línea).
  - `pubspec.lock` (regenerado por `pub get`).
  - `docs/dependency-overrides.md` (sección de google_fonts).
  - `.analisis/plan_accion.md` (marcar P5-1g implementado).
- **Archivos que NO se modifican:**
  - `lib/app/core/theme/_app_theme.dart` (API estable).
  - `android/`, `ios/` (sin cambios nativos).
- **Dependencias transitivas nuevas:** `cupertino_ui` (requerida por `google_fonts` 9.0.0). No requiere configuración.
- **Riesgo de resolución:** `google_fonts` 9.0.0 requiere `material_ui ^1.4.0`; el proyecto tiene `1.11.1`, por lo que no hay conflicto. El spike lo confirmó (`Changed 1 dependency!`).

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `google_fonts: ^6.3.3` → `google_fonts: ^9.0.0`.
2. Ejecutar `fvm flutter pub get`.
3. Ejecutar `fvm flutter analyze --fatal-infos` (esperado: 0 issues).
4. Ejecutar `fvm flutter test` (esperado: 517/517 verde).
5. Ejecutar `fvm flutter pub get --enforce-lockfile` (verificar reproducibilidad).
6. Actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md`.
7. Commit en rama `spec-05-p5-1g-bump-google-fonts-6-a-9` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `google_fonts: ^9.0.0`. ✅
- CA-2: `pubspec.lock` resuelve `google_fonts` a `9.0.0` (o compatible 9.x). ✅
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ✅
- CA-4: `fvm flutter analyze --fatal-infos` → 0 issues. ✅
- CA-5: `fvm flutter test` → todos en verde (517 baseline). ✅
- CA-6: `lib/app/core/theme/_app_theme.dart` sin cambios funcionales (diff vacío para ese archivo). ✅
- CA-7: Smoke manual: la app arranca y la tipografía Lato se renderiza en AppBar, botones, inputs y tabs (sin FOUT prolongado). ⏳ (pendiente manual)
- CA-8: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1g implementado. ✅

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Desajuste de `TextTheme` (SDK vs material_ui) | Baja (ya validado) | Alto | Spike confirmó compilación; si aparece, revertir a 6.3.3 y evaluar bundling local |
| Fuentes no disponibles offline en primer arranque | Media | Bajo | Aceptado por decisión del grill-me; google_fonts cachea tras la primera descarga |
| Cambios en nombres de fuentes removidas (Lato no está en la lista de removidas) | Baja | Medio | Verificar que `GoogleFonts.lato*` existe en 9.0.0 (spike: analyze 0) |
| Regresión visual por métricas de fuente | Baja | Bajo | Smoke manual CA-7 |
| `cupertino_ui` transitivo introduce conflictos futuros | Baja | Bajo | Documentado; se puede declarar explícitamente si se necesita |

## 10. Fuera de alcance

- Adopción de `GoogleFontsLite` o tree-shaking.
- Bundling de Lato como asset local (alternativa descartada en la evaluación).
- Migración de otras dependencias (P5-1h…P5-1q).
- Bump de SDK Flutter/Dart (P5-1b, ya aplicado).
- Widget/provider tests y cobertura (P5-2/P5-3).

## 11. Verificación

```bash
fvm flutter pub get
fvm flutter pub get --enforce-lockfile
fvm flutter analyze --fatal-infos
fvm flutter test
```

Resultado esperado (según spike): `Changed 1 dependency!`, analyze 0 issues, 517/517 tests verdes.

---

**Decisión final de la evaluación:** el bump a `google_fonts` 9.0.0 es recomendable y de bajo riesgo porque (a) el proyecto ya está en `material_ui` 1.11.1, (b) la línea 8.x es incompatible con ese stack, (c) la API usada (`GoogleFonts.lato*`) no cambia, y (d) el costo es una sola línea de `pubspec.yaml` más el lockfile. La alternativa de assets locales se descarta para este spec por su mayor esfuerzo y porque la red está disponible en el primer arranque.
", "path": "specs/05-p5-1g-evaluacion-bump-google-fonts-6-a-9.md"}