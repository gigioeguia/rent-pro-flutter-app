# SPEC 04 (P4-7) — Tests de modelos (parsing validado)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1, P4-2, P4-3, P4-4a, P4-4b, P4-5, P4-6)
> **Date:** 2026-11-29
> **Objective:** Agregar tests de parsing para todos los modelos de `lib/app/data/models` (≈102 clases en 29 archivos fuente), validando mapeo de campos con JSON representativo y ausencia de crashes con mapa vacío/null, corrigiendo mínimamente los modelos que lancen en esos casos, sin añadir fixtures JSON ni helpers nuevos.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Modelos (`fromJson`) | 99 factories, 102 clases, 8 `toJson` | Obligatoria | Bajo | Alto (parsing validado, detección de crashes null) | 3-5 días | Tests por módulo en `test/models/` |
| Fixtures JSON | inexistentes | Opcional | Bajo | Medio | — | **Fuera de alcance** (maps inline) |
| Helpers de test para modelos | inexistentes | No recomendada | Bajo | Bajo | — | **Fuera de alcance** (P4-7); reutilizar patrón inline |
| Hardening de modelos (null-guards) | inconsistente (`DateTime.parse(null)` en varios) | Recomendada | Bajo | Alto (evitar crashes en parsing real) | 1-2 días | Corrección mínima cuando un test lo exija |
| `toJson` | 8 modelos | Opcional | Bajo | Bajo | 0.5 día | Testear solo donde ya existe |
| Cobertura | umbral 2% | Opcional | Bajo | Bajo | — | **Sin cambio** (P5-3) |

## 1. Contexto y problema

- **Problema:** Existen ~102 clases de modelo con `fromJson`, pero no hay tests que validen el mapeo ni la robustez ante JSON vacío/null. Varios `fromJson` acceden a campos sin null-guard (p. ej. `DateTime.parse(json["..."])`), por lo que un payload parcial del backend puede provocar crashes en runtime. Tampoco se verifica que los campos se mapeen correctamente (nombres de clave, anidamiento).
- **Motivación:** Cumplir P4-7 del plan de acción: "Tests de modelos — Parsing validado". Detectar regresiones de parsing y endurecer los modelos de forma mínima.
- **Alcance (IN):**
  1. Crear un archivo de test por módulo de modelo bajo `test/models/` (10 archivos), cubriendo todas las clases de cada módulo.
  2. Cada test valida: (a) happy path con JSON representativo verificando campos clave; (b) `fromJson({})` / `fromJson` con mapa vacío no lanza.
  3. Testear `toJson()` (round-trip básico) en los 8 modelos que ya lo implementan.
  4. Corregir mínimamente los modelos que lancen en (b) (null-guards acotados).
- **Alcance (OUT):** fixtures JSON en archivos, helpers nuevos en `test/helpers/`, refactor de god files (P4-9), añadir `toJson` a modelos que no lo tienen, cambios de UX o lógica de negocio, subida de umbral de cobertura (P5-3).

## 2. Objetivos

- Objetivo 1: existir un test de parsing para cada clase de modelo con `fromJson` (≈102 clases).
- Objetivo 2: cada test valida happy path (campos clave) + caso vacío sin crash.
- Objetivo 3: los 8 modelos con `toJson` tienen test de serialización básica.
- Objetivo 4: los modelos que lancen con mapa vacío se corrigen mínimamente (null-guards).
- Objetivo 5: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Añade un campo a un modelo | El test de parsing detecta si rompe el mapeo |
| Desarrollador | Recibe payload parcial del backend | `fromJson` no lanza (null-guards) |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| Revisor | Consulta `test/models/` | Cobertura de parsing documentada por módulo |

## 4. Requisitos funcionales

### 4.1 Estructura de archivos

- RF-1: Crear directorio `test/models/`.
- RF-2: Crear 10 archivos de test, uno por módulo:
  - `test/models/application_model_test.dart` (cubre `_application_details_model.dart`)
  - `test/models/common_model_test.dart` (cubre `common_model.dart`, `_contact_us_model.dart`, `_notification_model.dart`, `_summer_note_model.dart`)
  - `test/models/invoice_model_test.dart`
  - `test/models/landlord_model_test.dart` (cubre `landlord_models.dart`, `_labor_details_model.dart`, `_landlord_dashboard_model.dart`, `_subscription_plan_model.dart`, `_tenancy_agreement_model.dart`, `_tenant_details_model.dart`, `_withdraw_method_model.dart`)
  - `test/models/maintenance_model_test.dart`
  - `test/models/my_rent_model_test.dart`
  - `test/models/paginated_list_model_test.dart`
  - `test/models/payments_model_test.dart` (cubre `payments_model.dart`, `_offline_payment_method_model.dart`, `_refund_request_details_model.dart`, `_rent_payment_details_model.dart`, `_security_deposit_details_model.dart`)
  - `test/models/property_model_test.dart` (cubre `_property_model.dart`, `_property_get_model.dart`, `_facility_amenity_model.dart`)
  - `test/models/user_model_test.dart` (cubre `user_model.dart`, `_country_list_model.dart`, `_signin_model.dart`, `_submit_otp_model.dart`)
- RF-3: Cada archivo usa `group('<Módulo> models (P4-7)', () { ... })` y un `test(...)` por clase principal.

### 4.2 Happy path

- RF-4: Para cada clase con `fromJson`, incluir al menos un test que:
  1. Construya un `Map<String, dynamic>` representativo con las claves usadas por el modelo.
  2. Llame `Model.fromJson(json)`.
  3. Verifique al menos 2 campos clave (valores esperados) con `expect`.
- RF-5: Los maps se definen inline en el test (no archivos JSON).
- RF-6: Cuando un modelo tenga clases anidadas, el test del contenedor verifica que el anidado se parsea (ej. `UserModel` → `User`).

### 4.3 Caso vacío / null

- RF-7: Para cada clase con `fromJson`, incluir un test `fromJson({})` (o el mapa mínimo que el modelo requiera para no lanzar) que verifique que no lanza:
  ```dart
  expect(() => Model.fromJson({}), returnsNormally);
  ```
- RF-8: Si el modelo requiere una clave para no lanzar (p. ej. lista anidada), usar el mapa mínimo y documentar en un comentario de una línea.

### 4.4 toJson (solo donde existe)

- RF-9: Para los 8 modelos que implementan `toJson`, añadir un test que:
  1. Instancie el modelo (constructor o `fromJson`).
  2. Llame `toJson()`.
  3. Verifique que el resultado es `Map<String, dynamic>` y contiene al menos una clave esperada.

### 4.5 Hardening mínimo

- RF-10: Si un test de caso vacío falla porque `fromJson` lanza (p. ej. `DateTime.parse(null)`), corregir el modelo añadiendo un null-guard mínimo:
  ```dart
  field: json["field"] == null ? null : DateTime.parse(json["field"]),
  ```
- RF-11: Las correcciones se limitan a null-guards en `fromJson`; no se refactorizan nombres, estructuras ni se añaden `toJson`.
- RF-12: Documentar cada corrección de modelo en el PR (lista en el mensaje de commit o en el spec §11).

### 4.6 Estilo

- RF-13: Nombres en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.
- RF-14: No importar `mocktail` ni helpers de `test/helpers/` en los tests de modelos (son tests puros de parsing).
- RF-15: Imports relativos al paquete (`package:rent_pro_own/...`) o relativos al test (`../...`) según convención existente; preferir `package:` para modelos.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; no cambia firmas públicas de repositorios.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.
- RNF-4 (testabilidad): tests puros, sin `BuildContext`, sin I/O, sin dependencias de red.
- RNF-5 (alcance): no se añaden dependencias nuevas; no se sube el umbral de cobertura.
- RNF-6 (mantenibilidad): un archivo por módulo; grupos claros por clase.

## 6. Flujos principales

### Flujo 1: Creación de tests por módulo
1. Crear `test/models/<modulo>_model_test.dart`.
2. Importar los modelos del módulo.
3. Añadir `group` por módulo y tests por clase.
4. `fvm flutter test test/models/<modulo>_model_test.dart` pasa.

### Flujo 2: Hardening mínimo
1. Ejecutar el test de caso vacío.
2. Si lanza, añadir null-guard en el `fromJson` del modelo.
3. Re-ejecutar hasta verde.

### Flujo 3: toJson
1. Para los 8 modelos con `toJson`, añadir test de serialización.
2. Verificar que no lanza y contiene claves esperadas.

### Flujo 4: Validación final
1. `fvm flutter analyze --fatal-infos` 0 issues.
2. `fvm flutter test` en verde (existentes + nuevos).

## 7. Flujos alternativos / casos de error

- Si un modelo requiere una lista no-null para no lanzar (p. ej. `List.from(json["data"]!)`) → usar el mapa mínimo que incluya esa clave con `[]` y documentar en comentario de una línea.
- Si un modelo usa `DateTime.parse` sin guard → corrección mínima (RF-10).
- Si un modelo tiene clases `part` con dependencias de `BuildContext` o i18n → no son modelos puros; excluirlos del alcance y documentar en §10.
- Si un test de happy path falla por tipo incorrecto en el map inline → corregir el map, no el modelo, salvo que el modelo tenga un bug real (entonces corregir modelo y documentar).
- Si `fromJson` es privado o no existe para una clase → omitir esa clase y documentar.

## 8. Modelo de datos / contratos

### Archivos nuevos
- `test/models/application_model_test.dart`
- `test/models/common_model_test.dart`
- `test/models/invoice_model_test.dart`
- `test/models/landlord_model_test.dart`
- `test/models/maintenance_model_test.dart`
- `test/models/my_rent_model_test.dart`
- `test/models/paginated_list_model_test.dart`
- `test/models/payments_model_test.dart`
- `test/models/property_model_test.dart`
- `test/models/user_model_test.dart`

### Archivos modificados (solo si se requiere hardening)
- Archivos bajo `lib/app/data/models/...` que lancen en caso vacío (null-guards mínimos en `fromJson`).

### Clases cubiertas
- ≈102 clases con `fromJson` distribuidas en los 29 archivos fuente de modelos.

### Contratos preservados
- Firmas de modelos y repositorios sin cambios (solo null-guards en `fromJson`).
- No se añaden dependencias.

## 9. Criterios de aceptación

- [x] CA-1: Existen los 10 archivos de test en `test/models/`.
- [x] CA-2: Cada clase con `fromJson` tiene al menos un test de happy path + caso vacío.
- [x] CA-3: Los 8 modelos con `toJson` tienen test de serialización básica.
- [x] CA-4: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-5: `fvm flutter test` en verde (existentes + nuevos).
- [x] CA-6: No se añadieron fixtures JSON ni helpers nuevos en `test/helpers/`.
- [x] CA-7: No se subió el umbral de cobertura.
- [x] CA-8: Los cambios en modelos se limitan a null-guards mínimos (documentados).
- [x] CA-9: No se refactorizaron god files.

## 10. Fuera de alcance

- Fixtures JSON en archivos → no (maps inline).
- Helpers nuevos en `test/helpers/` → P4-7 no los crea (reutiliza patrón inline).
- Refactor de god files (`_property_model.dart`, `_tenant_profile_form_fields.dart`, `_property_details.dart`) → P4-9.
- Añadir `toJson` a modelos que no lo tienen → no.
- Tests de repositorios (endpoints/null-safety) → P4-8.
- Migración de tests existentes al harness → P4-8.
- Subida de umbral de cobertura → P5-3.
- Cambios de UX o lógica de negocio.

## 11. Riesgos y dependencias

- **Riesgo:** Algunos modelos usan `DateTime.parse` sin guard o `List.from(json["x"]!)`; el caso vacío fallará y requerirá hardening. Mitigación: corrección mínima (RF-10) y documentación de cada cambio.
- **Riesgo:** Modelos con lógica de negocio (p. ej. `isPlanExpired` en `User`) dependen de `DateTime.now()`; los tests de parsing no deben invocar esa lógica. Mitigación: testear solo `fromJson`/`toJson`, no getters con tiempo.
- **Riesgo:** Clases `part` pueden tener dependencias de `BuildContext`/i18n (p. ej. `DownPaymentType`); excluir y documentar.
- **Riesgo:** El volumen de tests (≈102 clases) puede ser grande; mitigación: un archivo por módulo, happy path + caso vacío (no exhaustivo).
- **Dependencia:** P4-6 (mocktail/harness) no es estrictamente necesaria para modelos puros, pero el harness queda disponible.
- **Dependencia de seguimiento:** P4-8 consumirá los modelos validados para tests de repositorios.

## 12. Plan de implementación (alto nivel)

- Fase 1: Crear `test/models/` y los 10 archivos de test (vacíos con imports).
- Fase 2: Implementar happy path + caso vacío para cada clase por módulo.
- Fase 3: Añadir tests de `toJson` para los 8 modelos que lo implementan.
- Fase 4: Ejecutar tests por módulo y aplicar null-guards mínimos donde fallen.
- Fase 5: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en sesión de grill-me: alcance = todos los 29 archivos fuente (≈102 clases); nivel = happy path + caso vacío (b); estructura = un archivo por módulo bajo `test/models/`; fixtures = maps inline; toJson = sí (8 modelos); hardening mínimo = sí; umbral de cobertura sin cambio; sin helpers nuevos.)
- (Pendiente de decisión del mantenedor: ¿generar los tests de modelos con un script que recorra `fromJson` y produzca esqueletos, o escribirlos a mano? Recomendación: a mano para los modelos críticos y esqueletos para el resto, revisando cada uno.)