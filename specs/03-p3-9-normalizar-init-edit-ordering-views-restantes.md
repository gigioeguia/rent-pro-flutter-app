# SPEC 03-P3-9 — Normalizar initEdit ordering en views restantes (P3-9)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01-P1-7 (normalización de error parsing), SPEC 03-P3-6 (orden de initEdit)
> **Date:** 2026-11-28
> **Objective:** Reordenar la inicialización de edición en los views restantes con el anti-patrón (step_two..step_five fields, landlord_manage_property, amenities, labor, facilities) para que `super.initState()` se ejecute antes de `_initEdit`/`initEdit`/`handleInitEdit`, garantizando que el `State` esté inicializado antes de mutar controllers/estado.

---

### 0. Evaluación de pila (grill-me)

| Componente | Estado actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Step fields (`_step_two_fields`, parts de `step_three_fields`, `_step_four_fields`, `_step_five_fields`) llaman `_initEdit()` antes de `super.initState()` | Anti-patrón | Obligatoria | Bajo | Bajo (State base; controllers `late final` inicializados al primer acceso) | 0.2 día | Reordenar: `super.initState()` primero |
| `LandlordManagePropertyView.initState` llama `initEdit` (provider) antes de `super.initState()` | Anti-patrón | Obligatoria | Medio | Medio (acceso a `ref` antes de inicializar `State`) | 0.1 día | Reordenar: `super.initState()` primero |
| `LandlordManageAmenitiesView.initState` llama `initEdit()` antes de `super.initState()` | Anti-patrón | Obligatoria | Bajo | Bajo (solo setea `nameController.text`) | 0.05 día | Reordenar: `super.initState()` primero |
| `LandlordManageLaborView.initState` llama `handleInitEdit` (provider) antes de `super.initState()` | Anti-patrón | Obligatoria | Medio | Medio (acceso a `ref` antes de inicializar `State`) | 0.1 día | Reordenar: `super.initState()` primero |
| `LandlordManageFacilitiesView.initState` llama `initEdit()` antes de `super.initState()` | Anti-patrón | Obligatoria | Bajo | Bajo (solo setea `nameController.text`) | 0.05 día | Reordenar: `super.initState()` primero |
| `step_one_fields` (mismo anti-patrón, inicialización inline) | Anti-patrón | Diferida | Bajo | Bajo | — | Fuera de alcance de este spec (seguimiento separado P3-9b) |
| `notifyListeners()` en `_initEdit`/`initEdit`/`handleInitEdit` | Ausente | No recomendada (fuera de alcance) | Bajo | Bajo | — | Hallazgo separado; inefectivo durante `initState` |
| Patrón de referencia (`tenant_edit_profile_view`, `tenant_setup_profile_view`) | Correcto (`super.initState()` primero) | Sin cambio | — | — | — | Replicar su orden |

---

### 1. Contexto y problema

- **Problema:** En los views restantes del módulo de propiedades (campos por step, manage property, amenities, labor, facilities), la inicialización de edición (`_initEdit` / `initEdit` / `handleInitEdit`) se invoca **antes** de `super.initState()`. Esto accede a `ref` (en manage property y labor) y muta estado/controllers antes de que el `State` del `ConsumerStatefulWidget`/`StatefulWidget` esté inicializado, lo que contradice el patrón establecido en `tenant_edit_profile_view.dart` y `tenant_setup_profile_view.dart` (donde `super.initState()` se llama primero). El criterio de la Fase 3 es "Inicialización segura".
- **Motivación:** Seguimiento explícito de P3-9 en `.analisis/plan_accion.md` y de la sección "Fuera de alcance" de `specs/03-p3-6-corregir-init-edit-ordering.md` (property step pages, `landlord_manage_property_view`, `landlord_manage_amenities_view`, `landlord_manage_labor`, `landlord_manage_facilities`). Hallazgo de `.analisis/revision_funcional.md` (anti-patrón de `initEdit` antes de `super.initState()`).
- **Alcance:** Únicamente los 15 archivos listados en la sección 8.1. No se tocan los providers (salvo tests), ni los modelos, ni el backend, ni i18n, ni `step_one_fields` (seguimiento separado).

---

### 2. Objetivos

- Objetivo 1: En los 11 archivos de step fields (`_step_two_fields`, 8 parts de `step_three_fields`, `_step_four_fields`, `_step_five_fields`), llamar `super.initState()` **antes** de `_initEdit()`.
- Objetivo 2: En `LandlordManagePropertyView`, llamar `super.initState()` **antes** de `ref.read(landlordManagePropertyProvider).initEdit(...)`.
- Objetivo 3: En `LandlordManageAmenitiesView`, llamar `super.initState()` **antes** de `initEdit()`.
- Objetivo 4: En `LandlordManageLaborView`, llamar `super.initState()` **antes** de `ref.read(landlordManageLaborProvider).handleInitEdit(...)`.
- Objetivo 5: En `LandlordManageFacilitiesView`, llamar `super.initState()` **antes** de `initEdit()`.
- Objetivo 6: Replicar el orden ya validado en `tenant_edit_profile_view`/`tenant_setup_profile_view` (referencia), sin cambiar la lógica de inicialización.
- Objetivo 7: Añadir tests unitarios para `landlordManagePropertyProvider.initEdit` y `landlordManageLaborProvider.handleInitEdit` (patrón P3-6).
- Objetivo 8: `fvm flutter analyze` con 0 issues y `fvm flutter test` en verde.

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|-------|--------|-----------|
| Landlord | Abre "Edit Property" | Los campos de los 5 steps se cargan con los datos del modelo editado |
| Landlord | Abre "Edit Amenity" | El campo de nombre se carga con el nombre existente |
| Landlord | Abre "Edit Labor" | Los campos (nombre, email, teléfono, salario, género, código de país) se cargan |
| Landlord | Abre "Edit Facility" | El campo de nombre se carga con el nombre existente |
| Desarrollador | Aplica el cambio | `fvm flutter analyze` en verde, sin nuevos issues; tests unitarios verdes |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| QA | Validación manual en emulador | Campos poblados en modo edición en todos los views (CA manual) |

---

### 4. Requisitos funcionales

#### Grupo A — Step fields (`_step_two_fields`, parts de `step_three_fields`, `_step_four_fields`, `_step_five_fields`)

- RF-A1: En cada `initState`, llamar `super.initState()` **primero**.
- RF-A2: Luego, si `widget.stepModel != null` (o la condición existente), llamar `_initEdit()`.
- RF-A3: No modificar `_initEdit` (su lógica de seteo de controllers/fields permanece idéntica).
- RF-A4: No modificar el resto de los fields (build, saveData, validación).

#### Grupo B — `LandlordManagePropertyView`

- RF-B1: En `initState`, llamar `super.initState()` **primero**.
- RF-B2: Luego, si `widget.isEditMode`, llamar `ref.read(landlordManagePropertyProvider).initEdit(widget.editModel!)`.
- RF-B3: No modificar `initEdit` del provider (su lógica de seteo de `stepOneData`..`stepFiveData` permanece idéntica).
- RF-B4: No modificar el resto de la vista (build, submit, validación).

#### Grupo C — `LandlordManageAmenitiesView`

- RF-C1: En `initState`, llamar `super.initState()` **primero**.
- RF-C2: Luego, si `widget.isEditMode`, llamar `initEdit()`.
- RF-C3: No modificar `initEdit()` (su lógica de seteo de `nameController.text` permanece idéntica).

#### Grupo D — `LandlordManageLaborView`

- RF-D1: En `initState`, llamar `super.initState()` **primero**.
- RF-D2: Luego, si `widget.editModel != null`, llamar `ref.read(landlordManageLaborProvider).handleInitEdit(widget.editModel!)`.
- RF-D3: No modificar `handleInitEdit` del provider (su lógica de seteo de controllers/textos permanece idéntica).

#### Grupo E — `LandlordManageFacilitiesView`

- RF-E1: En `initState`, llamar `super.initState()` **primero**.
- RF-E2: Luego, si `widget.isEditMode`, llamar `initEdit()`.
- RF-E3: No modificar `initEdit()` (su lógica de seteo de `nameController.text` permanece idéntica).

#### Grupo F — Tests

- RF-F1: Añadir `test/landlord_manage_property_init_edit_p3_9_test.dart`.
- RF-F2: El test instancia un `ProviderContainer` con `httpDioClientProvider` override (patrón de `p3_1_provider_event_subscription_cancel_test.dart`), lee `landlordManagePropertyProvider`, invoca `initEdit(model)` con un `PropertyModel` de prueba y verifica:
  - `stepOneData?.categoryId == model.stepOneData?.categoryId`
  - `stepTwoData`..`stepFiveData` se asignan según el modelo de entrada
  - Con modelo sin steps, todos los `step*Data` quedan `null`.
- RF-F3: Añadir `test/landlord_manage_labor_init_edit_p3_9_test.dart`.
- RF-F4: El test instancia un `ProviderContainer` con `httpDioClientProvider` override, lee `landlordManageLaborProvider`, invoca `handleInitEdit(labor)` con un `Labor` de prueba y verifica:
  - `fullNameController.text == labor.name`
  - `emailController.text == labor.email`
  - `mobileNumberController.text == labor.phone?.mobileNo`
  - `salaryController.text == labor.salary?.toString() (o '0' si null)`
  - `selectedCountryCode` y `selectedGender` según el modelo
  - caso vacío (`Labor()`) no lanza y deja defaults.
- RF-F5: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde.

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firmas públicas de las vistas, providers y modelos sin cambios; solo se reordena `super.initState()`.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): `initEdit` (property) y `handleInitEdit` (labor) son testeables sin IO real usando el patrón de container con `httpDioClientProvider` override (los métodos no invocan el repositorio).
- RNF-5 (alcance): diff limitado a los 15 views/fields y los 2 archivos de test.
- RNF-6 (consistencia): no se añade `notifyListeners()` en `_initEdit`/`initEdit`/`handleInitEdit` (decisión heredada de P3-6).

---

### 6. Flujos principales

#### Flujo 1: Edición de propiedad (todos los steps)

1. El landlord abre "Edit Property" con un `PropertyModel` existente.
2. `LandlordManagePropertyView.initState` ejecuta `super.initState()` primero y luego `initEdit(model)`.
3. `initEdit` setea `stepOneData`..`stepFiveData`.
4. Cada step field (`_step_two_fields`, parts de `_step_three_fields`, `_step_four_fields`, `_step_five_fields`) ejecuta `super.initState()` primero y luego `_initEdit()`, poblado sus controllers/fields desde `widget.stepModel`.
5. `build` renderiza los 5 steps con los valores poblados.
6. Al guardar, `handleManageProperty` envía los datos actualizados.

#### Flujo 2: Edición de amenity

1. El landlord abre "Edit Amenity" con un amenity existente.
2. `initState` ejecuta `super.initState()` primero y luego `initEdit()`.
3. `initEdit` setea `nameController.text`.
4. `build` renderiza el formulario con el nombre poblado.

#### Flujo 3: Edición de labor

1. El landlord abre "Edit Labor" con un `Labor` existente.
2. `initState` ejecuta `super.initState()` primero y luego `handleInitEdit(model)`.
3. `handleInitEdit` setea los controllers/textos (nombre, email, teléfono, salario, código de país, género).
4. `build` renderiza el formulario con los valores poblados.

#### Flujo 4: Edición de facility

1. El landlord abre "Edit Facility" con un facility existente.
2. `initState` ejecuta `super.initState()` primero y luego `initEdit()`.
3. `initEdit` setea `nameController.text`.
4. `build` renderiza el formulario con el nombre poblado.

---

### 7. Flujos alternativos / casos de error

- Si `widget.stepModel`/`widget.editModel` es `null` (modo creación), no se llama a `_initEdit`/`initEdit`/`handleInitEdit`; el formulario queda con valores por defecto. Sin cambio.
- Si `super.initState()` se omite por error, el analyzer/Flutter lanza en runtime; el reorden evita el anti-patrón.
- `notifyListeners()` no se invoca en `initState` (no hay listeners registrados aún); la primera `build` lee los valores ya mutados. Sin cambio de comportamiento observable.
- Si el provider autoDispose se descarta entre `initState` y `build` (manage property/labor), se asume el patrón existente suficiente (heredado de P3-6); si se detecta pérdida de datos en la validación manual, se abre tarea separada (keepAlive).

---

### 8. Modelo de datos / contratos

#### 8.1 Archivos modificados

Step fields (11):

- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_two_fields/_step_two_fields.dart` — `initState`: reordenar (`super.initState()` primero).
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_three_fields/_apartment_property_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_three_fields/_bungalow_property_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_three_fields/_commercial_property_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_three_fields/_house_property_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_three_fields/_land_property_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_three_fields/_plot_property_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_three_fields/_room_property_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_three_fields/_unit_flat_property_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_four_fields/_step_four_fields.dart` — idem.
- `lib/app/pages/landlord/landlord_property/landlord_manage_property/step_pages/step_five_fields/_step_five_fields.dart` — idem.

Views (4):

- `lib/app/pages/landlord/landlord_property/landlord_manage_property/landlord_manage_property_view.dart` — `initState`: reordenar.
- `lib/app/pages/landlord/landlord_amenities/landlord_manage_amenities/landlord_manage_amenities_view.dart` — `initState`: reordenar.
- `lib/app/pages/landlord/landlord_labor/landlord_manage_labor/landlord_manage_labor_view.dart` — `initState`: reordenar.
- `lib/app/pages/landlord/landlord_facilities/landlord_manage_facilities/landlord_manage_facilities_view.dart` — `initState`: reordenar.

#### 8.2 Archivos nuevos de test

- `test/landlord_manage_property_init_edit_p3_9_test.dart` (RF-F1/F2).
- `test/landlord_manage_labor_init_edit_p3_9_test.dart` (RF-F3/F4).

#### 8.3 Sin cambios en

- `LandlordManagePropertyNotifier` (`initEdit` sin cambios).
- `LandlordManageLaborViewNotifier` (`handleInitEdit` sin cambios).
- Amenities/facilities `initEdit` (sin cambios).
- Step fields `_initEdit` (sin cambios).
- Modelos `PropertyModel`, `Labor`, `FacilityAmenity`, repositorios, backend, i18n, navegación, call sites.
- `step_one_fields` (seguimiento P3-9b).
- `_step_three_fields.dart` (dispatcher, sin `initState`).

#### 8.4 Referencia de patrón correcto (sin cambios)

- `lib/app/pages/tenant/tenant_manage_profile/pages/tenant_edit_profile_view.dart`
- `lib/app/pages/tenant/tenant_manage_profile/pages/tenant_setup_profile_view.dart`

---

### 9. Criterios de aceptación

- [x] CA-1: En los 11 archivos de step fields, `super.initState()` se invoca antes de `_initEdit` (verificado por inspección).
- [x] CA-2: En `landlord_manage_property_view.dart`, `super.initState()` se invoca antes de `initEdit` (verificado por inspección).
- [x] CA-3: En `landlord_manage_amenities_view.dart`, `super.initState()` se invoca antes de `initEdit` (verificado por inspección).
- [x] CA-4: En `landlord_manage_labor_view.dart`, `super.initState()` se invoca antes de `handleInitEdit` (verificado por inspección).
- [x] CA-5: En `landlord_manage_facilities_view.dart`, `super.initState()` se invoca antes de `initEdit` (verificado por inspección).
- [x] CA-6: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-7: `fvm flutter test` en verde, incluyendo los 2 nuevos tests.
- [x] CA-8: El test de property verifica que `initEdit` setea `stepOneData`..`stepFiveData` según el modelo (y null en caso vacío).
- [x] CA-9: El test de labor verifica que `handleInitEdit` setea controllers/textos y selecciones según el modelo (y defaults en caso vacío).
- [ ] CA-10 (manual, pendiente): Abrir "Edit Property" en emulador y recorrer los 5 steps verificando que los campos se poblaron.
- [ ] CA-11 (manual, pendiente): Abrir "Edit Amenity", "Edit Labor" y "Edit Facility" en emulador y verificar que los campos se poblaron.

---

### 10. Fuera de alcance

- Normalizar el mismo anti-patrón en `step_one_fields` (`_step_one_fields.dart`). Seguimiento como **P3-9b** (tarea mínima separada).
- Añadir `notifyListeners()` a `_initEdit`/`initEdit`/`handleInitEdit` (hallazgo separado; inefectivo durante `initState`).
- Garantizar supervivencia del provider autoDispose entre `initState` y `build` (keepAlive) — solo si la validación manual detecta pérdida de datos.
- Cambios en los providers, modelos, repositorios, backend o i18n.
- Widget tests de los views en modo edición (P5-2).
- Refactor de god files (P4-9).

---

### 11. Riesgos y dependencias

- **Riesgo:** El reorden no cambia el comportamiento observable en el primer render (`_initEdit`/`initEdit`/`handleInitEdit` ya corrían antes de `build`); el beneficio es de seguridad/correctitud del ciclo de vida. Mitigación: mantener el callback idéntico y solo cambiar el orden.
- **Riesgo:** Si algún campo/controller depende de `super.initState()` para inicializarse (p. ej. `late final` controllers en amenities/facilities), el reorden podría revelar un problema latente. Mitigación: `fvm flutter analyze` + smoke manual.
- **Riesgo:** El test de property requiere construir un `PropertyModel` con `stepOneData`; si el constructor de `AddPropertyStepOneModel` cambia, el test se ajusta. Mitigación: usar el mismo patrón de construcción que el modelo.
- **Riesgo:** El test de labor requiere `CountryCode.tryFromDialCode` para `selectedCountryCode`; si devuelve `null` para un dial code inválido, el assert debe usar `isNull`/`isNotNull` según el caso. Mitigación: usar un dial code válido en el test (p. ej. `+1`).
- **Dependencia:** SPEC 00 (Fase 0) implementado para ejecutar `fvm flutter analyze` en CI.
- **Dependencia:** FVM con Flutter 3.35.0 / Dart 3.9.0 (P0-2) para reproducibilidad.
- **Dependencia:** `httpDioClientProvider` override pattern (P3-1) para tests sin IO real.

---

### 12. Plan de implementación (alto nivel)

- Fase 1: Editar los 11 archivos de step fields — reordenar `initState` (`super.initState()` primero).
- Fase 2: Editar `landlord_manage_property_view.dart` — reordenar `initState`.
- Fase 3: Editar `landlord_manage_amenities_view.dart` — reordenar `initState`.
- Fase 4: Editar `landlord_manage_labor_view.dart` — reordenar `initState`.
- Fase 5: Editar `landlord_manage_facilities_view.dart` — reordenar `initState`.
- Fase 6: Crear `test/landlord_manage_property_init_edit_p3_9_test.dart` (RF-F2).
- Fase 7: Crear `test/landlord_manage_labor_init_edit_p3_9_test.dart` (RF-F4).
- Fase 8: Ejecutar `fvm flutter analyze` y confirmar 0 issues.
- Fase 9: Ejecutar `fvm flutter test` y confirmar verde.
- Fase 10: Validación manual en emulador (CA-10, CA-11) y captura antes/después.
- Fase 11: Commit `fix: reorder super.initState before initEdit in remaining property/labor/amenities/facilities views (P3-9)`.

---

### 13. Verificación manual (pendiente — CA-10, CA-11)

**Pasos:**
1. Compilar y ejecutar en emulador (`fvm flutter run`).
2. Abrir "Edit Property" desde una propiedad existente; recorrer los 5 steps y verificar que los campos se poblaron (CA-10).
3. Abrir "Edit Amenity", "Edit Labor" y "Edit Facility" desde items existentes; verificar que los campos se poblaron (CA-11).
4. Guardar en todos los casos y verificar que no hay regresión (campos enviados correctamente).

**Evidencia a registrar:** capturas de los views en modo edición (opcional).

---

### 14. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: alcance sigue la lista explícita del plan excluyendo `step_one_fields` con seguimiento P3-9b; tests para property y labor; sin `notifyListeners`; validación manual completa del flujo de propiedad; `step_one_fields` fuera de alcance).