# SPEC 04 (P4-4a) — Unificar paginación: vistas standalone

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1, P4-2, P4-3)
> **Date:** 2026-11-29
> **Objective:** Convertir las 3 vistas cuyo `ConsumerState` instancia un `PagingController` crudo para que usen `PaginatedControllerMixin<T>`, unificando la lógica fetch/append/error y disponiendo el controller, sin cambiar contratos con backend ni UX.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `PaginatedControllerMixin<T>` | mixin mínimo (fetch/append/error) | Obligatoria (existente) | Bajo | Alto (unificación) | — | Reutilizar sin enriquecer (Q3) |
| Vistas standalone con `PagingController` crudo | 3 archivos (tenant all/recommended property, withdraw history) | Obligatoria | Bajo | Medio (consistencia, dispose) | 0.5 día | Adoptar mixin |
| `pageDispose()` no llamado | leak en 9+3 vistas | Recomendada | Bajo | Bajo-Medio | 0.5 día | Añadir `pageDispose()` en `dispose()` (Q4) |
| `PagingController` (infinite_scroll) | 4.x | Opcional | Bajo | Bajo | — | Sin cambio de versión |

## 1. Contexto y problema

- **Problema:** 3 vistas (`TenantAllPropertyView`, `TenantRecommendedPropertyView`, `LandlordWithdrawHistoryView`) instancian `PagingController<int, T>(firstPageKey: 1)` directamente en su `ConsumerState` y duplican a mano la lógica de fetch/append/last-page/error que ya existe en `PaginatedControllerMixin<T>` (`lib/app/core/helpers/_pagination_mixin.dart`). Además, ninguna dispone el controller (`pageDispose()` nunca se llama), generando fugas. Esto mantiene dos implementaciones de paginación coexistiendo (deuda tecnológica §1/§5).
- **Motivación:** Cumplir P4-4a del plan de acción: "Unificar paginación — 14 vistas manuales — Uso de mixin". Primera mitad del trabajo (las 3 vistas standalone); la segunda mitad (11 providers `ChangeNotifier`) se cubre en SPEC 04 (P4-4b).
- **Alcance:** solo las 3 vistas listadas. No se tocan los 11 providers, ni el mixin (se mantiene mínimo), ni los 9 views que ya usan el mixin más allá de añadir `pageDispose()` (Q4).

## 2. Objetivos

- Objetivo 1: las 3 vistas declaran `with PaginatedControllerMixin<T>` y dejan de instanciar `PagingController` directamente.
- Objetivo 2: cada vista implementa `fetchData(int page)` devolviendo el resultado del repositorio (`Future<PaginatedListModel<T>>`), delegando fetch/append/error al mixin.
- Objetivo 3: cada vista llama a `initPaging()` (y `initRefreshListener()` si aplica) en `initState()`, siguiendo el patrón de las 9 vistas existentes.
- Objetivo 4: cada vista llama a `pageDispose()` en `dispose()` (Q4), eliminando la fuga del controller.
- Objetivo 5: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|-------|--------|-----------|
| Desarrollador | Convierte una vista standalone al mixin | Código de paginación unificado; menos duplicación |
| Vista | Llama `pagingController.refresh()` | El mixin re-fetcha desde la primera página |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| QA | Abre las 3 pantallas y pagina/refresh | Comportamiento idéntico al anterior |

## 4. Requisitos funcionales

- RF-1: Las 3 vistas listadas en §8 añaden `with PaginatedControllerMixin<T>` a su `ConsumerState`.
- RF-2: Se elimina el campo `final/late final pagingController = PagingController<int, T>(firstPageKey: 1)`; el controller pasa a ser provisto por el mixin (mismo nombre `pagingController`, sin cambios en las vistas consumidoras).
- RF-3: Se elimina el método `fetchPage(int pageKey)` (void) y se implementa `@override Future<PaginatedListModel<T>> fetchData(int page)` devolviendo la llamada al repositorio (envuelta en `Future.microtask` como en las vistas existentes). Los filtros/búsqueda se leen dentro de `fetchData` desde los campos de instancia (`searchController.text`, `selectedFilters`, etc.).
- RF-4: `initState()` llama a `initPaging()` (y `initRefreshListener()` si la vista registra event subs/tab listeners) siguiendo el orden existente de las 9 vistas con mixin (`initPaging(); initRefreshListener(); super.initState();`).
- RF-5: El registro de `EventSub<PropertyEvent>` / `EventSub<LandlordWithdrawEvent>` se mantiene, moviéndolo a `initRefreshListener()` cuando sea limpio, o conservándolo en `initState()`/`addPostFrameCallback` si depende de `context` (caso withdraw, que asigna fecha inicial). En cualquier caso, `pagingController.refresh()` sigue invocándose ante el evento.
- RF-6: `dispose()` llama a `pageDispose()` (además de cancelar `_eventSub` y disponer `searchController`/`TextEditingController` si aplica).
- RF-7: Las 9 vistas que ya usan el mixin reciben también `pageDispose()` en su `dispose()` (Q4), donde aún no lo llamen.
- RF-8: No se modifican firmas de repositorios, endpoints, ni UX (filtros, búsqueda, modales, refresh indicators).

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; sin cambios de firmas ni endpoints.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): código en inglés; comentarios en español solo si aportan valor.
- RNF-4 (alcance): no se añaden dependencias nuevas; el mixin no se enriquece (Q3).
- RNF-5 (leaks): controllers de paginación dispuestos en todas las vistas del alcance.

## 6. Flujos principales

### Flujo 1: Conversión de una vista
1. Añadir `with PaginatedControllerMixin<T>` a la clase state.
2. Eliminar el campo `pagingController` crudo.
3. Reemplazar `fetchPage` por `fetchData` que devuelve el resultado del repo.
4. En `initState`, llamar `initPaging()` (+ `initRefreshListener()`).
5. En `dispose`, llamar `pageDispose()`.
6. `fvm flutter analyze` verifica el contrato.

### Flujo 2: Paginación en runtime (sin cambio observable)
1. Usuario abre la pantalla → `initPaging` registra `_fetchPage`.
2. El `PagingController` solicita la primera página → `fetchData(1)` → repo.
3. El mixin decide `appendPage`/`appendLastPage` según `currentPage == lastPage`.
4. Pull-to-refresh / evento → `pagingController.refresh()` → re-fetch desde página 1.

## 7. Flujos alternativos / casos de error

- Si `fetchData` lanza → el mixin captura, llama `onPageError` (no-op por defecto) y asigna `pagingController.error`, mostrando el estado de error/retry existente. Sin cambio respecto al comportamiento crudo.
- Si la vista no tiene `searchController` (withdraw history) → `fetchData` no lo referencia; sin cambios.
- Si `initRefreshListener` no se sobrescribe → no-op; el event sub puede registrarse directamente en `initState`/`addPostFrameCallback` (caso withdraw con fecha inicial). Aceptable.
- Si `pageDispose()` se llama dos veces → `PagingController.dispose()` es idempotente en la práctica; no se espera doble llamada porque cada vista dispone una sola vez.

## 8. Modelo de datos / contratos

### Vistas a convertir (3)

| # | Archivo | Item type | Repo / método | Filtros en `fetchData` | Evento | searchController |
|---|---------|-----------|---------------|------------------------|--------|------------------|
| 1 | `lib/app/pages/tenant/tenant_property/tenant_all_property/tenant_all_property_view.dart` | `PropertyModel` | `propertyRepoProvider.getProperties(search, page, country, sorting, categoryId)` | `searchController.text`, `selectedFilters` (country/sortBy/category) | `PropertyEvent` | sí |
| 2 | `lib/app/pages/tenant/tenant_property/tenant_recommended_property/tenant_recommended_property_view.dart` | `PropertyModel` | `propertyRepoProvider.getProperties(..., showRecommended: country==null)` | igual que #1 + `showRecommended` | `PropertyEvent` | sí |
| 3 | `lib/app/pages/landlord/landlord_payments/landlord_withdraw/landlord_withdraw_history/landlord_withdraw_history_view.dart` | `WithdrawDetails` | `landlordWithdrawRepoProvider.getWithdrawRequests(page, fromDate, toDate)` | `filter` (fromDate/toDate) | `LandlordWithdrawEvent` | no |

### Archivos modificados (adicionales, Q4)
- Las 9 vistas existentes con mixin que no llamen `pageDispose()` en `dispose()`: añadir la llamada (ver lista en el subagente de exploración; incluye `landlord_property_list_view.dart`, `landlord_facility_list_view.dart`, `landlord_amenities_list_view.dart`, `landlord_application_list_view.dart`, `landlord_rent_invitation_list_view.dart`, `tenant_my_rent_list_view.dart`, `tenant_application_list_view.dart`, `search_results_view.dart`, `search_view.dart`).

### Archivos nuevos
- Ninguno (no se añaden dependencias).

### Clases/interfaces
- Sin cambios en interfaces; solo adopción del mixin existente.

## 9. Criterios de aceptación

- [x] CA-1: Las 3 vistas listadas declaran `with PaginatedControllerMixin<T>` y ya no instancian `PagingController<int,` directamente. (verificado por grep)
- [x] CA-2: Cada vista implementa `fetchData(int page)` devolviendo `Future<PaginatedListModel<T>>` (resultado del repo), sin lógica manual de append/last-page. (verificado por grep)
- [x] CA-3: Cada vista llama a `initPaging()` en `initState()`. (verificado por grep)
- [x] CA-4: Cada vista llama a `pageDispose()` en `dispose()`. (verificado por grep)
- [x] CA-5: Las 9 vistas existentes con mixin que carecían de `pageDispose()` ahora lo llaman. (12 archivos con pageDispose: 3 convertidas + 9 existentes)
- [x] CA-6: Búsqueda por grep: ningún constructor `PagingController<int,` en los 3 archivos convertidos. (exit 1 = sin coincidencias)
- [x] CA-7: `fvm flutter analyze --fatal-infos` 0 issues.
- [x] CA-8: `fvm flutter test` en verde (130+ tests, 0 fallos).
- [ ] CA-9: Verificación manual: las 3 pantallas paginan, refresh y retry funcionan como antes. (pendiente de QA en dispositivo/emulador; no verificable en este entorno)

## 10. Fuera de alcance

- Los 11 providers `ChangeNotifier` con `PagingController` crudo → SPEC 04 (P4-4b).
- Enriquecer el mixin (searchController lifecycle, filtros, logging) → P5 (Q3).
- Tests de widget para las vistas convertidas → P4-8/P5 (no hay widget tests existentes; añadirlos aquí sería scope creep). Verificación manual CA-9.
- Cambios de UX, filtros o endpoints.
- Reducción de god files → P4-9.

## 11. Riesgos y dependencias

- **Riesgo:** mover el registro de `EventSub` a `initRefreshListener()` puede cambiar el timing respecto a `addPostFrameCallback` (withdraw history asigna fecha inicial en `initState`). Mitigación: conservar el registro donde está si depende de `context`/fecha inicial; solo asegurar `pagingController.refresh()` ante el evento.
- **Riesgo:** `pageDispose()` en vistas que ya disponen el controller manualmente (ninguna de las 3 lo hace) → no hay doble dispose. Las 9 existentes tampoco disponían → seguro.
- **Riesgo:** olvidar `initPaging()` deja el controller sin listener → lista vacía. Mitigación: `fvm flutter analyze` no lo detecta; revisión manual + smoke CA-9.
- **Dependencia:** P4-1/P4-2/P4-3 implementados (contratos y DI unificados).
- **Dependencia de seguimiento:** P4-4b consumirá el mismo patrón para los 11 providers.

## 12. Plan de implementación (alto nivel)

- Fase 1: Convertir `TenantAllPropertyView` (vista más simple con filtros).
- Fase 2: Convertir `TenantRecommendedPropertyView`.
- Fase 3: Convertir `LandlordWithdrawHistoryView` (cuidado con fecha inicial en `initState`).
- Fase 4: Añadir `pageDispose()` en las 9 vistas existentes con mixin que carezcan de él.
- Fase 5: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.
- Fase 6: Verificación manual de las 3 pantallas (CA-9).

## 13. Preguntas abiertas

- (Resueltas en sesión de grill-me: alcance = 3 vistas standalone; arquitectura = adoptar mixin en view state; mixin mínimo; `pageDispose()` añadido; sub-spec separado de P4-4b; verificación por grep + tests existentes + smoke manual.)
- (Pendiente de decisión del mantenedor: ¿incluir un widget smoke test para `TenantAllPropertyView` en P4-8 con DI completo? Recomendación: sí, en P4-8, no en este sub-spec.)
