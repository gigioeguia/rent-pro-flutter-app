# SPEC 05 (P5-1m) — Migración `open_file` 3 → 4

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Migrar `open_file` de `^3.5.11` a `^4.0.0`, sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`, y sin cambios de UX.

## 0. Evaluación de pila (grill-me)

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `open_file` instalado | `3.5.11` (pubspec `^3.5.11`, sin override) |
| `open_file` latest estable | `4.0.0` (2026-06-10, min Flutter 3.41.0 / Dart 3.11.0) |
| Uso en `lib` | 1 archivo (`_shared_widgets.dart`: `OpenFile.open(path)` + `ResultType.done`) |
| Tests que tocan open_file | Ninguno |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| Spike de compatibilidad (rama `spike/open-file-4`) | Bump a `^4.0.0` → resuelve 4.0.0; `analyze` 0 issues; `test` 517/517 verde; sin cambios de código |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `open_file` (runtime) | `^3.5.11` | `^4.0.0` | Obligatoria (este spec) | Bajo | Bajo | 1 día | Bump + lockfile + docs |
| Mantener `3.5.11` | — | descartada | No recomendada | Bajo | Bajo | — | Acumula deuda; min Flutter/Dart ya cumplidos |

### 0.3 Breaking changes relevantes (3.5.11 → 4.0.0)

1. **4.0.0**: elimina el chequeo del permiso `REQUEST_INSTALL_PACKAGES` en Android.
2. **4.0.0**: fix de soporte SPM en iOS.
3. **4.0.0**: min Flutter 3.41.0 / Dart 3.11.0 (el proyecto cumple: 3.50.1 / 3.14.0).
4. No se observan cambios de API en Dart que afecten el uso actual (`OpenFile.open`, `ResultType.done`, `.message` permanecen).

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1m | Migrar a `open_file 4.0.0` |
| Cambios de código | Ninguno (API compatible) |
| Pruebas | Sin tests nuevos; smoke manual en Android/iOS |
| Documentación de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |
| Rama y PR | Sí; rama `spec-05-p5-1m-migracion-open-file-3-a-4` + PR contra `main` |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `open_file 3.5.11`, mientras la línea soportada es `4.0.0`.
- **Motivación:** Cumplir P5-1m del plan de acción.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `open_file: ^3.5.11` → `^4.0.0`.
  2. Regeneración de `pubspec.lock`.
  3. Verificación de `fvm flutter pub get --enforce-lockfile`.
  4. Verificación de `fvm flutter analyze --fatal-infos` y `fvm flutter test`.
  5. Actualización de `docs/dependency-overrides.md` y `.analisis/plan_accion.md`.
- **Alcance (OUT):** cambios en `_shared_widgets.dart`; widget/provider tests nuevos (P5-2); migración de otras dependencias (P5-1n…P5-1q); cambios de backend; cambios de UX.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `open_file: ^4.0.0`.
- Objetivo 2: `pubspec.lock` resuelve `open_file 4.0.0`; `--enforce-lockfile` exitoso.
- Objetivo 3: `_shared_widgets.dart` compila sin cambios.
- Objetivo 4: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 5: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 6: Sin cambios en contratos con el backend ni en UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump + verificación | `open_file` 4.0.0 resuelto y compilando |
| CI | `pub get --enforce-lockfile` + `analyze` + `test` | Gate verde |
| QA | Smoke manual (descarga y apertura de archivo en Android/iOS) | Comportamiento idéntico al baseline |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar en `pubspec.yaml` la línea `open_file: ^3.5.11` por `open_file: ^4.0.0`.
- RF-2: No modificar constraints de otras dependencias.
- RF-3: Regenerar `pubspec.lock` con `fvm flutter pub get` y commitearlo.
- RF-4: Verificar reproducibilidad con `fvm flutter pub get --enforce-lockfile`.

### 4.2 Código

- RF-5: No modificar `lib/app/pages/common/widgets/_shared_widgets.dart`; la API usada es compatible con 4.0.0.

### 4.3 Documentación

- RF-6: Actualizar `docs/dependency-overrides.md` (entrada P5-1m).
- RF-7: Marcar P5-1m como implementado en `.analisis/plan_accion.md`.

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso.
- RNF-4: Sin cambios en contratos con el backend ni en UX.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (1 línea).
  - `pubspec.lock` (regenerado).
  - `docs/dependency-overrides.md` (entrada P5-1m).
  - `.analisis/plan_accion.md` (marcar P5-1m implementado).
- **Archivos que NO se modifican:**
  - `lib/app/pages/common/widgets/_shared_widgets.dart` (API compatible).
  - `test/` (sin tests de open_file).
- **Dependencias transitivas nuevas:** `open_file_android 1.1.x`, `open_file_ios 1.1.x`, `open_file_platform_interface 1.1.x`, etc. No requieren configuración.

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `open_file: ^3.5.11` → `^4.0.0`.
2. Ejecutar `fvm flutter pub get`.
3. Ejecutar `fvm flutter pub get --enforce-lockfile`.
4. Ejecutar `fvm flutter analyze --fatal-infos`.
5. Ejecutar `fvm flutter test`.
6. Actualizar `docs/dependency-overrides.md` (entrada P5-1m).
7. Marcar P5-1m como implementado en `.analisis/plan_accion.md`.
8. Commit en rama `spec-05-p5-1m-migracion-open-file-3-a-4` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `open_file: ^4.0.0`. ⏳
- CA-2: `pubspec.lock` resuelve `open_file` a `4.0.0`. ⏳
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ⏳
- CA-4: `fvm flutter analyze --fatal-infos` → 0 issues. ⏳
- CA-5: `fvm flutter test` → todos en verde (517 baseline). ⏳
- CA-6: Smoke manual (descarga y apertura de archivo en Android/iOS) sin regresión. ⏳ (pendiente manual)
- CA-7: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1m implementado. ⏳

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Eliminación del chequeo de `REQUEST_INSTALL_PACKAGES` altera apertura de APKs | Baja | Bajo | Smoke manual CA-6 |
| Regresión en `ResultType.done`/`.message` | Baja | Bajo | Spike ya compiló y analizó en verde |

## 10. Fuera de alcance

- Cambios en `_shared_widgets.dart`.
- Widget/provider tests nuevos (P5-2).
- Migración de otras dependencias (P5-1n…P5-1q).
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

**Decisión final de la evaluación:** la migración a `open_file 4.0.0` es recomendable y de riesgo bajo porque el único uso (`OpenFile.open` en `_shared_widgets.dart`) es compatible sin cambios de código, el spike confirmó `analyze` 0 issues y 517/517 tests verdes, y el proyecto ya cumple los requisitos mínimos (Flutter 3.50.1 / Dart 3.14.0).
path: specs/05-p5-1m-migracion-open-file-3-a-4.md