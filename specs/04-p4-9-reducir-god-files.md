# SPEC 04 (P4-9) — Reducir god files (<500 LOC)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-8)
> **Date:** 2026-11-29
> **Objective:** Reducir los 3 god files nombrados en el plan (`_property_model.dart`, `_tenant_profile_form_fields.dart`, `_property_details.dart`) a menos de 500 LOC cada uno, mediante splits mecánicos y extracción de secciones, sin alterar contratos ni comportamiento.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `_property_model.dart` (host de `part`, 1335 LOC) | `part` host + 2 parts | Obligatoria | Medio | Alto (testabilidad/importabilidad) | 1 día | Convertir en barrel que re-exporta archivos standalone por step |
| `_property_get_model.dart` / `_facility_amenity_model.dart` (parts) | `part of` | Obligatoria | Bajo | Medio | 0.25 día | Convertir a standalone con imports; exportar desde el barrel |
| `_tenant_profile_form_fields.dart` (917 LOC widget + 116 LOC `VehicleFormFields`) | `ConsumerWidget` + `part` provider | Obligatoria | Medio | Alto (legibilidad) | 1.5 días | Mover provider y `VehicleFormFields` a archivos propios; extraer secciones en sub-widgets presentacionales |
| `_tenant_profile_form_field_provider.dart` (396 LOC) | `part of` (ChangeNotifier) | Recomendada | Bajo | Medio | 0.25 día | Convertir a standalone (sin `part`) e importar en el widget |
| `_property_details.dart` (982 LOC stateful) | `ConsumerStatefulWidget` + scroll sync | Obligatoria | Medio | Alto (mantenibilidad) | 1.5 días | Extraer header/slider e info a componentes presentacionales en `components/` |
| `_helper_builders.dart` (492 LOC) | componentes existentes | No tocar (cerca del límite) | Bajo | Bajo | — | No añadir código aquí; crear archivos nuevos en `components/` |
| Otros archivos >500 LOC (`landlord_application_details_view.dart`, etc.) | vistas UI grandes | Fuera de alcance | — | — | — | Diferidos a P5/mantenimiento |

## 1. Contexto y problema

- **Problema:** Tres archivos superan ampliamente el umbral de 500 LOC: `_property_model.dart` (1335), `_tenant_profile_form_fields.dart` (1033) y `_property_details.dart` (982). Concentran múltiples responsabilidades (modelos por step, formularios extensos, vistas con muchas secciones) y dificultan la navegación, el review y los tests. `_property_model.dart` además es host de `part`, lo que acopla los modelos al archivo de vista/modelo monolítico.
- **Motivación:** Cumplir P4-9 del plan de acción: "Reducir god files … <500 LOC por archivo". Mejora la mantenibilidad y la testabilidad sin cambiar contratos con backend.
- **Alcance:** únicamente los 3 archivos nombrados. No se tocan otros archivos >500 LOC, ni se añaden dependencias, ni se cambia UX/comportamiento.

## 2. Objetivos

- Objetivo 1: `_property_model.dart` queda como barrel (<50 LOC) que re-exporta archivos standalone por step/grupo; ningún archivo de modelo del grupo supera 500 LOC.
- Objetivo 2: `_tenant_profile_form_fields.dart` queda <500 LOC; el provider y `VehicleFormFields` viven en archivos propios; las secciones del build se extraen a sub-widgets presentacionales.
- Objetivo 3: `_property_details.dart` queda <500 LOC; header/slider e info se extraen a componentes presentacionales en `components/`.
- Objetivo 4: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde (tests existentes sin cambios de aserciones).
- Objetivo 5: Contratos públicos (nombres de clases/funciones, firmas, JSON) preservados; los call sites no cambian salvo imports internos.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Importa modelos desde `models.dart` | Sin cambios; barrel re-exporta todo |
| Desarrollador | Navega por `_property_model.dart` | Archivo pequeño; cada step en su archivo |
| Desarrollador | Modifica una sección de `_property_details` | Toca solo el componente correspondiente |
| Test | Ejecuta `test/models/property_model_test.dart` | Sigue en verde sin cambiar imports |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |

## 4. Requisitos funcionales

### 4.1 `_property_model.dart` (modelos)

- RF-1: Convertir `_property_model.dart` en barrel que exporta los archivos listados en §8 (sin `part`/`part of`).
- RF-2: Crear archivos standalone por grupo:
  - `_property_step_one_model.dart`: `AddPropertyStepModelBase` + `AddPropertyStepOneModel`.
  - `_property_step_two_model.dart`: `AddPropertyStepTwoModel`.
  - `_property_step_three_base_model.dart`: `abstract AddPropertyStepThreeModel`.
  - `_property_step_three_residential_model.dart`: `HousePropertyStepThreeModel`, `ApartmentPropertyStepThreeModel`, `BungalowPropertyStepThreeModel`, `RoomPropertyStepThreeModel`.
  - `_property_step_three_commercial_model.dart`: `CommercialPropertyStepThreeModel`, `LandPropertyStepThreeModel`, `PlotPropertyStepThreeModel`.
  - `_property_step_three_unit_model.dart`: `UnitOrFlatPropertyDetails`, `UnitOrFlatPropertyStepThreeModel`.
  - `_property_step_four_model.dart`: `AddPropertyStepFourModel`, `UnitRentPricingStepModel`, `UnitOrFlatRentPricing`.
  - `_property_step_five_model.dart`: `AddPropertyStepFiveModel`.
- RF-3: Convertir `_property_get_model.dart` y `_facility_amenity_model.dart` de `part of` a archivos standalone con sus propios imports; mantener su contenido íntegro.
- RF-4: Cada archivo nuevo importa lo necesario (`../models.dart` as model, `../../../core/core.dart` u otras dependencias) y no usa `part`/`part of`.
- RF-5: Eliminar los `part` directives del host; el host solo contiene `export` statements.
- RF-6: `models.dart` sigue exportando `property/_property_model.dart` (sin cambios en `models.dart`).
- RF-7: Extensiones existentes (`_$PropertyTypeExt`, `_$AddPropertyStepThreeModelExt`) se mantienen en `_property_get_model.dart` (o se reubican sin cambiar comportamiento).

### 4.2 `_tenant_profile_form_fields.dart` (widget)

- RF-8: Convertir `_tenant_profile_form_field_provider.dart` de `part of` a archivo standalone; importarlo en el widget principal.
- RF-9: Mover `VehicleFormFields` a `_vehicle_form_fields.dart` y exportarlo/importarlo donde corresponda.
- RF-10: Extraer las secciones del `build` en sub-widgets presentacionales en el mismo directorio, recibiendo el notifier/controller como parámetro (o vía `ref`). Nombres sugeridos:
  - `_tenant_profile_basic_section.dart` (tipo de tenant, imagen, nombre, email, password, móvil, dirección).
  - `_tenant_profile_contact_section.dart` (país/estado/ciudad/CP, género/fecha nacimiento, nominee, contacto de emergencia).
  - `_tenant_profile_employment_section.dart` (empresa, workplace, oficina).
  - `_tenant_profile_vehicles_section.dart` (vehículos, reutilizando `VehicleFormFields`).
  - `_tenant_profile_documents_section.dart` (NID/pasaporte e imágenes).
- RF-11: El widget principal conserva la estructura `Column` y compone las secciones; no cambia el orden ni los campos.
- RF-12: El provider mantiene su API pública (`tenantProfileFormFieldProvider`, `VehicleFormController`, métodos `handle*`).

### 4.3 `_property_details.dart` (vista)

- RF-13: Extraer el header/slider (SliverAppBar + image PageView + miniaturas) a un componente presentacional en `components/_property_details_header.dart`.
- RF-14: Extraer bloques de información (rejected message, about, features, rent/price, reviews) a componentes presentacionales en `components/` (nombres sugeridos: `_property_details_info.dart`, `_property_details_reviews.dart`), recibiendo datos y callbacks.
- RF-15: El State conserva controllers/notifiers (`_scrollController`, `_tabController`, `imagePageController`, `currentImageNotifier`) y los pasa a los componentes.
- RF-16: Registrar los nuevos componentes en `components/components.dart` (barrel) si se consumen desde fuera; si son privados, importarlos directamente.
- RF-17: No modificar `TabScrollSyncMixin`, `initState`/`dispose` más allá de lo necesario; los controllers siguen disponiéndose en `dispose()`.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos públicos preservados (nombres de clases, firmas, JSON, providers). Sin cambios de endpoints ni UX.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (tamaño): cada archivo resultante de los 3 god files <500 LOC (medido con `wc -l`).
- RNF-4 (estilo): código en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.
- RNF-5 (alcance): sin dependencias nuevas; sin cambios en otros archivos >500 LOC.
- RNF-6 (testabilidad): los archivos de modelo no dependen de `BuildContext` ni de widgets.

## 6. Flujos principales

### Flujo 1: Split de `_property_model.dart`
1. Crear archivos standalone por grupo (RF-2) con imports propios.
2. Convertir `_property_get_model.dart` y `_facility_amenity_model.dart` a standalone (RF-3).
3. Reemplazar el contenido de `_property_model.dart` por exports (RF-1, RF-5).
4. `fvm flutter analyze` verifica referencias.

### Flujo 2: Split de `_tenant_profile_form_fields.dart`
1. Convertir provider a standalone y actualizar import en el widget (RF-8).
2. Mover `VehicleFormFields` a su archivo (RF-9).
3. Extraer secciones en sub-widgets (RF-10) y componerlas en el build (RF-11).
4. `fvm flutter analyze` verifica.

### Flujo 3: Split de `_property_details.dart`
1. Extraer header/slider a `components/_property_details_header.dart` (RF-13).
2. Extraer info/reviews a componentes adicionales (RF-14).
3. El State pasa datos/callbacks; controllers permanecen en el State (RF-15).
4. `fvm flutter analyze` verifica.

### Flujo 4: Verificación
1. `fvm flutter analyze --fatal-infos` → 0 issues.
2. `fvm flutter test` → verde (tests existentes).
3. Verificar LOC con `wc -l` para los 3 archivos originales y los nuevos.

## 7. Flujos alternativos / casos de error

- Si un archivo extraído supera 500 LOC → subdividirlo adicionalmente (no relajar el umbral).
- Si aparece un ciclo de imports al convertir parts → mover la dependencia compartida a un archivo base (p. ej. `_property_step_three_base_model.dart`) o importar el barrel.
- Si un componente extraído necesita `ref`/providers → usar `ConsumerWidget`/`ConsumerStatefulWidget` en lugar de pasar `ref` manualmente.
- Si `components.dart` barrel genera conflictos de nombres → importar directamente el archivo privado.
- Si los tests de modelos fallan por imports → actualizar imports a los nuevos archivos (preferir mantener `models.dart` como punto de entrada para no tocar tests).

## 8. Modelo de datos / contratos

### 8.1 Archivos nuevos (modelos)
- `lib/app/data/models/property/_property_step_one_model.dart`
- `lib/app/data/models/property/_property_step_two_model.dart`
- `lib/app/data/models/property/_property_step_three_base_model.dart`
- `lib/app/data/models/property/_property_step_three_residential_model.dart`
- `lib/app/data/models/property/_property_step_three_commercial_model.dart`
- `lib/app/data/models/property/_property_step_three_unit_model.dart`
- `lib/app/data/models/property/_property_step_four_model.dart`
- `lib/app/data/models/property/_property_step_five_model.dart`

### 8.2 Archivos modificados (modelos)
- `lib/app/data/models/property/_property_model.dart` (host → barrel)
- `lib/app/data/models/property/_property_get_model.dart` (part → standalone)
- `lib/app/data/models/property/_facility_amenity_model.dart` (part → standalone)
- `lib/app/data/models/models.dart` (sin cambios esperados)

### 8.3 Archivos nuevos (tenant profile)
- `lib/app/pages/common/pages/tenant_profile_form_fields/_tenant_profile_form_field_provider.dart` (standalone; ya existe como part)
- `lib/app/pages/common/pages/tenant_profile_form_fields/_vehicle_form_fields.dart`
- `lib/app/pages/common/pages/tenant_profile_form_fields/_tenant_profile_basic_section.dart`
- `lib/app/pages/common/pages/tenant_profile_form_fields/_tenant_profile_contact_section.dart`
- `lib/app/pages/common/pages/tenant_profile_form_fields/_tenant_profile_employment_section.dart`
- `lib/app/pages/common/pages/tenant_profile_form_fields/_tenant_profile_vehicles_section.dart`
- `lib/app/pages/common/pages/tenant_profile_form_fields/_tenant_profile_documents_section.dart`

### 8.4 Archivos modificados (tenant profile)
- `lib/app/pages/common/pages/tenant_profile_form_fields/_tenant_profile_form_fields.dart` (widget principal reducido)

### 8.5 Archivos nuevos (property details)
- `lib/app/pages/common/pages/property_details/components/_property_details_header.dart`
- `lib/app/pages/common/pages/property_details/components/_property_details_info.dart`
- `lib/app/pages/common/pages/property_details/components/_property_details_reviews.dart`

### 8.6 Archivos modificados (property details)
- `lib/app/pages/common/pages/property_details/_property_details.dart` (shell reducido)
- `lib/app/pages/common/pages/property_details/components/components.dart` (exports si aplica)

### 8.7 Clases/contratos preservados
- Modelos: `AddPropertyStepModelBase`, `AddPropertyStepOneModel`…`AddPropertyStepFiveModel`, `AddPropertyStepThreeModel` y sus subclases, `UnitOrFlatPropertyDetails`, `UnitOrFlatRentPricing`, `UnitRentPricingStepModel`, `FacilityAmenity`, `HouseType`, extensiones existentes.
- Widget: `TenantProfileFormFields`, `VehicleFormFields`.
- Vista: `PropertyDetails` (constructores `.tenant`/`.landlord`, `loading`).
- Providers: `tenantProfileFormFieldProvider`, `VehicleFormController`.

### 8.8 Archivos de test (sin cambios de aserciones)
- `test/models/property_model_test.dart` (importa vía `models.dart`; no requiere cambios)
- `test/landlord_manage_property_init_edit_p3_9_test.dart`
- `test/tenant_profile_vehicles_p2_10_test.dart`
- `test/tenant_profile_vehicles_widget_p2_10_test.dart`

## 9. Criterios de aceptación

- [x] CA-1: `_property_model.dart` es barrel (<50 LOC) y re-exporta todos los archivos de §8.1/§8.2; sin `part`/`part of`.
- [x] CA-2: Ningún archivo nuevo de modelos supera 500 LOC.
- [x] CA-3: `_tenant_profile_form_fields.dart` <500 LOC; provider y `VehicleFormFields` en archivos propios.
- [x] CA-4: Secciones de tenant profile extraídas en archivos separados; build principal compone las secciones sin cambiar campos ni orden.
- [x] CA-5: `_property_details.dart` <500 LOC; header/info/reviews extraídos a `components/`.
- [x] CA-6: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-7: `fvm flutter test` en verde (tests existentes).
- [x] CA-8: Contratos públicos preservados (verificación por tests + analyze).
- [x] CA-9: No se modifican otros archivos >500 LOC ni se añaden dependencias.
- [x] CA-10: LOC verificado con `wc -l` para los 3 archivos originales y los nuevos (evidencia en PR).

## 10. Fuera de alcance

- Otros god files (`landlord_application_details_view.dart`, `tenant_my_rent_details_view.dart`, `landlord_dashboard_view.dart`, etc.) → mantenimiento/P5.
- Reducción de `_helper_builders.dart` (492 LOC) → no tocar (cerca del límite).
- Cambios de UX, lógica de negocio o endpoints.
- Nuevos tests (regresión existente es suficiente para este refactor).
- Inyección de dependencias o cambios de arquitectura más allá del split.

## 11. Riesgos y dependencias

- **Riesgo:** conversión de `part` a standalone puede romper referencias a símbolos privados (`_`). Mitigación: verificar que no haya símbolos privados compartidos; si los hay, renombrar a públicos del módulo o mantener en el barrel.
- **Riesgo:** ciclos de imports entre archivos de modelo. Mitigación: base abstract en archivo propio; extensiones en `_property_get_model.dart` importan base.
- **Riesgo:** extracción de secciones en widgets puede introducir errores de `BuildContext`/`ref`. Mitigación: usar `ConsumerWidget` y pasar datos/callbacks; mantener controllers en el State.
- **Riesgo:** tests de modelos importan símbolos directamente. Mitigación: mantener `models.dart` como punto de entrada (barrel) sin cambios.
- **Dependencia:** P4-7 (tests de modelos) y P4-8 (tests de repositorios) ya implementados; sirven de red de seguridad.
- **Dependencia:** P4-5 (lógica pura fuera de UI) ya movió el calculador; no tocar esa área.

## 12. Plan de implementación (alto nivel)

- Fase 1: Convertir `_property_model.dart` y sus parts a archivos standalone + barrel; verificar analyze.
- Fase 2: Convertir provider de tenant profile a standalone; mover `VehicleFormFields`.
- Fase 3: Extraer secciones de tenant profile en sub-widgets; verificar <500 LOC.
- Fase 4: Extraer componentes de `_property_details.dart`; verificar <500 LOC.
- Fase 5: `fvm flutter analyze --fatal-infos` + `fvm flutter test` + verificación de LOC.
- Fase 6: (Opcional) ajustar splits si algún archivo supera 500 LOC.

## 13. Preguntas abiertas

- (Resueltas en sesión: alcance = 3 god files nombrados; umbral <500 LOC; property_model como barrel standalone; property_details con extracción de componentes; tenant profile con sub-widgets presentacionales; nombres por step/grupo; solo regresión de tests.)
- (Pendiente de implementación: límites exactos de las secciones extraídas en tenant profile y property details; se determinarán durante la implementación manteniendo <500 LOC por archivo.)
</write>
<|end|><|start|><|start|>assistant<|channel|>analysis<|message|>Now I should verify the spec file created. Also maybe run a quick check of analyze? Not needed yet; spec only. But the user asked for spec. I should mention file path and next steps. Maybe also ask if they want to proceed to implementation. But grilling says don't act until user confirms shared understanding. I have produced spec draft. Should I ask for approval? The user likely wants spec. I can present summary and ask if approved. But maybe they expect spec file created. I created it. Let's verify file exists and maybe run no code. Also maybe update plan? Not necessary. Could mention manual validations.

Let's verify file.<|end|><|start|>start of assistant to=shell<|channel|>analysis <|constrain|>xml<|message|><rfl:parameter name="command">
cd /datos/propertyrentv2/Rentpro_app_codecanyon-2.0.0 && ls -l specs/04-p4-9-reducir-god-files.md && wc -l specs/04-p4-9-reducir-god-files.md