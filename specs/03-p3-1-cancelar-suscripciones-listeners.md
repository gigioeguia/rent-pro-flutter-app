# SPEC 03-P3-1 — Cancelar suscripciones y listeners (P3-1)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01-P1-7 (normalización de error parsing)
> **Date:** 2026-11-28
> **Objective:** Eliminar fugas de memoria y acumulación de listeners en providers ChangeNotifier, vistas detalle y vistas de lista con tabs, asegurando que cada `.listen` / `addListener` tenga su contraparte de cancelación/remoción en `dispose()`.

---

### 0. Evaluación de pila (grill-me)

| Componente | Estado actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Providers ChangeNotifier con `gEventListener.on<…>().listen` sin `dispose` | 11 archivos descartan la suscripción | Obligatoria | Medio | Alto (leak por instancia) | 1 día | Almacenar `StreamSubscription<T>? _eventSub` y cancelar en `dispose()` |
| Vistas detalle con `.listen` sin `dispose` | 10 archivos | Obligatoria | Medio | Alto (leak por instancia) | 0.5 día | Idem |
| Listeners de `DefaultTabController` registrados en `build()` | 12 archivos, se acumulan por rebuild | Obligatoria | Medio | Alto (N listeners por rebuild) | 1.5 días | Mover registro a `initState`/`didChangeDependencies` + `removeListener` en `dispose` |
| `ValueNotifier` sin `removeListener` | 4 archivos | Recomendada | Bajo | Bajo (notifier local) | 0.25 día | Disponer el notifier en `dispose()` |
| Migración a Riverpod `ref.onDispose` | No aplicable | No recomendada (fuera de alcance) | — | — | — | Diferir a P4-3 |
| Tests de cancelación dinámica (DevTools) | Sin infraestructura | Opcional | Bajo | Bajo | — | Evidencia manual opcional |

---

### 1. Contexto y problema

- **Problema:** Múltiples providers y vistas registran suscripciones a `gEventListener` y listeners de `DefaultTabController`/`ValueNotifier` sin cancelarlas al destruirse, provocando fugas de memoria, callbacks huérfanos y acumulación de listeners en cada rebuild (especialmente en tabs). El criterio de la Fase 3 es "Sin leaks".
- **Motivación:** Hallazgos de `.analisis/deuda_tecnologica.md` (suscripciones no canceladas, listeners de tabs en `build`) y `revision_funcional.md` (`landlord_property_list_view.dart:46-47`).
- **Alcance:** Todos los archivos inventariados en las secciones 8.1–8.4 (11 providers + 10 vistas detalle + 12 vistas con tabs + 4 ValueNotifier). No se migran a Riverpod ni se refactorizan god files (P4).

---

### 2. Objetivos

- Objetivo 1: Todo `.listen` sobre `gEventListener` almacena su `StreamSubscription` y la cancela en `dispose()`.
- Objetivo 2: Todo listener de `DefaultTabController` se registra una sola vez (en `initState`/`didChangeDependencies`) y se remueve en `dispose()`.
- Objetivo 3: Los 4 `ValueNotifier` locales se disponen en `dispose()`.
- Objetivo 4: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde.
- Objetivo 5: Al menos 2 tests unitarios de providers (maintenance + payments) verificando cancelación tras `dispose()`.

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Landlord/Tenant | Navega y sale de una vista de lista/detalle | Sin listeners huérfanos; memoria liberada |
| Landlord/Tenant | Cambia de tab repetidamente | No se acumulan listeners en `DefaultTabController` |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| QA | Revisión estática del checklist por archivo | Cada `.listen`/`addListener` tiene contraparte |

---

### 4. Requisitos funcionales

#### Grupo A — Providers ChangeNotifier (11 archivos)
- RF-A1: En cada provider, declarar campo `StreamSubscription<T>? _eventSub;` (o nombre equivalente al evento).
- RF-A2: Asignar el resultado de `gEventListener.on<…>().listen(...)` al campo.
- RF-A3: En `dispose()`, llamar `_eventSub?.cancel();` **antes** de `super.dispose()` y antes de disponer `pagingController`/`searchController`.
- RF-A4: Mantener el comportamiento de refresh existente (el callback del listen no cambia).

#### Grupo B — Vistas detalle (10 archivos)
- RF-B1: En cada vista `StatefulWidget`, declarar `StreamSubscription<T>? _eventSub;`.
- RF-B2: En `initState` (o `addPostFrameCallback` existente), asignar la suscripción al campo.
- RF-B3: Implementar/sobrescribir `dispose()` llamando `_eventSub?.cancel();` y luego `super.dispose();` (y disponer otros controllers existentes).
- RF-B4: No alterar el callback del listen ni la lógica de refresh.

#### Grupo C — Listeners de tabs en `build()` (12 archivos)
- RF-C1: Mover el registro `DefaultTabController.of(context).addListener(...)` / `DefaultTabControllerWrapper.of(context).addListener(...)` fuera de `build`/`Builder`.
- RF-C2: Registrar en `initState` si el controller está disponible sincrónicamente; de lo contrario en `didChangeDependencies`, guardando un flag `_tabListenerRegistered` para evitar doble registro.
- RF-C3: Almacenar la referencia al controller (`TabController? _tabController`) y al callback (`VoidCallback? _onTabChanged`) para poder removerlos.
- RF-C4: En `dispose()`, llamar `_tabController?.removeListener(_onTabChanged!)` (si no es null) y limpiar referencias.
- RF-C5: Mantener la lógica de refresh/paginación existente del callback.

#### Grupo D — ValueNotifier (4 archivos)
- RF-D1: En `dispose()`, llamar `notifier.dispose()` para los notifiers locales (`selectedFilterNotifier`, etc.), lo que remueve listeners automáticamente.
- RF-D2: Asegurar que no se invoque el listener tras dispose (no llamar `pagingController.refresh` después).

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firmas públicas de providers/vistas sin cambios; solo gestión de suscripciones.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): providers deben permitir inyectar/fakear el event bus para tests; si no es posible, documentar como deuda P4-6.
- RNF-5 (consistencia): seguir el patrón existente de `_apiEventSub` en `landlord_property_list_view.dart`.

---

### 6. Flujos principales

#### Flujo 1: Salida de vista de lista
1. Usuario sale de la vista (pop/back).
2. `dispose()` cancela `_eventSub` y remueve listener de tabs.
3. No quedan callbacks huérfanos.

#### Flujo 2: Rebuild de vista con tabs
1. Vista se reconstruye (cambio de estado).
2. El listener de tabs **no** se registra de nuevo (solo en `initState`/`didChangeDependencies` con flag).
3. Solo un listener activo por instancia.

---

### 7. Flujos alternativos / casos de error

- Si `DefaultTabController.of(context)` es null en `initState`, registrar en `didChangeDependencies` y guardar flag.
- Si el provider se dispone antes de que la suscripción se asigne (p. ej. dispose rápido), `_eventSub?.cancel()` es seguro (null-safe).
- Si un listener de tabs se registra dos veces por error, el flag `_tabListenerRegistered` lo previene.

---

### 8. Modelo de datos / contratos

#### 8.1 Providers ChangeNotifier (Grupo A) — 11 archivos
1. `lib/app/pages/tenant/maintenance/tenant_maintenance_list/_tenant_maintenance_list_view_provider.dart` (MaintenanceEvent)
2. `lib/app/pages/landlord/landlord_maintenance/landlord_maintenance_list/_landlord_maintenance_list_view_provider.dart` (MaintenanceEvent)
3. `lib/app/pages/tenant/tenant_wishlist/_tenant_wishlist_view_provider.dart` (PropertyEvent)
4. `lib/app/pages/landlord/tenants/tenant_list/_tenant_list_view_provider.dart` (LandlordTenantEvent)
5. `lib/app/pages/landlord/landlord_labor/landlord_labor_list/_landlord_labor_list_view_provider.dart` (LandlordLaborEvent)
6. `lib/app/pages/landlord/landlord_payments/landlord_deposit_utility_payment_list/_landlord_deposit_utility_payment_list_view_provider.dart` (PaymentsEvent)
7. `lib/app/pages/landlord/landlord_payments/landlord_refund_request_list/_landlord_refund_request_list_view_provider.dart` (PaymentsEvent)
8. `lib/app/pages/landlord/landlord_payments/landlord_rent_payment_list/_landlord_deposit_utility_payment_list_view_provider.dart` (PaymentsEvent)
9. `lib/app/pages/tenant/tenant_payments/tenant_rent_payment_list/_tenant_rent_payment_list_view_provider.dart` (PaymentsEvent)
10. `lib/app/pages/tenant/tenant_payments/refund_requests/tenant_refund_request_list/_tenant_refund_request_list_view_provider.dart` (PaymentsEvent)
11. `lib/app/pages/tenant/tenant_payments/tenant_security_deposit/_tenant_security_deposit_list_provider.dart` (PaymentsEvent)

#### 8.2 Vistas detalle (Grupo B) — 10 archivos
1. `lib/app/pages/tenant/maintenance/tenant_maintenance_details/tenant_maintenance_details_view.dart` (MaintenanceEvent, :28)
2. `lib/app/pages/landlord/landlord_maintenance/landlord_maintenance_details/landlord_maintenance_details_view.dart` (MaintenanceEvent, :31)
3. `lib/app/pages/landlord/landlord_dashboard/landlord_dashboard_view.dart` (dynamic, :51)
4. `lib/app/pages/landlord/landlord_payments/landlord_withdraw/landlord_withdraw_request/landlord_withdraw_request_view.dart` (LandlordWithdrawEvent, :34)
5. `lib/app/pages/landlord/landlord_payments/landlord_withdraw/landlord_withdraw_history/landlord_withdraw_history_view.dart` (LandlordWithdrawEvent, :62)
6. `lib/app/pages/landlord/tenants/tenant_details/tenant_details_view.dart` (LandlordTenantEvent, :32)
7. `lib/app/pages/landlord/landlord_labor/landlord_labor_details/landlord_labor_details_view.dart` (LandlordLaborEvent, :28)
8. `lib/app/pages/tenant/tenant_my_rent/tenant_my_rent_details/tenant_my_rent_details_view.dart` (MyRentEvent, :35)
9. `lib/app/pages/tenant/tenant_property/tenant_all_property/tenant_all_property_view.dart` (PropertyEvent, :63)
10. `lib/app/pages/tenant/tenant_property/tenant_recommended_property/tenant_recommended_property_view.dart` (PropertyEvent, :64)

#### 8.3 Vistas con tabs en `build()` (Grupo C) — 12 archivos
1. `lib/app/pages/landlord/landlord_property/landlord_property_list/landlord_property_list_view.dart` (:46) — ya cancela `_apiEventSub` en dispose; solo mover tab listener
2. `lib/app/pages/landlord/landlord_maintenance/landlord_maintenance_list/landlord_maintenance_list_view.dart` (:30)
3. `lib/app/pages/landlord/landlord_application/landlord_application_list/landlord_application_list_view.dart` (:31)
4. `lib/app/pages/landlord/tenants/tenant_list/tenant_list_view.dart` (:30)
5. `lib/app/pages/landlord/landlord_payments/landlord_deposit_utility_payment_list/landlord_deposit_utility_payment_list_view.dart` (:29)
6. `lib/app/pages/landlord/landlord_payments/landlord_refund_request_list/landlord_refund_request_list_view.dart` (:29)
7. `lib/app/pages/landlord/landlord_payments/landlord_rent_payment_list/landlord_rent_payment_list_view.dart` (:29)
8. `lib/app/pages/landlord/landlord_rent_invitation/landlord_rent_invitation_list/landlord_rent_invitation_list_view.dart` (:48)
9. `lib/app/pages/tenant/tenant_application/tenant_application_list/tenant_application_list_view.dart` (:30)
10. `lib/app/pages/tenant/tenant_my_rent/tenant_my_rent_list/tenant_my_rent_list_view.dart` (:51)
11. `lib/app/pages/landlord/landlord_home/landlord_home_view.dart` (:40) — `DefaultTabControllerWrapper`
12. `lib/app/pages/tenant/tenant_home/tenant_home_view.dart` (:49) — `DefaultTabControllerWrapper`

#### 8.4 ValueNotifier (Grupo D) — 4 archivos
1. `lib/app/pages/landlord/landlord_application/landlord_application_list/landlord_application_list_view.dart` (:212) — `selectedFilterNotifier`
2. `lib/app/pages/landlord/landlord_rent_invitation/landlord_rent_invitation_list/landlord_rent_invitation_list_view.dart` (:200) — `selectedFilterNotifier`
3. `lib/app/pages/tenant/tenant_application/tenant_application_list/tenant_application_list_view.dart` (:213) — `selectedFilterNotifier`
4. `lib/app/pages/tenant/tenant_my_rent/tenant_my_rent_list/tenant_my_rent_list_view.dart` (:191) — `selectedFilterNotifier`

#### 8.5 Archivos nuevos
- `test/p3_1_provider_event_subscription_cancel_test.dart` — tests de cancelación para al menos 2 providers (maintenance + payments).

#### 8.6 Sin cambios en
- Modelos, repositorios, backend, i18n, navegación.

---

### 9. Criterios de aceptación

- [x] CA-1: Los 11 providers del Grupo A cancelan `_eventSub` en `dispose()`.
- [x] CA-2: Las 10 vistas del Grupo B cancelan `_eventSub` en `dispose()`.
- [x] CA-3: Las 12 vistas del Grupo C registran el listener de tabs una sola vez y lo remueven en `dispose()`.
- [x] CA-4: Los 4 casos del Grupo D disponen el notifier en `dispose()`.
- [x] CA-5: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-6: `fvm flutter test` en verde (existentes + tests nuevos).
- [x] CA-7: Al menos 2 tests unitarios de providers verifican cancelación tras `dispose()`.
- [ ] CA-8 (manual, opcional): Validación con DevTools memory profiler sin leaks evidentes.

---

### 10. Fuera de alcance

- Migración a Riverpod `ref.onDispose` / `ref.listen` (P4-3).
- Refactor de god files (P4-9).
- Tests de widget para listeners de tabs (opcional, diferido).
- Cambios en el event bus o en la arquitectura de navegación.
- Cancelación de `StreamSubscription` ya manejados correctamente (sección 6 del inventario) — no tocar.

---

### 11. Riesgos y dependencias

- **Riesgo:** En vistas con `addPostFrameCallback`, mover el registro del listener puede cambiar el timing del primer refresh. Mitigación: mantener el callback idéntico y solo cambiar dónde se registra.
- **Riesgo:** `DefaultTabController.of(context)` puede ser null en `initState` en algunas vistas; mitigación: usar `didChangeDependencies` con flag.
- **Riesgo:** Tests de cancelación requieren fake del event bus; si no existe infraestructura de mocks, documentar como deuda P4-6 y limitar tests a verificación de no-crash.
- **Dependencia:** Ninguna bloqueante.

---

### 12. Plan de implementación (alto nivel)

- Fase 1: Grupo A — providers (11 archivos): agregar campo + cancel en dispose.
- Fase 2: Grupo B — vistas detalle (10 archivos): agregar campo + cancel en dispose.
- Fase 3: Grupo C — vistas con tabs (12 archivos): mover registro + flag + removeListener.
- Fase 4: Grupo D — ValueNotifier (4 archivos): dispose en dispose().
- Fase 5: Tests unitarios de 2 providers (maintenance + payments).
- Fase 6: `fvm flutter analyze` + `fvm flutter test`.

---

### 13. Verificación manual (pendiente — CA-8, opcional)

**Pasos:**
1. Abrir DevTools → Memory.
2. Navegar a una vista de lista con tabs, cambiar de tab 5 veces, salir.
3. Tomar snapshot y verificar que no hay listeners acumulados ni instancias retenidas.
4. Repetir con una vista detalle.

**Evidencia a registrar:** capturas de snapshot (opcional).

---

### 14. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: alcance total A+B+C+D; patrón `StreamSubscription? _eventSub` + cancel en dispose; tabs en initState/didChangeDependencies con flag; dispose de notifier; tests de 2 providers; criterio estático).
