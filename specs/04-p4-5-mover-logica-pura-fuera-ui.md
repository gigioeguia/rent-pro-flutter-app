# SPEC 04 (P4-5) — Mover lógica pura fuera de UI

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1, P4-2, P4-3, P4-4a, P4-4b)
> **Date:** 2026-11-29
> **Objective:** Extraer la lógica pura (calculador de hipoteca y sus modelos, y el formateador de porcentaje) que hoy vive en archivos de UI (`part of` / métodos de `State`) a módulos testeables sin `BuildContext`, sin alterar contratos ni resultados.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `MortgageCalculator` + modelos (part file de vista) | embebido en `_mortgage_calculator.dart` (part `_mortgage_data_model.dart`) | Obligatoria | Bajo | Alto (importable/testable sin UI) | 0.5 día | Mover a `lib/app/core/calculators/mortgage_calculator.dart` |
| `percentFormatter` (método de `_MortgageInputModalState`) | método de State, no reutilizable | Obligatoria | Bajo | Medio (reutilizable, testeable) | 0.25 día | Mover a `_text_formatter.dart` como función top-level |
| `DownPaymentType` (enum con `label(BuildContext)`) | en vista; depende de `BuildContext` | No recomendada mover | Bajo | Bajo | — | Mantener en la vista (UI) |
| `NumberCommaFormatter` / `NumberFormField.defaultFormatter` | ya en helper/widget | Opcional | Bajo | Bajo | — | Sin cambio |
| `formatChatTimestamp` (extension, usa `DateTime.now()`) | en `_type_extensions.dart` | Recomendada (futuro) | Bajo | Bajo | 0.25 día | **Fuera de alcance** de P4-5 (P5); documentado |
| `CurrencyService.symbol` (estado global estático) | campo estático (P4-3) | Opcional | Bajo | Bajo | — | Sin cambio (P5) |

## 1. Contexto y problema

- **Problema:** `MortgageCalculator`, `MortgageCalculatedData`, `YearlyBreakdownData` y `MonthlyData` viven en el archivo part `_mortgage_data_model.dart`, que es parte de la vista `_mortgage_calculator.dart`. Por eso, para usarlos en tests o en otra capa hay que importar el archivo de la vista (anti-patrón UI↔dominio) y se arrastra el árbol de widgets. Además, `percentFormatter` está definido como método de `_MortgageInputModalState`, por lo que no es reutilizable ni testeable de forma aislada. Esto contradice el objetivo de P4-5 ("lógica pura fuera de UI, testeable sin `BuildContext`") y dificulta P4-7/P4-8.
- **Motivación:** Cumplir P4-5 del plan de acción: mover lógica pura a módulos testeables sin `BuildContext`, manteniendo resultados y contratos. Desbloquea tests de modelos (P4-7) y de repositorios (P4-8) sin depender de widgets.
- **Alcance:** (IN) reubicación de `MortgageCalculator` + sus modelos a `lib/app/core/calculators/`; reubicación de `percentFormatter` a `lib/app/core/helpers/_text_formatter.dart`; actualización de imports en la vista y en el test. (OUT) inyección de clock/calendario, reducción de god files, mocking, DI.

## 2. Objetivos

- Objetivo 1: `MortgageCalculator` y sus modelos dejan de ser `part of` de una vista y pasan a un módulo standalone en `lib/app/core/calculators/`.
- Objetivo 2: `percentFormatter` deja de ser método de un `State` y pasa a ser función top-level en helpers, reutilizable sin `BuildContext`.
- Objetivo 3: la vista `_mortgage_calculator.dart` consume ambos desde core/helpers, sin cambios de comportamiento.
- Objetivo 4: el test `test/mortgage_calculator_test.dart` importa el nuevo módulo (no la vista) y sigue en verde (25/25).
- Objetivo 5: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Importa `MortgageCalculator` desde `app/core/calculators/...` | Sin dependencia de widgets/UI |
| Desarrollador | Usa `percentFormatter()` en otro form | Formateador reutilizable |
| Test | Ejecuta `test/mortgage_calculator_test.dart` | 25/25 en verde, importando solo el módulo puro |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| Revisor | Comprueba que no hay `part of` en el módulo movido | Límite UI/dominio respetado |

## 4. Requisitos funcionales

- RF-1: Crear `lib/app/core/calculators/mortgage_calculator.dart` con el contenido íntegro de `_mortgage_data_model.dart` (`MortgageCalculatedData`, `YearlyBreakdownData`, `MonthlyData`, `MortgageCalculator`), sin `part of`, sin imports de Flutter/widgets, solo `dart:math` (ya usado).
- RF-2: Crear barrel `lib/app/core/calculators/calculators.dart` que exporte `mortgage_calculator.dart`.
- RF-3: Añadir `export 'calculators/calculators.dart';` en `lib/app/core/core.dart`.
- RF-4: Eliminar `part '_mortgage_data_model.dart';` de `lib/app/pages/common/pages/property_details/components/mortgage_calculator/_mortgage_calculator.dart` y borrar el archivo `_mortgage_data_model.dart`.
- RF-5: `DownPaymentType` permanece en `_mortgage_calculator.dart` (UI; necesita `BuildContext`/`CurrencyService`).
- RF-6: Mover `percentFormatter` a `lib/app/core/helpers/_text_formatter.dart` como función top-level:
  ```dart
  TextInputFormatter percentFormatter({int decimalDigits = 2}) { … }
  ```
  con el mismo cuerpo actual (regex, rango 0–100, truncado de decimales).
- RF-7: Eliminar el método `percentFormatter` de `_MortgageInputModalState`; el call site `inputFormatters: … [percentFormatter()]` resuelve a la función top-level importada vía helpers (ya exportado por `core.dart`).
- RF-8: No cambiar firmas públicas ni resultados de `MortgageCalculator`, sus modelos ni `percentFormatter`.
- RF-9: Actualizar `test/mortgage_calculator_test.dart` para importar `package:rent_pro_own/app/core/calculators/mortgage_calculator.dart` (o `app/core/core.dart`) en lugar de la vista.
- RF-10 (opcional/recomendado): añadir `test/percent_formatter_p4_5_test.dart` con casos básicos (vacío aceptado, válido aceptado, >100 rechazado, no numérico rechazado, truncado de decimales). Si no se añade, documentar en CA que la verificación fue manual.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos y resultados preservados; no cambia firmas públicas ni UX; `MortgageCalculator` sigue sin `BuildContext`.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.
- RNF-4 (testabilidad): módulo puro sin dependencias de `BuildContext`/i18n/servicios (excepto `math`).
- RNF-5 (alcance): no se añaden dependencias nuevas.

## 6. Flujos principales

### Flujo 1: Reubicación del calculador
1. Se crea `lib/app/core/calculators/mortgage_calculator.dart` con los modelos y `MortgageCalculator`.
2. Se crea el barrel y se exporta desde `core.dart`.
3. Se elimina el `part` y el archivo part de la vista.
4. La vista importa `core.dart` (ya lo hace) y sigue usando `MortgageCalculator`.
5. `fvm flutter analyze` verifica que no hay referencias rotas.

### Flujo 2: Reubicación de percentFormatter
1. Se añade la función top-level en `_text_formatter.dart`.
2. Se elimina el método del `State`.
3. El call site resuelve la función importada.
4. `fvm flutter analyze` verifica.

### Flujo 3: Actualización de tests
1. Se cambia el import en `test/mortgage_calculator_test.dart` al nuevo módulo.
2. Se ejecuta `fvm flutter test test/mortgage_calculator_test.dart`.
3. Resultado esperado: 25/25 en verde.

## 7. Flujos alternativos / casos de error

- Si queda `part '_mortgage_data_model.dart';` tras borrar el archivo → error de compilación `Part file not found`. Mitigación: eliminar el `part` en el mismo cambio.
- Si la vista usaba algún símbolo privado del part (prefijo `_`) → al mover, los privados se vuelven públicos del módulo; verificar que no se rompa encapsulación. `MonthlyData` typedef y clases son públicas; sin privados relevantes.
- Si `percentFormatter` deja de estar disponible en el `State` por sombreado → verificar que el call site use la función top-level (mismo nombre, sin `this.`).
- Si el test importa la vista por otra razón → actualizar a `core/calculators` y, si necesita widgets, mantener import de vista solo para widgets (no aplica).

## 8. Modelo de datos / contratos

- **Archivos nuevos:**
  - `lib/app/core/calculators/mortgage_calculator.dart`
  - `lib/app/core/calculators/calculators.dart`
- **Archivos modificados:**
  - `lib/app/core/core.dart` (añadir export)
  - `lib/app/core/helpers/_text_formatter.dart` (añadir `percentFormatter`)
  - `lib/app/pages/common/pages/property_details/components/mortgage_calculator/_mortgage_calculator.dart` (eliminar `part`, eliminar método `percentFormatter`)
- **Archivos eliminados:**
  - `lib/app/pages/common/pages/property_details/components/mortgage_calculator/_mortgage_data_model.dart`
- **Archivos de test:**
  - `test/mortgage_calculator_test.dart` (cambiar import)
  - (opcional) `test/percent_formatter_p4_5_test.dart`
- **Clases/funciones:** `MortgageCalculatedData`, `YearlyBreakdownData`, `MonthlyData`, `MortgageCalculator` (sin cambio de API); `percentFormatter` (top-level, misma firma).
- **Contratos preservados:** firmas públicas, tipos de retorno, campos de modelos y comportamiento del formateador sin cambios.

## 9. Criterios de aceptación

- [x] CA-1: Existe `lib/app/core/calculators/mortgage_calculator.dart` con `MortgageCalculator` y sus modelos, sin `part of`.
- [x] CA-2: Existe barrel `lib/app/core/calculators/calculators.dart` exportado desde `core.dart`.
- [x] CA-3: `_mortgage_data_model.dart` eliminado y su `part` eliminado de `_mortgage_calculator.dart`.
- [x] CA-4: `percentFormatter` es función top-level en `_text_formatter.dart`; método eliminado del `State`.
- [x] CA-5: `test/mortgage_calculator_test.dart` importa el nuevo módulo y `fvm flutter test test/mortgage_calculator_test.dart` reporta 25/25 en verde.
- [x] CA-6: `fvm flutter analyze --fatal-infos` 0 issues.
- [x] CA-7: `fvm flutter test` en verde (existentes + opcionales).
- [x] CA-8: Sin cambios en resultados del calculador ni del formateador (verificación por tests existentes).
- [x] CA-9: `DownPaymentType` permanece en la vista (documentado en §10).

## 10. Fuera de alcance

- Inyección de clock/calendario en `MortgageCalculator` (años calendario en UI) → reservado; mantener años 1-based (ver p0-5 preguntas abiertas).
- Reducción de god files (`_property_model.dart`, `_tenant_profile_form_fields.dart`, `_property_details.dart`) → P4-9.
- Mocking con mocktail → P4-6.
- Tests de comportamiento de repositorios → P4-8.
- Migración de `NumberFormField.defaultFormatter` / `NumberCommaFormatter` → ya en helpers/widget; sin cambio.
- Determinismo de `formatChatTimestamp` (`DateTime.now()`) → P5.
- Migración de `CurrencyService` a provider Riverpod completo → P5.
- Cambio de `DownPaymentType` fuera de la vista (necesita `BuildContext`).

## 11. Riesgos y dependencias

- **Riesgo:** olvidar eliminar el `part` directive provoca error de compilación. Mitigación: mismo PR, verificado por analyze.
- **Riesgo:** `core.dart` ya exporta helpers; añadir export de calculators debe no duplicar símbolos. Mitigación: nombres únicos.
- **Riesgo:** el test actual importa la vista para obtener `MortgageCalculator`; tras el cambio debe importar el módulo puro. Mitigación: actualizar import en el mismo PR.
- **Riesgo:** `percentFormatter` llamado como método en otros lugares (grep) → actualizar call sites. Mitigación: grep antes de PR.
- **Dependencia:** P4-1/P4-2/P4-3/P4-4 implementados (contratos/DI/paginación) para consistencia, aunque P4-5 no los consume directamente.
- **Dependencia de seguimiento:** P4-6 (mocktail) y P4-7 (tests de modelos) consumirán el módulo puro reubicado.

## 12. Plan de implementación (alto nivel)

- Fase 1: Crear `lib/app/core/calculators/mortgage_calculator.dart` moviendo el contenido de `_mortgage_data_model.dart`.
- Fase 2: Crear barrel `calculators.dart` y exportarlo desde `core.dart`.
- Fase 3: Eliminar `part` y archivo part en la vista.
- Fase 4: Mover `percentFormatter` a `_text_formatter.dart` y eliminar el método del `State`.
- Fase 5: Actualizar imports/call sites (vista, test).
- Fase 6: (Opcional) añadir `test/percent_formatter_p4_5_test.dart`.
- Fase 7: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en sesión: alcance = MortgageCalculator + modelos + percentFormatter; ubicación = `lib/app/core/calculators/`; formateador en `_text_formatter.dart`; tests existentes actualizados; DownPaymentType y clock fuera de alcance.)
- (Pendiente de decisión del mantenedor: ¿añadir tests unitarios para `percentFormatter` en este PR o diferir a P4-7? Recomendación: añadir un test mínimo en este PR para validar la reubicación.)

Revisar el pull request