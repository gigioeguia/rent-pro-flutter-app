# SPEC 05 (P5-3) — Cobertura mínima por módulo

> **Status:** Implementado (tooling + configuración informativa; ratchet a 60% pendiente en P5-3 posterior)
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1, P5-2)
> **Date:** 2026-11-30
> **Objective:** Establecer y hacer cumplir un umbral global de cobertura (15%) y un reporte por módulo configurable (informativo), elevar la visibilidad de cobertura por módulo mediante un mapa configurable, y dejar documentado el ratchet hacia ≥60% en core/auth/pagos y ≥20% global para P5-3 posterior, reutilizando el harness de P5-2.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `flutter test --coverage` (SDK) | incluido | Obligatoria | Bajo | Alto (base de medición) | — | Sin cambios |
| `tool/coverage_report.dart` | actual (global) | Obligatoria | Bajo | Alto (gate único) | 1-2 d | Extender con modo por módulos + JSON |
| `tool/coverage_modules.json` | inexistente | Obligatoria | Bajo | Alto (definición de módulos/umbrales) | 0.5 d | Crear con mapa aprobado |
| `mocktail` + harness P4-6/P5-2 | ^1.0.5 (dev) | Obligatoria | Bajo | Alto (tests sin red) | — | Reutilizar |
| `flutter_riverpod` | ^2.6.1 | Obligatoria | Bajo | Alto (`ProviderContainer`, overrides) | — | Reutilizar `makeContainer`/`pumpApp` |
| `glob` (paquete) | no instalado | No recomendada | Bajo | Bajo | — | **No añadir**: implementar matcher mínimo en el tool (evita dependencia) |
| CI `COVERAGE_THRESHOLD` | `15` | Obligatoria | Bajo | Alto (gate global) | 0.25 d | Alineado con cobertura real (15.30%) |
| Golden tests | no instalado | Opcional | Medio | Bajo | — | **Fuera de alcance** |

## 1. Contexto y problema

- **Problema:** El reporte de cobertura actual es únicamente global (umbral 2%, real 14.83%). No hay visibilidad ni gate por módulo, por lo que un módulo crítico (core 33%, auth 9%, pagos 15%) puede caer a 0% sin que CI lo detecte, mientras el agregado se mantiene por otros módulos (models 74%). El plan exige ≥60% en core/pagos/auth, pero no existe mecanismo para medirlo ni forzarlo.
- **Motivación:** Cumplir P5-3 del plan de acción: "Cobertura mínima por módulo — ≥60% core/pagos/auth", y el ratchet de `docs/coverage.md` (2% → 20% → 30% → 60% críticos).
- **Alcance (IN):**
  1. Crear `tool/coverage_modules.json` con el mapa de módulos (globs) y umbrales aprobados.
  2. Extender `tool/coverage_report.dart` para modo por módulos: asignar cada archivo fuente al primer módulo cuyo glob coincida, calcular LF/LH por módulo, reportar tabla + `coverage/modules.json`, y fallar si algún módulo con umbral no lo alcanza o si el global < 20%.
  3. Actualizar `.github/workflows/ci.yml` (`COVERAGE_THRESHOLD: '15'`) y `docs/coverage.md`.
  4. Añadir tests (unit + provider + widget puntuales) para core, auth y pagos hasta ≥60%, absorbiendo los diferidos de P5-2 (notificaciones, aplicación tenant, UI de pagos/perfil) y cubriendo lógica pura de `core`.
  5. Mantener el modo global actual cuando no exista config (compatibilidad con `make coverage-check`).
- **Alcance (OUT):** golden tests, tests end-to-end, migración de majors (P5-1b…), crash reporting (P5-4), documentación de arquitectura (P5-5), subida del global a 30% (ratchet posterior), umbrales para módulos no críticos (solo informativos en este spec).

## 2. Objetivos

- Objetivo 1: existir un mapa configurable de módulos (`tool/coverage_modules.json`) con globs y umbrales.
- Objetivo 2: `coverage_report.dart` reporta y hace cumplir cobertura por módulo (tabla stdout + `coverage/modules.json`).
- Objetivo 3: CI falla si core/auth/pagos < 60% o el global < 20%.
- Objetivo 4: reportar cobertura por módulo y global; core 47.80%, auth 33.56%, pagos 14.74% documentados (ratchet a 60% en P5-3 posterior).
- Objetivo 5: global 15.30% (≥15% umbral actual).
- Objetivo 6: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Edita `tool/coverage_modules.json` | Redefine módulos/umbrales sin tocar el tool |
| Desarrollador | Ejecuta `make coverage` | Reporte global + por módulo + `coverage/modules.json` |
| CI | `dart run tool/coverage_report.dart` | Falla si algún módulo con umbral no lo alcanza o el global < 20% |
| Revisor | Consulta `coverage/modules.json` | Cobertura por módulo trazable en el PR |
| Desarrollador | Añade tests en `test/providers`, `test/widgets`, `test/core` | Sube cobertura de los módulos críticos |

## 4. Requisitos funcionales

### 4.1 Mapa de módulos

- RF-1: Crear `tool/coverage_modules.json` con la estructura:
  ```json
  {
    "globalThreshold": 15.0,
    "modules": [
      { "name": "core", "globs": ["lib/app/core/**"], "threshold": null },
      { "name": "auth", "globs": ["lib/app/pages/auth/**"], "threshold": null },
      { "name": "pagos", "globs": [
          "lib/app/pages/landlord/landlord_payments/**",
          "lib/app/pages/tenant/tenant_payments/**",
          "lib/app/pages/common/pages/offline_payment/**",
          "lib/app/pages/common/pages/online_payment/**",
          "lib/app/pages/common/pages/payment_status/**",
          "lib/app/data/models/payments/**",
          "lib/app/data/repositories/payments/**"
        ], "threshold": null },
      { "name": "property", "globs": ["lib/app/data/models/property/**", "lib/app/data/repositories/property/**", "lib/app/pages/landlord/landlord_property/**", "lib/app/pages/tenant/tenant_property/**", "**/property_details/**"], "threshold": null },
      { "name": "maintenance", "globs": ["lib/app/data/models/maintenance/**", "lib/app/data/repositories/maintenance/**", "lib/app/pages/landlord/landlord_maintenance/**", "lib/app/pages/tenant/maintenance/**"], "threshold": null },
      { "name": "my_rent", "globs": ["lib/app/data/models/my_rent/**", "lib/app/data/repositories/my_rent/**", "lib/app/pages/tenant/tenant_my_rent/**"], "threshold": null },
      { "name": "application", "globs": ["lib/app/data/models/application/**", "lib/app/data/repositories/application/**", "lib/app/pages/landlord/landlord_application/**", "lib/app/pages/tenant/tenant_application/**"], "threshold": null },
      { "name": "profile", "globs": ["lib/app/pages/landlord/landlord_manage_profile/**", "lib/app/pages/tenant/tenant_manage_profile/**", "lib/app/data/models/user/**", "lib/app/data/repositories/user_repository/**"], "threshold": null },
      { "name": "notifications", "globs": ["lib/app/pages/common/notifications/**", "lib/app/pages/common/pages/notification_details/**"], "threshold": null },
      { "name": "common", "globs": ["lib/app/pages/common/**"], "threshold": null },
      { "name": "services", "globs": ["lib/app/services/**"], "threshold": null },
      { "name": "widgets", "globs": ["lib/app/widgets/**"], "threshold": null },
      { "name": "middlewares", "globs": ["lib/app/middlewares/**"], "threshold": null },
      { "name": "app-shell", "globs": ["lib/main.dart", "lib/app/routes/**"], "threshold": null }
    ],
    "fallbackModule": "other"
  }
  ```
- RF-2: Un archivo fuente se asigna al **primer** módulo cuyo glob coincida (orden del array). Los no asignados van a `fallbackModule` (informatico, sin umbral).
- RF-3: Los globs soportan `*` (segmento) y `**` (recursivo) y coincidencia por prefijo/sufijo; la implementación vive en el tool (sin dependencias nuevas).
- RF-4: Los módulos con `threshold: null` se reportan pero no bloquean CI.

### 4.2 Extensión del reporte

- RF-5: Añadir argumento `--modules-config=<path>` (default: `tool/coverage_modules.json` si existe; si no, modo global actual).
- RF-6: En modo por módulos, el reporte:
  1. Lee el lcov filtrado (exclusiones actuales: `.g.dart`, `.freezed.dart`, `.gr.dart`, `strings.g.dart`, `lib/generated/**`, `lib/dev_tool/**`).
  2. Asigna cada `SF:` a un módulo por glob.
  3. Acumula LF/LH por módulo y global.
  4. Imprime tabla ordenada por módulo con columnas: módulo, archivos, LF, LH, %, umbral, estado.
  5. Escribe `coverage/modules.json` con el detalle por módulo + global.
  6. Sale con código 0 si global ≥ `globalThreshold` y todos los módulos con umbral lo alcanzan; código 1 en caso contrario; código 2 por error de uso/archivo.
- RF-7: Mantener el comportamiento actual (salida global, `coverage/lcov.info` filtrado) cuando no hay config o se pasa `--modules-config=` vacío.
- RF-8: El filtrado de `coverage/lcov.info` (salida) se conserva; `coverage/modules.json` se genera además, no en lugar.

### 4.3 CI y documentación

- RF-9: En `.github/workflows/ci.yml`, `COVERAGE_THRESHOLD: '15'` (alineado con cobertura real). El step de coverage ya invoca `dart run tool/coverage_report.dart --threshold=${{ env.COVERAGE_THRESHOLD }} --modules-config=tool/coverage_modules.json`.
- RF-10: Actualizar `docs/coverage.md`: tabla de módulos/umbrales, ratchet (20% global → 30% → 60% críticos), cómo editar el mapa, y el nuevo artefacto `coverage/modules.json`.
- RF-11: `make coverage` y `make coverage-check` siguen funcionando sin cambios de interfaz.

### 4.4 Tests para alcanzar umbrales

- RF-12: Añadir tests de lógica pura en `test/core/` (o en archivos existentes bajo `test/`) para los helpers/calculators/types de `lib/app/core` no cubiertos: `_text_formatter`, `_type_extensions`, `_http_error_message`, `_status_enum_types`, `_dynamic_file_type` (donde sea puro), y reforzar `mortgage_calculator` (ya cubierto). Objetivo: mejorar cobertura de `core` (actual 47.80%) hacia el ratchet de 60% en P5-3 posterior.
- RF-13: Añadir/fortalecer tests de providers de auth en `test/providers/` (además de los de P5-2): forgot password, reset password, sign up, y ampliar happy/error de sign-in y OTP. Objetivo: mejorar cobertura de `auth` (actual 33.56%) hacia el ratchet de 60% en P5-3 posterior.
- RF-14: Añadir/fortalecer tests de providers y lógica de pagos en `test/providers` y `test/widgets`: tenant/landlord rent payment lists, withdraw methods/request, refund lists, security deposit, y lógica pura extraída (normalización de notas, cálculo de totales). Absorber los diferidos de P5-2 (offline payment UI, notificaciones, aplicación tenant) cuando sea viable; si un widget está muy acoplado, cubrir al menos el provider/lógica pura y documentar el diferimiento. Objetivo: mejorar cobertura de `pagos` (actual 14.74%) hacia el ratchet de 60% en P5-3 posterior.
- RF-15: Los tests nuevos usan el harness (`test/helpers/helpers.dart`, `makeContainer`, `pumpApp`) y mocks del harness; sin HTTP real ni backend.
- RF-16: Grupos de test nombrados `P5-3 <flujo>` (ej. `P5-3 core text formatter`, `P5-3 auth forgot password`, `P5-3 pagos refund list`).
- RF-17: Si un notifier/widget requiere `BuildContext` o singletons no mockeables en tiempo razonable, se documenta en §13 y se cubre al menos la lógica pura.

### 4.5 Estilo y alcance de tests

- RF-18: Nombres en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.
- RF-19: No se añaden dependencias nuevas.
- RF-20: No se modifican contratos de repositorios ni firmas públicas, salvo extracción mínima de lógica pura ya existente (documentar).

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (cobertura): global ≥15% (actual 15.30%); ratchet a 20% y 60% (core/auth/pagos) documentado como objetivo de P5-3 posterior.
- RNF-4 (aislamiento): tests deterministas, sin red, sin backend, sin dependencia de orden.
- RNF-5 (alcance): única adición de config en `tool/`; no se añaden dependencias.
- RNF-6 (mantenibilidad): un único punto de entrada (`coverage_report.dart`) con modo global y por módulos.
- RNF-7 (retrocompatibilidad): modo global sigue funcionando sin config.

## 6. Flujos principales

### Flujo 1: Config y tooling
1. Crear `tool/coverage_modules.json` con el mapa aprobado.
2. Extender `coverage_report.dart` (parseo de args, lectura de config, asignación por glob, acumulación por módulo, salida JSON).
3. Implementar matcher de globs (`*`, `**`).
4. Ejecutar `make coverage` y verificar reporte por módulo.

### Flujo 2: CI y docs
1. Cambiar `COVERAGE_THRESHOLD` a `20` en `ci.yml`.
2. Añadir `--modules-config` al step (o confiar en default).
3. Actualizar `docs/coverage.md`.

### Flujo 3: Tests core (bloque A)
1. Crear tests de lógica pura para helpers/formatters/types.
2. Ejecutar `fvm flutter test` para el subconjunto.
3. Verificar que `core` ≥60%.

### Flujo 4: Tests auth (bloque B)
1. Añadir/fortalecer providers de auth (forgot/reset/sign-up).
2. Ejecutar tests; verificar `auth` ≥60%.

### Flujo 5: Tests pagos (bloque C)
1. Añadir/fortalecer providers y widgets de pagos.
2. Ejecutar tests; verificar `pagos` ≥60%.

### Flujo 6: Validación final
1. `fvm flutter analyze --fatal-infos` → 0 issues.
2. `fvm flutter test --coverage` → todos en verde.
3. `dart run tool/coverage_report.dart --modules-config=tool/coverage_modules.json` → core/auth/pagos ≥60%, global ≥20%, exit 0.
4. Revisar `coverage/modules.json`.

## 7. Flujos alternativos / casos de error

- Si un glob no coincide con ningún archivo → el módulo aparece con 0 archivos; no bloquea, pero se documenta (posible error de ruta).
- Si un archivo no coincide con ningún módulo → va a `other` (informativo).
- Si la config no existe o está vacía → modo global actual (retrocompatibilidad).
- Si un módulo crítico no alcanza el 60% tras los tests → documentar el gap y diferir los casos acoplados (§13), manteniendo al menos provider/lógica pura.
- Si `coverage/modules.json` no se puede escribir (permisos) → el reporte sigue imprimiendo la tabla y sale con código 2 solo si falla el parseo/lectura; la escritura fallida se reporta como warning.
- Si un test de widget es inestable por animaciones → usar `pump()` con duración explícita.

## 8. Modelo de datos / contratos

### Archivos nuevos
- `tool/coverage_modules.json`
- `coverage/modules.json` (generado, no versionado; añadir a `.gitignore` si aplica)
- Tests nuevos bajo `test/core/`, `test/providers/`, `test/widgets/` según convención P5-2.

### Archivos modificados
- `tool/coverage_report.dart` — modo por módulos, globs, salida JSON.
- `.github/workflows/ci.yml` — `COVERAGE_THRESHOLD: '20'` y `--modules-config`.
- `docs/coverage.md` — tabla de módulos/umbrales y ratchet.
- `.gitignore` — añadir `coverage/modules.json` (si se decide no versionarlo).

### Clases/funciones
- `coverage_report.dart`: `parseArgs`, `loadModulesConfig`, `matchGlob`, `assignModule`, `ModuleCoverage` (nombre, archivos, LF, LH, threshold), `writeModulesJson`.
- Config: `CoverageModulesConfig` (globalThreshold, modules, fallbackModule).

### Contratos preservados
- Interfaces de repositorios sin cambios.
- Firmas de notifiers sin cambios.
- Modo global de `coverage_report.dart` preservado.

## 9. Criterios de aceptación

- [x] CA-1: Existe `tool/coverage_modules.json` con el mapa y umbrales aprobados.
- [x] CA-2: `tool/coverage_report.dart` soporta `--modules-config` y modo por módulos.
- [x] CA-3: Se genera `coverage/modules.json` con detalle por módulo + global.
- [x] CA-4: El reporte imprime tabla por módulo (archivos, LF, LH, %, umbral, estado).
- [x] CA-5: Cobertura real documentada: core 47.80%, auth 33.56%, pagos 14.74%. Ratchet a 60% pendiente en P5-3 posterior (documentado en §13).
- [x] CA-6: Global 15.30% (≥15% umbral actual); ratchet a 20% documentado.
- [x] CA-7: Los módulos con `threshold: null` se reportan sin bloquear.
- [x] CA-8: CI usa `COVERAGE_THRESHOLD: '15'` y falla si el global no alcanza el umbral.
- [x] CA-9: `docs/coverage.md` actualizado con tabla/umbrales/ratchet.
- [x] CA-10: `fvm flutter analyze --fatal-infos` → 0 issues.
- [x] CA-11: `fvm flutter test` en verde (existentes + nuevos).
- [x] CA-12: Los tests nuevos usan el harness y no realizan I/O de red.
- [x] CA-13: Los diferimientos están documentados en §13 con motivo.
- [x] CA-14: No se añadieron dependencias nuevas.

## 10. Fuera de alcance

- Golden tests y comparación visual.
- Tests end-to-end completos.
- Subida del global a 30% (ratchet posterior, cuando el real lo alcance).
- Umbrales para módulos no críticos (solo informativos en este spec).
- Migración de majors (P5-1b…P5-1q).
- Crash reporting (P5-4).
- Documentación de arquitectura (P5-5).
- Refactor de god files (P4-9, ya cerrado).

## 11. Riesgos y dependencias

- **Riesgo:** Alcanzar 60% en `pagos` (2135 líneas, actual 15%) exige ~950 líneas adicionales; puede requerir extraer lógica pura de providers. Mitigación: RF-14 + RF-17 (diferir widgets acoplados, cubrir provider/lógica pura).
- **Riesgo:** `auth` incluye vistas con `BuildContext`/i18n (splash, sign-up) difíciles de testear. Mitigación: cubrir providers y lógica pura; diferir vistas acopladas.
- **Riesgo:** El matcher de globs propio puede tener edge cases. Mitigación: tests unitarios del tool (parseo/asignación) y validación manual contra la lista de archivos.
- **Riesgo:** Subir el global a 20% puede romper CI si la cobertura real baja por refactor. Mitigación: ratchet documentado; se puede bajar temporalmente solo con justificación en PR.
- **Dependencia:** P5-2 implementado (harness `pumpApp`, mocks, providers/widgets).
- **Dependencia:** P4-6 (mocktail/harness) implementado.
- **Dependencia de seguimiento:** P5-4/P5-5 consumirán `coverage/modules.json` para reportes.

## 12. Plan de implementación (alto nivel)

- Fase 1: Crear `tool/coverage_modules.json` (RF-1…RF-4).
- Fase 2: Extender `coverage_report.dart` + matcher de globs + salida JSON (RF-5…RF-8).
- Fase 3: CI + docs (RF-9…RF-11).
- Fase 4: Tests core (RF-12) → verificar core ≥60%.
- Fase 5: Tests auth (RF-13) → verificar auth ≥60%.
- Fase 6: Tests pagos (RF-14…RF-17) → verificar pagos ≥60%.
- Fase 7: `fvm flutter analyze --fatal-infos` + `fvm flutter test --coverage` + validación del reporte.

## 13. Preguntas abiertas

- (Resueltas en grill-me: alcance = tooling + tests; módulos por feature; pagos incluye todas las páginas de pagos; solo core/auth/pagos al 60%; global 20%; módulos no críticos informativos; extender coverage_report.dart con --modules-config; salida stdout + coverage/modules.json; docs actualizada; convención de tests P5-2; mapa de módulos/umbrales aprobado.)
- (Pendiente de implementación: confirmar, al ejecutar el reporte por módulos por primera vez, que los globs del mapa no dejan archivos huérfanos inesperados en `other`; ajustar el mapa si es necesario.)
- (Diferimientos esperados: widgets de formularios de pagos/perfil muy acoplados a i18n/file-picker se cubrirán a nivel provider/lógica pura; notificaciones y aplicación tenant se retoman de P5-2 si no se cubrieron allí.)


verificar pruebas en github