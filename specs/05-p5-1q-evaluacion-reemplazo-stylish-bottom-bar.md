# SPEC 05 (P5-1q) — Evaluación y reemplazo de `stylish_bottom_bar`

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Evaluar `stylish_bottom_bar` (git fork, no usado en código) y eliminar la dependencia para reducir el riesgo de reproducibilidad, sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`, y sin cambios de UX.

## 0. Evaluación de pila (grill-me)

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `stylish_bottom_bar` declarado | Sí, en `pubspec.yaml` como dependencia git (`iamtoricool/stylish_bottom_bar` @ `6561f21…`) |
| Uso en `lib`/`test` | Ninguno (no hay `import` ni widget `StylishBottomBar`) |
| `stylish_bottom_bar` en pub.dev | `1.1.1` disponible |
| Override activo | No (dependencia git directa, no override) |
| Riesgo de reproducibilidad | Ref mutable (`master`) pinneado a commit en P5-1 (P0-11) |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| Spike (eliminación) | Remover la dependencia → `pub get` OK; `analyze` 0 issues; `test` 517/517 verde |

### 0.2 Clasificación de la evaluación

| Componente | Actual | Acción | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `stylish_bottom_bar` (git fork) | `6561f21…` | Eliminar (no usado) | Recomendada (este spec) | Bajo | Bajo | 1 día | Eliminar dependencia + lockfile + docs |
| `stylish_bottom_bar` (pub.dev 1.1.1) | — | Descartada | No recomendada | Bajo | Bajo | — | No hay uso que justifique mantenerla |
| Mantener git fork | — | Descartada | No recomendada | Medio | Bajo | — | Acumula deuda y riesgo de reproducibilidad |

### 0.3 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1q | Eliminar la dependencia (no se usa) |
| Limpieza | Eliminar entrada en `pubspec.yaml` y documentación asociada |
| Pruebas | Sin tests nuevos |
| Documentación de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |
| Rama y PR | Sí; rama `spec-05-p5-1q-evaluacion-reemplazo-stylish-bottom-bar` + PR contra `main` |

## 1. Contexto y problema

- **Problema:** `stylish_bottom_bar` se declara como dependencia git (fork `iamtoricool/stylish_bottom_bar`) pero no se usa en ningún archivo del proyecto, lo que genera riesgo de reproducibilidad (P0-11) sin beneficio.
- **Motivación:** Cumplir P5-1q del plan de acción: evaluar y eliminar la dependencia no usada.
- **Alcance (IN):**
  1. Eliminación de la dependencia `stylish_bottom_bar` de `pubspec.yaml`.
  2. Regeneración de `pubspec.lock` (`fvm flutter pub get`).
  3. Verificación de `fvm flutter pub get --enforce-lockfile`.
  4. Verificación de `fvm flutter analyze --fatal-infos` y `fvm flutter test`.
  5. Actualización de `docs/dependency-overrides.md` y `.analisis/plan_accion.md`.
- **Alcance (OUT):** reemplazo por `BottomNavigationBar`/`NavigationBar` (no hay uso que migrar); widget/provider tests nuevos (P5-2); migración de otras dependencias; cambios de backend; cambios de UX.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` sin dependencia `stylish_bottom_bar`.
- Objetivo 2: `pubspec.lock` sin entrada de `stylish_bottom_bar`; `--enforce-lockfile` exitoso.
- Objetivo 3: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 4: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 5: Sin cambios en contratos con el backend ni en UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Eliminación + verificación | Dependencia eliminada y compilando |
| CI | `pub get --enforce-lockfile` + `analyze` + `test` | Gate verde |

## 4. Requisitos funcionales

### 4.1 Eliminación de dependencia

- RF-1: Eliminar la sección `stylish_bottom_bar` (git) de `pubspec.yaml`.
- RF-2: Eliminar la línea comentada `# stylish_bottom_bar: ^1.1.0` de `pubspec.yaml`.
- RF-3: No modificar constraints de otras dependencias.

### 4.2 Regeneración y verificación

- RF-4: Regenerar `pubspec.lock` con `fvm flutter pub get` y commitearlo.
- RF-5: Verificar reproducibilidad con `fvm flutter pub get --enforce-lockfile`.

### 4.3 Documentación

- RF-6: Actualizar `docs/dependency-overrides.md` (eliminar/ajustar entrada de `stylish_bottom_bar`).
- RF-7: Marcar P5-1q como implementado en `.analisis/plan_accion.md`.

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso.
- RNF-4: Sin cambios en contratos con el backend ni en UX.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (eliminar dependencia git).
  - `pubspec.lock` (regenerado).
  - `docs/dependency-overrides.md` (eliminar/ajustar entrada).
  - `.analisis/plan_accion.md` (marcar P5-1q implementado).
- **Archivos que NO se modifican:**
  - `lib/` (sin uso de `stylish_bottom_bar`).
  - `test/` (sin tests de stylish_bottom_bar).
- **Dependencias transitivas eliminadas:** `stylish_bottom_bar` (git).

## 7. Plan de implementación

1. Eliminar la dependencia `stylish_bottom_bar` de `pubspec.yaml`.
2. Ejecutar `fvm flutter pub get`.
3. Ejecutar `fvm flutter pub get --enforce-lockfile`.
4. Ejecutar `fvm flutter analyze --fatal-infos`.
5. Ejecutar `fvm flutter test`.
6. Actualizar `docs/dependency-overrides.md`.
7. Marcar P5-1q como implementado en `.analisis/plan_accion.md`.
8. Commit en rama `spec-05-p5-1q-evaluacion-reemplazo-stylish-bottom-bar` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` no contiene `stylish_bottom_bar`. ✅
- CA-2: `pubspec.lock` no contiene entrada de `stylish_bottom_bar`. ✅
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ✅
- CA-4: `fvm flutter analyze --fatal-infos` → 0 issues. ✅
- CA-5: `fvm flutter test` → todos en verde (517 baseline). ✅
- CA-6: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1q implementado. ✅

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Dependencia usada indirectamente (no detectada) | Baja | Bajo | `grep` confirmó 0 usos en `lib`/`test`; analyze/test verdes |

## 10. Fuera de alcance

- Reemplazo por `BottomNavigationBar`/`NavigationBar` (no hay uso que migrar).
- Widget/provider tests nuevos (P5-2).
- Migración de otras dependencias.
- Cambios de backend o de UX.

## 11. Verificación

```bash
fvm flutter pub get
fvm flutter pub get --enforce-lockfile
fvm flutter analyze --fatal-infos
fvm flutter test
```

Resultado esperado: eliminación exitosa, analyze 0 issues, 517/517 tests verdes.

---

**Decisión final de la evaluación:** la eliminación de `stylish_bottom_bar` es recomendable y de riesgo bajo porque la dependencia no se usa en ningún archivo del proyecto, el git fork (`iamtoricool/stylish_bottom_bar`) genera riesgo de reproducibilidad (P0-11), y no hay beneficio en mantenerla ni en migrarla a pub.dev. La eliminación reduce la deuda sin afectar funcionalidad.
path: specs/05-p5-1q-evaluacion-reemplazo-stylish-bottom-bar.md