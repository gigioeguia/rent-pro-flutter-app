# SPEC 05 (P5-1p) — Evaluación y migración `searchfield` fork → pub.dev 2.x

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Evaluar y migrar `searchfield` del fork vendored (1.3.3) a `pub.dev 2.0.0`, eliminando el override y el directorio `vendor/searchfield`, sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`, y sin cambios de UX.

## 0. Evaluación de pila (grill-me)

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `searchfield` instalado (override) | `1.3.3` vía `vendor/searchfield` (fork parcheado para Flutter 3.50) |
| `searchfield` pub.dev latest estable | `2.0.0` (2026-02-15, min Flutter 3.41.0) |
| Uso en `lib` | 2 archivos (`_search_field.dart`, `_paginated_dropdown_search_field.dart`) vía `SearchField`, `SearchFieldListItem`, `SearchInputDecoration`, `onSuggestionTap`, `onScroll`, `emptyWidget` |
| Tests que tocan searchfield | Ninguno |
| Override activo | `pubspec_overrides.yaml`: `searchfield: path: vendor/searchfield` |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| Spike de compatibilidad (rama `spike/searchfield-2`) | Bump a `^2.0.0` + eliminación del override → resuelve 2.0.0; `analyze` 0 issues; `test` 517/517 verde; sin cambios de código |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `searchfield` (runtime) | fork vendored 1.3.3 | pub.dev `2.0.0` | Obligatoria (este spec) | Bajo | Bajo | 1 día | Bump + limpieza override/vendor + docs |
| Mantener fork vendored | — | descartada | No recomendada | Medio | Bajo | — | Acumula deuda y riesgo de reproducibilidad (P0-11) |

### 0.3 Breaking changes relevantes (fork 1.3.3 → pub.dev 2.0.0)

1. **2.0.0**: breaking — añade `maintainLabelSize` a `SearchInputDecoration` (requiere Flutter 3.41.0; el proyecto cumple 3.50.1). El fork tenía un parche para este fix.
2. **1.2.0**: breaking — `selectedValue` ahora se gestiona en el cliente (`onSuggestionTap`). El proyecto no usa `selectedValue`/`initialValue`, por lo que no se ve afectado.
3. **1.1.0**: breaking — propiedades de decoración movidas a `SearchInputDecoration` (el proyecto ya las usa ahí).
4. No se observan cambios de API que afecten el uso actual (`SearchField`, `SearchFieldListItem`, `SearchInputDecoration`, `onSuggestionTap`, `onScroll`, `emptyWidget` permanecen).

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1p | Migrar a `searchfield 2.0.0` de pub.dev |
| Cambios de código | Ninguno (API usada compatible) |
| Limpieza | Eliminar `vendor/searchfield/` y el override en `pubspec_overrides.yaml` |
| Pruebas | Sin tests nuevos; smoke manual |
| Documentación de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |
| Rama y PR | Sí; rama `spec-05-p5-1p-evaluacion-searchfield-fork-a-pubdev-2` + PR contra `main` |

## 1. Contexto y problema

- **Problema:** El proyecto usa un fork vendored de `searchfield` (1.3.3) con un override local, lo que reduce la reproducibilidad y acumula deuda (P0-11). El fix del fork ya está publicado en pub.dev (1.3.4+ / 2.0.0).
- **Motivación:** Cumplir P5-1p del plan de acción: volver a pub.dev 2.x, eliminar el override vendored y mejorar la reproducibilidad.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `searchfield: ^1.3.3` → `^2.0.0`.
  2. Eliminación de la entrada `searchfield` en `pubspec_overrides.yaml`.
  3. Eliminación del directorio `vendor/searchfield/`.
  4. Regeneración de `pubspec.lock` (`fvm flutter pub get`).
  5. Verificación de `fvm flutter pub get --enforce-lockfile`.
  6. Verificación de `fvm flutter analyze --fatal-infos` y `fvm flutter test`.
  7. Actualización de `docs/dependency-overrides.md` y `.analisis/plan_accion.md`.
- **Alcance (OUT):** cambios en `_search_field.dart` / `_paginated_dropdown_search_field.dart`; widget/provider tests nuevos (P5-2); migración de otras dependencias (P5-1q); cambios de backend; cambios de UX.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `searchfield: ^2.0.0`.
- Objetivo 2: `pubspec_overrides.yaml` sin entrada de `searchfield`.
- Objetivo 3: Directorio `vendor/searchfield/` eliminado.
- Objetivo 4: `pubspec.lock` resuelve `searchfield 2.0.0` (pub.dev); `--enforce-lockfile` exitoso.
- Objetivo 5: Los 2 usos de `SearchField` compilan sin cambios.
- Objetivo 6: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 7: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 8: Sin cambios en contratos con el backend ni en UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump + limpieza override/vendor + verificación | `searchfield` 2.0.0 de pub.dev resuelto y compilando |
| CI | `pub get --enforce-lockfile` + `analyze` + `test` | Gate verde |
| QA | Smoke manual de campos de búsqueda | Sin regresión |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar en `pubspec.yaml` la línea `searchfield: ^1.3.3` por `searchfield: ^2.0.0`.
- RF-2: No modificar constraints de otras dependencias.

### 4.2 Limpieza de override y vendor

- RF-3: Eliminar la entrada `searchfield` de `pubspec_overrides.yaml`.
- RF-4: Eliminar el directorio `vendor/searchfield/`.
- RF-5: Si `pubspec_overrides.yaml` queda solo con `country_code_picker`, mantenerlo.

### 4.3 Código

- RF-6: No modificar `_search_field.dart` ni `_paginated_dropdown_search_field.dart` (API compatible).

### 4.4 Regeneración y verificación

- RF-7: Regenerar `pubspec.lock` con `fvm flutter pub get` y commitearlo.
- RF-8: Verificar reproducibilidad con `fvm flutter pub get --enforce-lockfile`.

### 4.5 Documentación

- RF-9: Actualizar `docs/dependency-overrides.md` (eliminar/ajustar entrada de `searchfield`).
- RF-10: Marcar P5-1p como implementado en `.analisis/plan_accion.md`.

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso.
- RNF-4: Sin cambios en contratos con el backend ni en UX.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (1 línea).
  - `pubspec_overrides.yaml` (eliminar entrada `searchfield`).
  - `pubspec.lock` (regenerado).
  - `docs/dependency-overrides.md` (ajustar entrada de `searchfield`).
  - `.analisis/plan_accion.md` (marcar P5-1p implementado).
- **Archivos a eliminar:**
  - `vendor/searchfield/` (directorio completo).
- **Archivos que NO se modifican:**
  - `lib/app/widgets/search_field/_search_field.dart`.
  - `lib/app/widgets/paginated_dropdown_search_field/_paginated_dropdown_search_field.dart`.
  - `test/` (sin tests específicos de searchfield).
- **Dependencias transitivas:** ninguna nueva.

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `searchfield: ^1.3.3` → `^2.0.0`.
2. Eliminar la entrada `searchfield` de `pubspec_overrides.yaml`.
3. Eliminar el directorio `vendor/searchfield/`.
4. Ejecutar `fvm flutter pub get`.
5. Ejecutar `fvm flutter pub get --enforce-lockfile`.
6. Ejecutar `fvm flutter analyze --fatal-infos`.
7. Ejecutar `fvm flutter test`.
8. Actualizar `docs/dependency-overrides.md`.
9. Marcar P5-1p como implementado en `.analisis/plan_accion.md`.
10. Commit en rama `spec-05-p5-1p-evaluacion-searchfield-fork-a-pubdev-2` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `searchfield: ^2.0.0`. ⏳
- CA-2: `pubspec_overrides.yaml` no contiene entrada de `searchfield`. ⏳
- CA-3: Directorio `vendor/searchfield/` eliminado. ⏳
- CA-4: `pubspec.lock` resuelve `searchfield` a `2.0.0` (pub.dev, no path). ⏳
- CA-5: `fvm flutter pub get --enforce-lockfile` exitoso. ⏳
- CA-6: `fvm flutter analyze --fatal-infos` → 0 issues. ⏳
- CA-7: `fvm flutter test` → todos en verde (517 baseline). ⏳
- CA-8: Smoke manual de campos de búsqueda sin regresión. ⏳ (pendiente manual)
- CA-9: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1p implementado. ⏳

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| API de `SearchInputDecoration` cambió en 2.0.0 | Baja | Medio | Spike ya compiló y analizó en verde |
| `maintainLabelSize` requiere Flutter 3.41.0 | Baja | Bajo | Proyecto usa 3.50.1 |
| Pérdida del parche del fork | Baja | Bajo | El fix ya está en pub.dev 1.3.4+/2.0.0 |

## 10. Fuera de alcance

- Cambios en `_search_field.dart` / `_paginated_dropdown_search_field.dart`.
- Widget/provider tests nuevos (P5-2).
- Migración de otras dependencias (P5-1q).
- Cambios de backend o de UX.

## 11. Verificación

```bash
fvm flutter pub get
fvm flutter pub get --enforce-lockfile
fvm flutter analyze --fatal-infos
fvm flutter test
```

Resultado esperado: resolución de `searchfield 2.0.0` desde pub.dev, analyze 0 issues, 517/517 tests verdes.

---

**Decisión final de la evaluación:** la migración a `searchfield 2.0.0` de pub.dev es recomendable y de riesgo bajo porque el fork vendored (1.3.3) ya tiene su fix publicado en pub.dev (1.3.4+/2.0.0), los 2 usos (`SearchField`, `SearchFieldListItem`, `SearchInputDecoration`, `onSuggestionTap`, `onScroll`, `emptyWidget`) son compatibles sin cambios de código, y el spike confirmó `analyze --fatal-infos` 0 issues y 517/517 tests verdes. Eliminar el override y el directorio vendored mejora la reproducibilidad (P0-11).
path: specs/05-p5-1p-evaluacion-searchfield-fork-a-pubdev-2.md