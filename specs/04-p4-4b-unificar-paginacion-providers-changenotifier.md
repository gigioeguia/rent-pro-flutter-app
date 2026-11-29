# SPEC 04 (P4-4b) — Unificar paginación: providers ChangeNotifier

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1, P4-2, P4-3, P4-4a)
> **Date:** 2026-11-29
> **Objective:** Convertir los 11 providers `ChangeNotifier` que instancian un `PagingController` crudo para que adopten `PaginatedControllerMixin<T>`, unificando la lógica fetch/append/error y disponiendo el controller, sin cambiar contratos con backend ni las vistas consumidoras.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `PaginatedControllerMixin<T>` | mixin mínimo | Obligatoria (existente) | Bajo | Alto (unificación) | — | Reutilizar sin enriquecer (Q3) |
| Providers `ChangeNotifier` con `PagingController` crudo | 11 archivos | Obligatoria | Bajo-Medio | Alto (consistencia, dispose, tests) | 1-2 días | Adoptar mixin (Q2 = Opción A) |
| `pageDispose()` no llamado | leak en 11 providers | Recomendada | Bajo | Bajo-Medio | 0.5 día | Añadir `pageDispose()` en `dispose()` (Q4) |
| Tests de providers (p3_1) | 2 providers instanciados | Recomendada | Bajo | Medio | 0.5 día | Añadir test representativo post-conversión |

## 1. Contexto y problema

- **Problema:** 11 providers `ChangeNotifier` (listados en §8) instancian `PagingController<int, T>(firstPageKey: 1)` y duplican a mano la lógica fetch/append/last-page/error ya existente en `PaginatedControllerMixin<T>`. Esto mantiene dos implementaciones de paginación coexistiendo (deuda tecnológica §1/§5) y, al igual que las vistas, no disponen el controller (fuga). La opción elegida (Q2 = A) mantiene la paginación dentro del provider (no se reubica al `ConsumerState`), minimizando el diff y preservando la propiedad del estado (filtros, search controllers, event subs).
- **Motivación:** Cumplir P4-4b del plan de acción, segunda mitad de P4-4.
- **Alcance:** solo los 11 providers. Las vistas consumidoras no cambian (siguen leyendo `controller.pagingController`). Las 3 vistas standalone se cubrieron en P4-4a.

## 2. Objetivos

- Objetivo 1: los 11 providers declaran `with PaginatedControllerMixin<T>` y dejan de instanciar `PagingController` directamente.
- Objetivo 2: cada provider implementa `fetchData(int page)` devolviendo el resultado del repositorio (`Future<PaginatedListModel<T>>`), delegando fetch/append/error al mixin.
- Objetivo 3: cada provider llama a `initPaging()` en su constructor (en lugar de `pagingController.addPageRequestListener(fetchPage)`).
- Objetivo 4: cada provider llama a `pageDispose()` en `dispose()` (Q4), manteniendo el cancel de `_eventSub` y el dispose de `searchController`.
- Objetivo 5: las vistas consumidoras no cambian.
- Objetivo 6: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde (incl. `p3_1_provider_event_subscription_cancel_test.dart` y un test nuevo representativo).

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|-------|--------|-----------|
| Desarrollador | Convierte un provider al mixin | Código de paginación unificado; sin cambios en vistas |
| Provider | Registra `initPaging()` en constructor | `_fetchPage` del mixin escucha peticiones de página |
| Vista | Lee `controller.pagingController` | Sin cambios; paginación idéntica |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| QA | Usa las pantallas asociadas | Comportamiento idéntico |

## 4. Requisitos funcionales

- RF-1: Los 11 providers listados en §8 añaden `with PaginatedControllerMixin<T>` a su clase `ChangeNotifier`.
- RF-2: Se elimina el campo `final/late final pagingController = PagingController<int, T>(firstPageKey: 1)`; el controller pasa a ser provisto por el mixin (mismo nombre).
- RF-3: Se elimina el método `fetchPage(int pageKey)` (void) y se implementa `@override Future<PaginatedListModel<T>> fetchData(int page)` devolviendo la llamada al repositorio (envuelta en `Future.microtask`). Los filtros/búsqueda/fechas se leen dentro de `fetchData` desde los campos de instancia.
- RF-4: El constructor llama a `initPaging()` en lugar de `pagingController.addPageRequestListener(fetchPage)`. El registro de `_eventSub` se mantiene en el constructor (o se mueve a un método equivalente), invocando `pagingController.refresh()` ante el evento.
- RF-5: `dispose()` llama a `pageDispose()` (además de cancelar `_eventSub` y disponer `searchController`/filtros si aplica). El `super.dispose()` se mantiene al final.
- RF-6: Los providers con `late final pagingController` (labor) eliminan el `late` (el mixin lo provee como `final` inicializado).
- RF-7: Los providers con filtros por tab/fecha (`changeFilter`, `changeDataFilter`) mantienen su lógica, llamando a `pagingController.refresh()` como antes.
- RF-8: No se modifican vistas consumidoras, firmas de repositorios, endpoints ni UX.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; vistas sin cambios.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): código en inglés; comentarios en español solo si aportan valor.
- RNF-4 (alcance): no se añaden dependencias nuevas; el mixin no se enriquece (Q3).
- RNF-5 (leaks): controllers de paginación dispuestos en los 11 providers.

## 6. Flujos principales

### Flujo 1: Conversión de un provider
1. Añadir `with PaginatedControllerMixin<T>` a la clase.
2. Eliminar el campo `pagingController` crudo.
3. Reemplazar `fetchPage` por `fetchData` que devuelve el resultado del repo.
4. En el constructor, llamar `initPaging()` en lugar de `addPageRequestListener(fetchPage)`.
5. En `dispose`, llamar `pageDispose()`.
6. `fvm flutter analyze` verifica el contrato.

### Flujo 2: Paginación en runtime (sin cambio observable)
1. Vista hace `ref.watch(provider)` → provider construido → `initPaging()` registra `_fetchPage`.
2. `PagingController` solicita la primera página → `fetchData(1)` → repo.
3. El mixin decide `appendPage`/`appendLastPage` según `currentPage == lastPage`.
4. Evento → `_eventSub` → `pagingController.refresh()` → re-fetch desde página 1.

## 7. Flujos alternativos / casos de error

- Si `fetchData` lanza → el mixin captura, llama `onPageError` (no-op) y asigna `pagingController.error`. Sin cambio respecto al comportamiento crudo.
- Si el provider tiene `searchController` → se mantiene en el provider; `fetchData` lo lee. El dispose de `searchController` se mantiene.
- Si el provider tiene filtros por tab/fecha → se mantienen; `changeFilter`/`changeDataFilter` llaman a `pagingController.refresh()`.
- Si `pageDispose()` se llama dos veces → no se espera doble llamada (autoDispose dispone una sola vez).
- Si un test instancia el provider y lo dispone (patrón `p3_1`) → el event sub se cancela y el controller se dispone; el test debe seguir pasando (no accede a `pagingController` tras dispose).

## 8. Modelo de datos / contratos

### Providers a convertir (11)

| # | Archivo | Item type | Repo / método | Filtros en `fetchData` | Evento | searchController |
|---|---------|-----------|---------------|------------------------|--------|------------------|
| 1 | `lib/app/pages/tenant/tenant_wishlist/_tenant_wishlist_view_provider.dart` | `FavoriteProperty` | `propertyRepoProvider.getFavorites(page)` | — | `PropertyEvent` | no |
| 2 | `lib/app/pages/tenant/tenant_payments/tenant_security_deposit/_tenant_security_deposit_list_provider.dart` | `SecurityDepositDetails` | `paymentsRepoProvider.getSecurityDepositList(page)` | — | `PaymentsEvent` | sí |
| 3 | `lib/app/pages/tenant/tenant_payments/refund_requests/tenant_refund_request_list/_tenant_refund_request_list_view_provider.dart` | `RefundRequestDetails` | `paymentsRepoProvider.getRefundRequestList(page)` | — | `PaymentsEvent` | no |
| 4 | `lib/app/pages/tenant/tenant_payments/tenant_rent_payment_list/_tenant_rent_payment_list_view_provider.dart` | `RentPaymentDetails` | `paymentsRepoProvider.getRentPaymentList(page)` | — | `PaymentsEvent` | sí |
| 5 | `lib/app/pages/tenant/maintenance/tenant_maintenance_list/_tenant_maintenance_list_view_provider.dart` | `Maintenance` | `maintenanceRepoProvider.getMaintenanceList(page, search)` | `searchController.text` | `MaintenanceEvent` | sí |
| 6 | `lib/app/pages/landlord/landlord_labor/landlord_labor_list/_landlord_labor_list_view_provider.dart` | `Labor` | `laborRepoProvider.getLabors(page)` | — | `LandlordLaborEvent` | no |
| 7 | `lib/app/pages/landlord/landlord_payments/landlord_deposit_utility_payment_list/_landlord_deposit_utility_payment_list_view_provider.dart` | `SecurityDepositDetails` | `paymentsRepoProvider.getSecurityDepositList(page, status, fromDate, toDate)` | tab `selectedFilter` (PaymentStatus), date filter | `PaymentsEvent` | no |
| 8 | `lib/app/pages/landlord/landlord_payments/landlord_refund_request_list/_landlord_refund_request_list_view_provider.dart` | `RefundRequestDetails` | `paymentsRepoProvider.getRefundRequestList(page, status, fromDate, toDate)` | tab `selectedFilter`, date filter | `PaymentsEvent` | no |
| 9 | `lib/app/pages/landlord/landlord_maintenance/landlord_maintenance_list/_landlord_maintenance_list_view_provider.dart` | `Maintenance` | `maintenanceRepoProvider.getMaintenanceList(page, status, search)` | `selectedStatus` (MaintenanceStatus), `searchController.text` | `MaintenanceEvent` | sí |
| 10 | `lib/app/pages/landlord/tenants/tenant_list/_tenant_list_view_provider.dart` | `Tenant` | `landlordTenantRepoProvider.getTenants(page, search, filter)` | `selectedFilter` (TenantType), `searchController.text` | `LandlordTenantEvent` | sí |
| 11 | `lib/app/pages/landlord/landlord_payments/landlord_rent_payment_list/_landlord_deposit_utility_payment_list_view_provider.dart` | `RentPaymentDetails` | `paymentsRepoProvider.getRentPaymentList(page, status, fromDate, toDate)` | tab `selectedFilter`, date filter | `PaymentsEvent` | no |

### Archivos modificados
- Los 11 providers listados (conversión).
- `test/p3_1_provider_event_subscription_cancel_test.dart` se mantiene (no debe romperse; los providers siguen exponiendo `pagingController` y `_eventSub` se cancela al disponer).

### Archivos nuevos
- `test/p4_4b_pagination_provider_conversion_test.dart` (nombre sugerido) con casos T1–T3 (ver §9).

### Clases/interfaces
- Sin cambios en interfaces; solo adopción del mixin existente.

## 9. Criterios de aceptación

- [x] CA-1: Los 11 providers declaran `with PaginatedControllerMixin<T>` y ya no instancian `PagingController<int,` directamente. (verificado por grep)
- [x] CA-2: Cada provider implementa `fetchData(int page)` devolviendo `Future<PaginatedListModel<T>>` (resultado del repo), sin lógica manual de append/last-page.
- [x] CA-3: Cada provider llama a `initPaging()` en su constructor (y ya no `addPageRequestListener(fetchPage)`).
- [x] CA-4: Cada provider llama a `pageDispose()` en `dispose()`.
- [x] CA-5: Vistas consumidoras sin cambios de lógica/UX. Dos vistas (`tenant_wishlist_view.dart`, `landlord_labor_list_view.dart`) recibieron ajustes mínimos de imports (se añadió `core/core.dart` para que el mixin resuelva en el part y se eliminó el import redundante de `infinite_scroll_pagination`, que core re-exporta) para satisfacer `--fatal-infos`; sin cambio de comportamiento.
- [x] CA-6: Búsqueda por grep: ningún constructor `PagingController<int,` en los 11 archivos convertidos. (exit 1 = sin coincidencias)
- [x] CA-7: `fvm flutter analyze --fatal-infos` 0 issues.
- [x] CA-8: `fvm flutter test` en verde (133+ tests, 0 fallos), incluyendo `p3_1_provider_event_subscription_cancel_test.dart`.
- [x] CA-9: Nuevo test `test/p4_4b_pagination_provider_conversion_test.dart` con T1–T3: todos pasan.
- [ ] CA-10: Verificación manual: pantallas asociadas paginan, filtran, refresh y retry funcionan como antes. (pendiente de QA en dispositivo/emulador)

## 10. Fuera de alcance

- Las 3 vistas standalone → SPEC 04 (P4-4a) (debe implementarse antes o en paralelo; P4-4b depende de P4-4a solo por orden de PRs, no por código).
- Reubicar la paginación al `ConsumerState` de las vistas (Opción B) → tarea futura (no en P4-4).
- Enriquecer el mixin (searchController lifecycle, filtros, logging) → P5 (Q3).
- Tests de widget para las vistas consumidoras → P4-8/P5.
- Cambios de UX, filtros o endpoints.
- Reducción de god files → P4-9.

## 11. Riesgos y dependencias

- **Riesgo:** providers con `late final pagingController` (labor) requieren eliminar el `late`; si algún código referencia el controller antes de la construcción del mixin, falla. Mitigación: el mixin inicializa el campo en la declaración de la clase (antes del constructor), por lo que está disponible en el constructor.
- **Riesgo:** `fetchData` debe devolver el resultado del repo, no `void`. Si se olvida el retorno, `fvm flutter analyze` falla por tipo de retorno (`Future<PaginatedListModel<T>>`). Mitigación: el compilador lo detecta.
- **Riesgo:** los tests p3_1 instancian providers y acceden a `pagingController`? No (solo verifican cancelación). Pero si un test futuro accede tras dispose, fallará; documentar.
- **Riesgo:** doble dispose de `searchController` si se dispone en el provider y también en la vista (no ocurre; solo el provider lo posee).
- **Dependencia:** P4-4a implementado (orden de PRs).
- **Dependencia:** P4-1/P4-2/P4-3 implementados (contratos y DI unificados).

## 12. Plan de implementación (alto nivel)

- Fase 1: Convertir los 5 providers tenant (wishlist, security deposit, refund request list, rent payment list, maintenance list).
- Fase 2: Convertir los 6 providers landlord (labor, deposit utility payment list, refund request list, maintenance list, tenant list, rent payment list).
- Fase 3: Añadir `pageDispose()` en los 11 providers.
- Fase 4: Crear `test/p4_4b_pagination_provider_conversion_test.dart` (T1–T3).
- Fase 5: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.
- Fase 6: Verificación manual de las pantallas asociadas (CA-10).

## 13. Preguntas abiertas

- (Resueltas en sesión de grill-me: alcance = 11 providers; arquitectura = Opción A (provider adopta mixin); mixin mínimo; `pageDispose()` añadido; sub-spec separado de P4-4a; verificación por grep + tests existentes + test nuevo representativo.)
- (Pendiente de decisión del mantenedor: ¿migrar en P4-4c la paginación de los 11 providers al `ConsumerState` de sus vistas (Opción B) para unificar también la ubicación del estado? Recomendación: diferir a P5, ya que requiere mover filtros/eventos y es un refactor mayor.)
