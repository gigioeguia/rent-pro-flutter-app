# SPEC 05 (P5-1n) — Migración `equatable` 2 → 3

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Migrar `equatable` de `^2.1.0` a `^3.0.0`, sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`, y sin cambios de UX.

## 0. Evaluación de pila (grill-me)

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `equatable` instalado | `2.1.0` (pubspec `^2.1.0`, sin override) |
| `equatable` latest estable | `3.0.0` (2026-09-15, min Dart 3.x) |
| Uso en `lib` | 8 archivos con `extends Equatable` + `props` (modelos + `MaintenanceReportFilter`); sin `EquatableMixin` ni override de `toString` |
| Tests que tocan equatable | Indirectamente (modelos); suite completo verde |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| Spike de compatibilidad (rama `spike/equatable-3`) | Bump a `^3.0.0` → resuelve 3.0.0; `analyze` 0 issues; `test` 517/517 verde; sin cambios de código |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `equatable` (runtime) | `^2.1.0` | `^3.0.0` | Obligatoria (este spec) | Bajo | Bajo | 1 día | Bump + lockfile + docs |
| Mantener `2.1.0` | — | descartada | No recomendada | Bajo | Bajo | — | Acumula deuda |

### 0.3 Breaking changes relevantes (2.1.0 → 3.0.0)

1. **3.0.0**: breaking — no se testea `runtimeType` en la comparación de objetos (dos instancias de subclases distintas con los mismos `props` pueden ser iguales).
2. **3.0.0**: breaking — se evita el override custom de `toString`.
3. **3.0.0**: breaking — se elimina `EquatableMixin` (el proyecto no lo usa).
4. No se observan cambios de API que afecten el uso actual (`Equatable` + `props` permanecen).

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1n | Migrar a `equatable 3.0.0` |
| Cambios de código | Ninguno (API compatible; sin `EquatableMixin` ni `toString` override) |
| Pruebas | Sin tests nuevos; suite completo verde |
| Documentación de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |
| Rama y PR | Sí; rama `spec-05-p5-1n-migracion-equatable-2-a-3` + PR contra `main` |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `equatable 2.1.0`, mientras la línea soportada es `3.0.0`.
- **Motivación:** Cumplir P5-1n del plan de acción.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `equatable: ^2.1.0` → `^3.0.0`.
  2. Regeneración de `pubspec.lock`.
  3. Verificación de `fvm flutter pub get --enforce-lockfile`.
  4. Verificación de `fvm flutter analyze --fatal-infos` y `fvm flutter test`.
  5. Actualización de `docs/dependency-overrides.md` y `.analisis/plan_accion.md`.
- **Alcance (OUT):** cambios en los 8 usos de `Equatable`; widget/provider tests nuevos (P5-2); migración de otras dependencias (P5-1o…P5-1q); cambios de backend; cambios de UX.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `equatable: ^3.0.0`.
- Objetivo 2: `pubspec.lock` resuelve `equatable 3.0.0`; `--enforce-lockfile` exitoso.
- Objetivo 3: Los 8 usos de `Equatable` compilan sin cambios.
- Objetivo 4: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 5: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 6: Sin cambios en contratos con el backend ni en UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump + verificación | `equatable` 3.0.0 resuelto y compilando |
| CI | `pub get --enforce-lockfile` + `analyze` + `test` | Gate verde |
| QA | Smoke manual (no crítico) | Sin regresión observable |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar en `pubspec.yaml` la línea `equatable: ^2.1.0` por `equatable: ^3.0.0`.
- RF-2: No modificar constraints de otras dependencias.
- RF-3: Regenerar `pubspec.lock` con `fvm flutter pub get` y commitearlo.
- RF-4: Verificar reproducibilidad con `fvm flutter pub get --enforce-lockfile`.

### 4.2 Código

- RF-5: No modificar los 8 archivos que usan `Equatable` (API compatible).

### 4.3 Documentación

- RF-6: Actualizar `docs/dependency-overrides.md` (entrada P5-1n).
- RF-7: Marcar P5-1n como implementado en `.analisis/plan_accion.md`.

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso.
- RNF-4: Sin cambios en contratos con el backend ni en UX.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (1 línea).
  - `pubspec.lock` (regenerado).
  - `docs/dependency-overrides.md` (entrada P5-1n).
  - `.analisis/plan_accion.md` (marcar P5-1n implementado).
- **Archivos que NO se modifican:**
  - 8 archivos con `extends Equatable` (API compatible).
  - `test/` (sin tests específicos de equatable).
- **Dependencias transitivas:** `collection ^1.0.0`, `meta ^1.0.0`. No requieren configuración.

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `equatable: ^2.1.0` → `^3.0.0`.
2. Ejecutar `fvm flutter pub get`.
3. Ejecutar `fvm flutter pub get --enforce-lockfile`.
4. Ejecutar `fvm flutter analyze --fatal-infos`.
5. Ejecutar `fvm flutter test`.
6. Actualizar `docs/dependency-overrides.md` (entrada P5-1n).
7. Marcar P5-1n como implementado en `.analisis/plan_accion.md`.
8. Commit en rama `spec-05-p5-1n-migracion-equatable-2-a-3` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `equatable: ^3.0.0`. ✅
- CA-2: `pubspec.lock` resuelve `equatable` a `3.0.0`. ✅
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ✅
- CA-4: `fvm flutter analyze --fatal-infos` → 0 issues. ✅
- CA-5: `fvm flutter test` → todos en verde (517 baseline). ✅
- CA-6: Smoke manual (no crítico) sin regresión. ⏳ (pendiente manual)
- CA-7: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1n implementado. ✅

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Comparación sin `runtimeType` altera igualdad entre subclases | Baja | Bajo | Suite completo verde (CA-5) |
| Pérdida del override de `toString` afecta debugging | Baja | Bajo | Sin impacto funcional; smoke manual |

## 10. Fuera de alcance

- Cambios en los 8 usos de `Equatable`.
- Widget/provider tests nuevos (P5-2).
- Migración de otras dependencias (P5-1o…P5-1q).
- Cambios de backend o de UX.

## 11. Verificación

```bash
fvm flutter pub get
fvm flutter pub get --enforce-lockfile
fvm flutter analyze --fatal-infos
fvm flutter test
```

Resultado esperado: `Changed 1 dependency!`, analyze 0 issues, 517/517 tests verdes.

---

**Decisión final de la evaluación:** la migración a `equatable 3.0.0` es recomendable y de riesgo bajo porque los 8 usos (`extends Equatable` + `props`) son compatibles sin cambios de código, ningún uso depende de `EquatableMixin` ni de override de `toString`, y el spike confirmó `analyze --fatal-infos` 0 issues y 517/517 tests verdes.
path: specs/05-p5-1n-migracion-equatable-2-a-3.md