# SPEC 03-P3-6 — Corregir initEdit ordering (P3-6)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01-P1-7 (normalización de error parsing)
> **Date:** 2026-11-28
> **Objective:** Reordenar la inicialización de edición en `TenantManageMaintenanceView` y `ManageTenantView` para que `super.initState()` se ejecute antes de `handleInitEdit`/`initEdit`, garantizando que el `State` esté inicializado antes de acceder a `ref` y mutar el estado de los providers.

---

### 0. Evaluación de pila (grill-me)

| Componente | Estado actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `TenantManageMaintenanceView.initState` llama `handleInitEdit` antes de `super.initState()` | Anti-patrón | Obligatoria | Medio | Medio (acceso a `ref` antes de inicializar `State`) | 0.1 día | Reordenar: `super.initState()` primero |
| `ManageTenantView.initState` llama `initEdit` antes de `super.initState()` | Anti-patrón | Obligatoria | Medio | Medio (acceso a `ref` antes de inicializar `State`) | 0.1 día | Reordenar: `super.initState()` primero |
| Otros views con el mismo anti-patrón (property step pages, amenities, facilities, labor, landlord_manage_property, landlord_manage_amenities) | Anti-patrón extendido | Diferida | Bajo | Bajo (no bloquean; patrón local sin `ref`) | — | Seguimiento como P3-9 (fuera de alcance de este spec) |
| `notifyListeners()` en `handleInitEdit`/`initEdit` | Ausente | No recomendada (fuera de alcance) | Bajo | Bajo | — | Hallazgo separado; inefectivo durante `initState` |
| Patrón de referencia (`tenant_edit_profile_view`, `tenant_setup_profile_view`) | Correcto (`super.initState()` primero) | Sin cambio | — | — | — | Replicar su orden |

---

### 1. Contexto y problema

- **Problema:** En `lib/app/pages/tenant/maintenance/tenant_manage_maintenance/tenant_manage_maintenance_view.dart` (líneas 27-31) y `lib/app/pages/landlord/tenants/manage_tenant/manage_tenant_view.dart` (líneas 30-34), la inicialización de edición (`handleInitEdit` / `initEdit`) se invoca **antes** de `super.initState()`. Esto accede a `ref` y muta el estado de providers (`TenantManageMaintenanceViewNotifier`, `TenantProfileFormFieldNotifier`) antes de que el `State` del `ConsumerStatefulWidget` esté inicializado, lo que contradice el patrón establecido en `tenant_edit_profile_view.dart` y `tenant_setup_profile_view.dart` (donde `super.initState()` se llama primero). El criterio de la Fase 3 es "Inicialización segura".
- **Motivación:** Hallazgo de `.analisis/revision_funcional.md` (`tenant_manage_maintenance_view.dart:27-31` y `manage_tenant_view.dart:30-34`: `handleInitEdit`/`initEdit` antes de `super.initState()`) y tarea P3-6 del `.analisis/plan_accion.md`.
- **Alcance:** Únicamente los dos archivos listados. No se tocan los demás views con el mismo anti-patrón (seguimiento P3-9), ni los providers, ni los modelos, ni el backend, ni i18n.

---

### 2. Objetivos

- Objetivo 1: En `TenantManageMaintenanceView`, llamar `super.initState()` **antes** de `handleInitEdit`.
- Objetivo 2: En `ManageTenantView`, llamar `super.initState()` **antes** de `initEdit`.
- Objetivo 3: Replicar el orden ya validado en `tenant_edit_profile_view`/`tenant_setup_profile_view` (referencia), sin cambiar la lógica de inicialización.
- Objetivo 4: Añadir un test unitario de `handleInitEdit` (maintenance) que verifique que setea `selectedPropertyId`, `title`, `description`, `images` y `_previousImages`.
- Objetivo 5: `fvm flutter analyze` con 0 issues y `fvm flutter test` en verde.

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|-------|--------|-----------|
| Tenant | Abre "Edit Maintenance Request" | Los campos (propiedad, título, descripción, imágenes) se cargan con los datos del modelo editado |
| Landlord | Abre "Edit Tenant" | Los campos del formulario de perfil se cargan con los datos del tenant editado |
| Desarrollador | Aplica el cambio | `fvm flutter analyze` en verde, sin nuevos issues; test unitario verde |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| QA | Validación manual en emulador | Campos poblados en modo edición (CA manual pendiente) |

---

### 4. Requisitos funcionales

#### Grupo A — `TenantManageMaintenanceView`

- RF-A1: En `initState`, llamar `super.initState()` **primero**.
- RF-A2: Luego, si `widget.isEditing`, llamar `ref.read(tenantManageMaintenanceViewProvider).handleInitEdit(widget.editModel!)`.
- RF-A3: No modificar `handleInitEdit` (su lógica de seteo de `selectedPropertyId`, `titleController`, `descriptionController`, `images` y `_previousImages` permanece idéntica).
- RF-A4: No modificar el resto de la vista (build, submit, validación).

#### Grupo B — `ManageTenantView`

- RF-B1: En `initState`, llamar `super.initState()` **primero**.
- RF-B2: Luego, si `widget.editModel != null`, llamar `ref.read(tenantProfileFormFieldProvider).initEdit(widget.editModel)`.
- RF-B3: No modificar `initEdit` (su lógica de seteo de campos permanece idéntica).
- RF-B4: No modificar `late final controller`/`fieldController` ni el resto de la vista.

#### Grupo C — Tests

- RF-C1: Añadir `test/tenant_manage_maintenance_init_edit_p3_6_test.dart`.
- RF-C2: El test instancia un `ProviderContainer` con `httpDioClientProvider` override (patrón de `p3_1_provider_event_subscription_cancel_test.dart`), lee `tenantManageMaintenanceViewProvider`, invoca `handleInitEdit(model)` con un `Maintenance` de prueba y verifica:
  - `selectedPropertyId == model.propertyId`
  - `titleController.text == model.title`
  - `descriptionController.text == model.description`
  - `images` contiene los `DynamicFileType` del modelo
  - `_previousImages` contiene las URLs remotas de las imágenes del modelo (campo privado: verificar vía `handleFormSubmit`/comportamiento observable, o exponer getter de solo lectura si se decide en el grilling; por defecto, verificar `images` y los controllers, y documentar `_previousImages` como verificado por inspección).
- RF-C3: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde.

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firmas públicas de las vistas, providers y modelos sin cambios; solo se reordena `super.initState()`.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): `handleInitEdit` es testeable sin IO real usando el patrón de container con `httpDioClientProvider` override (el método no invoca el repositorio).
- RNF-5 (alcance): diff limitado a los dos views y el nuevo archivo de test.

---

### 6. Flujos principales

#### Flujo 1: Edición de mantenimiento

1. El tenant abre "Edit Maintenance Request" con un `Maintenance` existente.
2. `initState` ejecuta `super.initState()` primero y luego `handleInitEdit(model)`.
3. `handleInitEdit` setea `selectedPropertyId`, `titleController`, `descriptionController`, `images` y `_previousImages`.
4. `build` renderiza el formulario con los valores poblados (dropdown de propiedad, título, descripción, imágenes).
5. Al guardar, `handleFormSubmit` envía los datos y las imágenes eliminadas (vía `_previousImages`) correctamente.

#### Flujo 2: Edición de tenant

1. El landlord abre "Edit Tenant" con un `Tenant` existente.
2. `initState` ejecuta `super.initState()` primero y luego `initEdit(model)`.
3. `initEdit` setea los campos del formulario de perfil (tipo, avatar, nombre, email, teléfono, dirección, etc., nominee, EC, company, workplace, vehicles, NID/passport).
4. `build` renderiza `TenantProfileFormFields` con los valores poblados.
5. Al guardar, `handleManageTenant` envía los datos actualizados.

---

### 7. Flujos alternativos / casos de error

- Si `widget.editModel` es `null` (modo creación), no se llama a `initEdit`/`handleInitEdit`; el formulario queda con valores por defecto. Sin cambio.
- Si `super.initState()` se omite por error, el analyzer/Flutter lanza en runtime; el reorden evita el anti-patrón.
- `notifyListeners()` no se invoca en `initState` (no hay listeners registrados aún); la primera `build` lee los valores ya mutados. Sin cambio de comportamiento observable.
- Si el provider autoDispose se descarta entre `initState` y `build` (manage_tenant), se asume el patrón existente suficiente (Q3); si se detecta pérdida de datos en la validación manual, se abre tarea separada (keepAlive).

---

### 8. Modelo de datos / contratos

#### 8.1 Archivos modificados

- `lib/app/pages/tenant/maintenance/tenant_manage_maintenance/tenant_manage_maintenance_view.dart`
  - `initState`: reordenar para llamar `super.initState()` antes de `handleInitEdit`.
- `lib/app/pages/landlord/tenants/manage_tenant/manage_tenant_view.dart`
  - `initState`: reordenar para llamar `super.initState()` antes de `initEdit`.

#### 8.2 Archivo nuevo de test

- `test/tenant_manage_maintenance_init_edit_p3_6_test.dart` (RF-C2).

#### 8.3 Sin cambios en

- `TenantManageMaintenanceViewNotifier` (`handleInitEdit` sin cambios).
- `TenantProfileFormFieldNotifier` (`initEdit` sin cambios).
- Modelos `Maintenance`, `Tenant`, `User`, repositorios, backend, i18n, navegación, call sites.
- Otros views con el mismo anti-patrón (seguimiento P3-9).

#### 8.4 Referencia de patrón correcto (sin cambios)

- `lib/app/pages/tenant/tenant_manage_profile/pages/tenant_edit_profile_view.dart`
- `lib/app/pages/tenant/tenant_manage_profile/pages/tenant_setup_profile_view.dart`

---

### 9. Criterios de aceptación

- [x] CA-1: En `tenant_manage_maintenance_view.dart`, `super.initState()` se invoca antes de `handleInitEdit` (verificado por inspección del código).
- [x] CA-2: En `manage_tenant_view.dart`, `super.initState()` se invoca antes de `initEdit` (verificado por inspección del código).
- [x] CA-3: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-4: `fvm flutter test` en verde, incluyendo `test/tenant_manage_maintenance_init_edit_p3_6_test.dart`.
- [x] CA-5: El test unitario verifica que `handleInitEdit` setea `selectedPropertyId`, `titleController.text`, `descriptionController.text` e `images` según el modelo (CA-6 del grilling).
- [ ] CA-6 (manual, pendiente): Abrir "Edit Maintenance Request" en emulador y verificar que propiedad, título, descripción e imágenes se poblaron.
- [ ] CA-7 (manual, pendiente): Abrir "Edit Tenant" en emulador y verificar que los campos del formulario de perfil se poblaron.

---

### 10. Fuera de alcance

- Normalizar el mismo anti-patrón en los demás views (property step pages, `landlord_manage_property_view`, `landlord_manage_amenities_view`, `landlord_manage_labor`, `landlord_manage_facilities`, `landlord_manage_amenities`). Seguimiento como **P3-9** (a añadir al plan de acción).
- Añadir `notifyListeners()` a `handleInitEdit`/`initEdit` (hallazgo separado; inefectivo durante `initState`).
- Garantizar supervivencia del provider autoDispose entre `initState` y `build` (keepAlive) — solo si la validación manual detecta pérdida de datos.
- Cambios en los providers, modelos, repositorios, backend o i18n.
- Widget tests de los views en modo edición (P5-2).
- Refactor de god files (P4-9).

---

### 11. Riesgos y dependencias

- **Riesgo:** El reorden no cambia el comportamiento observable en el primer render (initEdit ya corría antes de `build`); el beneficio es de seguridad/correctitud del ciclo de vida. Mitigación: mantener el callback idéntico y solo cambiar el orden.
- **Riesgo:** Si algún `validator`/campo depende de `super.initState()` para inicializar un controller, el reorden podría revelar un problema latente. Mitigación: `fvm flutter analyze` + smoke manual.
- **Riesgo:** El test unitario de `handleInitEdit` requiere construir un `Maintenance` con imágenes `DynamicFileType`; si el constructor de `DynamicFileType` cambia, el test se ajusta. Mitigación: usar el mismo patrón de construcción que el modelo.
- **Dependencia:** SPEC 00 (Fase 0) implementado para ejecutar `fvm flutter analyze` en CI.
- **Dependencia:** FVM con Flutter 3.35.0 / Dart 3.9.0 (P0-2) para reproducibilidad.
- **Dependencia:** `httpDioClientProvider` override pattern (P3-1) para tests sin IO real.

---

### 12. Plan de implementación (alto nivel)

- Fase 1: Editar `tenant_manage_maintenance_view.dart` — reordenar `initState` (`super.initState()` primero).
- Fase 2: Editar `manage_tenant_view.dart` — reordenar `initState` (`super.initState()` primero).
- Fase 3: Crear `test/tenant_manage_maintenance_init_edit_p3_6_test.dart` con el caso de CA-5.
- Fase 4: Ejecutar `fvm flutter analyze` y confirmar 0 issues.
- Fase 5: Ejecutar `fvm flutter test` y confirmar verde.
- Fase 6: Validación manual en emulador (CA-6, CA-7) y captura antes/después.
- Fase 7: Commit `fix: reorder super.initState before initEdit in maintenance and tenant manage views (P3-6)`.

---

### 13. Verificación manual (pendiente — CA-6, CA-7)

**Pasos:**
1. Compilar y ejecutar en emulador (`fvm flutter run`).
2. Abrir "Edit Maintenance Request" desde un mantenimiento existente; verificar que propiedad, título, descripción e imágenes se poblaron (CA-6).
3. Abrir "Edit Tenant" desde un tenant existente; verificar que los campos del formulario de perfil se poblaron (CA-7).
4. Guardar en ambos casos y verificar que no hay regresión (campos enviados correctamente).

**Evidencia a registrar:** capturas de ambos views en modo edición (opcional).

---

### 14. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: alcance limitado a los dos archivos del plan con seguimiento P3-9 para el resto; reorden únicamente; patrón existente asumido suficiente frente a autoDispose; `notifyListeners` fuera de alcance; tests (b) con test unitario de `handleInitEdit`; CA manual pendiente).