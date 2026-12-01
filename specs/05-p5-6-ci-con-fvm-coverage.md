# SPEC 05 (P5-6) — CI con FVM + coverage

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1…P5-5)
> **Date:** 2026-12-01
> **Objective:** Consolidar el pipeline de CI para que use de forma coherente el SDK fijado por FVM, reporte y haga cumplir la cobertura actual (15%), publique artefactos con retención definida y documente la protección de rama, alineando toda la documentación (CONTRIBUTING, quality-gates, coverage, makefile) con el estado real del proyecto.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| GitHub Actions (`actions/checkout`, `subosito/flutter-action`, `upload-artifact`) | v4 / v2 | Recomendada | Bajo | Alto (CI) | 0.25 d | Mantener versiones actuales; añadir `permissions` mínimos y `timeout-minutes` |
| FVM | 4.x (global en runner) | Obligatoria | Bajo | Alto (SDK reproducible) | — | Mantener instalación vía `dart pub global activate fvm` + `fvm install` |
| `.fvmrc` | Flutter 3.50.1 | Obligatoria | Bajo | Alto (fuente única) | — | Sin cambios |
| `subosito/flutter-action` | v2 | Recomendada | Bajo | Medio (setup inicial) | — | Mantener; verifica versión contra `.fvmrc` |
| Cobertura (`tool/coverage_report.dart`) | actual | Obligatoria | Bajo | Alto (gate) | 0.25 d | Alinear umbral (15%) en makefile/CONTRIBUTING/quality-gates |
| Branch protection | manual | Opcional | Bajo | Medio (gobernanza) | 0.25 d | Documentar checklist vigente (no automatizar) |
| Codecov/Coveralls | no instalado | Opcional | Medio | Bajo | — | **Fuera de alcance** (artefacto lcov basta) |

## 1. Contexto y problema

- **Problema:** El pipeline ya usa FVM + coverage, pero la documentación y los defaults están desalineados con el estado real: `CONTRIBUTING.md` cita Flutter 3.35.0/Dart 3.9.0 (real: 3.50.1/3.14.0); `makefile` y `docs/quality-gates.md` citan umbral 2% (real: 15%); `docs/coverage.md` lista ratchet desactualizado (2%→3%→10%→30%→60% vs. 15% actual). Esta deriva genera confusión y comandos locales que fallan el gate (`make coverage` con umbral 2% pasa aunque el CI exija 15%).
- **Motivación:** Cumplir P5-6 del plan de acción: "CI con FVM + coverage — Pipeline verde", y cerrar la fase 5 (P5-1…P5-6) con un pipeline reproducible y documentado.
- **Alcance (IN):**
  1. Actualizar `CONTRIBUTING.md` (versiones Flutter/Dart, comandos, umbral de cobertura).
  2. Actualizar `makefile` (default `COVERAGE_THRESHOLD` a 15).
  3. Actualizar `docs/quality-gates.md` (umbral 15%, checklist de branch protection vigente, versiones).
  4. Actualizar `docs/coverage.md` (ratchet plan alineado con 15% actual).
  5. Mejorar `.github/workflows/ci.yml`: `permissions` mínimos, `timeout-minutes`, retención de artefacto de coverage, consistencia FVM (instalar FVM antes de pub get; usar `fvm flutter` en todos los steps), y mantener `quality-gate`.
  6. (Opcional) Añadir badge de CI en `README.md`.
  7. Verificar `fvm flutter analyze --fatal-infos` y `fvm flutter test` en verde (sin cambios de código).
- **Alcance (OUT):** Migración a runners macOS para iOS (ya en `ios-build.yml`), automatización de branch protection vía API, integración con Codecov/Coveralls, cambios de código de producción o tests, cambios en `build.yml` (solo documentación cruzada).

## 2. Objetivos

- Objetivo 1: `CONTRIBUTING.md`, `makefile`, `docs/quality-gates.md` y `docs/coverage.md` reflejan Flutter 3.50.1/Dart 3.14.0 y umbral 15%.
- Objetivo 2: `make coverage` local falla/passa igual que CI (mismo umbral).
- Objetivo 3: `ci.yml` usa FVM de forma consistente, con `permissions` mínimos, timeouts y artefacto de coverage con retención.
- Objetivo 4: checklist de branch protection actualizado y completo en `docs/quality-gates.md`.
- Objetivo 5: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Ejecuta `make coverage` | Mismo umbral que CI (15%) |
| CI | Ejecuta workflow en PR/push | analyze + test + coverage + upload artifact |
| Mantenedor | Configura branch protection en GitHub | Checklist en quality-gates.md |
| Revisor | Consulta docs | Comandos y versiones vigentes |

## 4. Requisitos funcionales

### 4.1 Alineación de documentación

- RF-1: En `CONTRIBUTING.md`, actualizar toolchain a Flutter 3.50.1 / Dart 3.14.0 (reemplazar 3.35.0/3.9.0) en todas las menciones, incluidos comandos de setup y `fvm use`.
- RF-2: En `CONTRIBUTING.md`, actualizar umbral de cobertura de 2% a 15% y la nota de ratchet (2% → 3% → 10% → 30% → 60% → 15% actual, ratchet a 30%/60%).
- RF-3: En `makefile`, cambiar `COVERAGE_THRESHOLD ?= 2` a `COVERAGE_THRESHOLD ?= 15`.
- RF-4: En `docs/quality-gates.md`, actualizar umbral de cobertura de 2% a 15% y la sección de ratchet; actualizar checklist de branch protection (marcar lo ya aplicado si corresponde, mantener pasos manuales).
- RF-5: En `docs/coverage.md`, actualizar el plan de ratchet para reflejar el estado actual (15% global; ratchet a 30%/60% críticos en P5-3 posterior).
- RF-6: (Opcional) Añadir badge de CI en `README.md` apuntando al workflow.

### 4.2 Mejoras a ci.yml

- RF-7: Añadir bloque `permissions: contents: read` a nivel de workflow (principio de mínimo privilegio).
- RF-8: Añadir `timeout-minutes: 20` al job `analyze-and-test`.
- RF-9: Asegurar que todos los steps de Flutter usen FVM (`$HOME/.pub-cache/bin/fvm flutter ...`), incluyendo `flutter pub get` (ya usa `--enforce-lockfile`).
- RF-10: Subir el artefacto de coverage con `retention-days: 14` (o similar) y nombre estable.
- RF-11: Mantener el job `quality-gate` con `if: always()` y la verificación de `analyze-and-test.result`.
- RF-12: Mantener la verificación de versión (`.fvmrc` vs `flutter --version`) y la verificación de material de firma.
- RF-13: Documentar en `docs/quality-gates.md` los cambios aplicados y la versión de actions usadas.

### 4.3 Verificación

- RF-14: Ejecutar `fvm flutter analyze --fatal-infos` (0 issues).
- RF-15: Ejecutar `fvm flutter test` (verde).
- RF-16: Ejecutar `make coverage-check` (o `make coverage`) con umbral 15% y confirmar que pasa (cobertura real ≥15%).
- RF-17: Revisar que no se modificó código bajo `lib/` ni `test/`.

## 5. Requisitos no funcionales

- RNF-1: Sin cambios de código de producción ni tests; solo CI y documentación.
- RNF-2: Mantener compatibilidad con `make coverage` / `make coverage-check`.
- RNF-3: No romper el gate existente (`quality-gate`).
- RNF-4: Cambios incrementales y revisables.

## 6. Flujos principales

### Flujo 1: PR a main
1. Se abre PR → CI ejecuta analyze + test + coverage.
2. Si algún step falla, `quality-gate` falla y bloquea el merge.
3. Si todo pasa, el artefacto de coverage se sube (retención 14 días).

### Flujo 2: Desarrollo local
1. El desarrollador ejecuta `make coverage` (umbral 15%).
2. El resultado local coincide con CI.

### Flujo 3: Configuración de branch protection
1. El mantenedor sigue el checklist en `docs/quality-gates.md`.
2. Marca `quality-gate` como required.

## 7. Flujos alternativos / casos de error

- Si la cobertura cae por debajo de 15%, el gate falla; el desarrollador debe añadir tests o justificar un ratchet.
- Si FVM no está instalado localmente, `fvm` falla; el desarrollador debe ejecutar `dart pub global activate fvm && fvm install`.

## 8. Estructura esperada (contrato de cambios)

Archivos a modificar:
- `.github/workflows/ci.yml`
- `CONTRIBUTING.md`
- `makefile`
- `docs/quality-gates.md`
- `docs/coverage.md`
- (opcional) `README.md`

Archivos NO modificados: `lib/**`, `test/**`.

## 9. Criterios de aceptación

- [x] CA-1: `CONTRIBUTING.md` cita Flutter 3.50.1 / Dart 3.14.0 y umbral 15%.
- [x] CA-2: `makefile` tiene `COVERAGE_THRESHOLD ?= 15`.
- [x] CA-3: `docs/quality-gates.md` cita umbral 15% y checklist de branch protection actualizado.
- [x] CA-4: `docs/coverage.md` ratchet plan alineado (15% actual).
- [x] CA-5: `ci.yml` tiene `permissions`, `timeout-minutes`, artefacto con retención, FVM consistente.
- [x] CA-6: `make coverage` (o `make coverage-check`) pasa con umbral 15%.
- [x] CA-7: `fvm flutter analyze --fatal-infos` 0 issues.
- [x] CA-8: `fvm flutter test` pasa.
- [x] CA-9: No se modificó `lib/` ni `test/`.

## 10. Fuera de alcance

- Automatización de branch protection vía API.
- Integración con Codecov/Coveralls.
- Cambios en `build.yml` / `ios-build.yml` (solo documentación cruzada).
- Cambios de código o tests.

## 11. Riesgos y dependencias

- **Riesgo 1:** Actualizar ci.yml puede romper el pipeline si la sintaxis es inválida. Mitigación: validar con `actionlint` si está disponible, y revisar YAML.
- **Riesgo 2:** Cambiar el umbral del makefile afecta a desarrolladores con cobertura local baja. Mitigación: el umbral real ya es 15% en CI; se alinea lo local.
- **Dependencia 1:** P5-3 (cobertura por módulo) debe estar implementado (✅ cerrado).

## 12. Plan de implementación (alto nivel)

- **Fase 1 (0.5 d):** Actualizar CONTRIBUTING.md, makefile, quality-gates.md, coverage.md.
- **Fase 2 (0.5 d):** Mejorar ci.yml (permissions, timeout, retención, FVM consistente).
- **Fase 3 (0.25 d):** Ejecutar make coverage, analyze, test; verificar.
- **Fase 4 (0.25 d):** Revisión final y (opcional) badge en README.

## 13. Preguntas abiertas

- ¿Se desea añadir badge de CI en README.md? (Propuesta: sí, opcional.)
- ¿Se desea `actionlint` en CI para validar workflows? (Propuesta: fuera de alcance.)

---
**Nota:** Esta spec no introduce cambios de código de producción. Toda la implementación es CI y documentación. Al aprobarse, crear la rama `spec-05-p5-6-ci-con-fvm-coverage` y ejecutar el plan de §12.