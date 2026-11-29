# SPEC 04 — Definir interfaces de repositorios (P4-1)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9)
> **Date:** 2026-11-29
> **Objective:** Definir contratos abstractos (`I*Repository`) para los repositorios críticos (Payments, Property, MyRent, Maintenance, Application) y que cada implementación concreta los declare con `implements`, sin alterar firmas ni comportamiento, para habilitar mocking/testabilidad (P4-6/P4-8) sin tocar DI (P4-3).

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Interfaces de repositorios | inexistentes (solo `BaseRepository` abstract) | Obligatoria | Bajo | Alto (contratos testables, mocking uniforme) | 2-3 días | Crear `I*Repository` abstract + `implements` en concretos |
| `BaseRepository` | abstract class (solo PropertyRepository) | Recomendada | Bajo | Medio (ambigüedad: clase base vs interfaz) | 0.5 día | Mantener como base de implementación; no es interfaz |
| Mocking (`mocktail`) | no instalado | Recomendada | Bajo | Alto (tests de contrato) | 0.5 día | Agregar en P4-6; P4-1 solo prepara contratos |
| DI unificado (`HTTPDioClient` vs `Ref`) | inconsistente | Obligatoria (P4-3) | Medio | Alto | 3-5 días | **Fuera de alcance de P4-1**; documentado para P4-3 |
| `UserRepository` (AsyncNotifier) | estado + datos mezclados | Obligatoria (P4-3) | Medio | Alto | 3-5 días | **Fuera de alcance de P4-1**; cubierto en P4-3 |

## 1. Contexto y problema

- **Problema:** No existe ningún contrato abstracto para los repositorios. Las vistas y notifiers dependen directamente de clases concretas (`PaymentsRepository`, `PropertyRepository`, …), lo que impide sustituir la implementación en tests (mocking) y dificulta verificar que cada repo cumple un contrato uniforme. Solo `PropertyRepository` extiende `BaseRepository`; el resto recibe `HTTPDioClient` directamente, y `UserRepository` es un `AsyncNotifier` que mezcla estado y acceso a datos.
- **Motivación:** Cumplir P4-1 del plan de acción: "Definir interfaces de repositorios — Contratos testables". Desbloquea P4-6 (mocktail + harness), P4-7 (tests de modelos) y P4-8 (tests de repositorios críticos). No rompe contratos con backend ni cambia firmas públicas.
- **Alcance:** Crear interfaces abstractas para los **5 repositorios críticos** (Payments, Property, MyRent, Maintenance, Application) + `CommonRepository` (notificaciones/soporte/legal, dependencia transversal de P3). Cada interfaz declara los métodos públicos existentes con sus firmas exactas. Las implementaciones concretas añaden `implements I*Repository`. **No** se refactorizan constructores ni DI (P4-3). **No** se incluye `UserRepository` (P4-3). Los repos no críticos (Dashboard, Withdraw, LandlordTenant, Labor) quedan documentados como diferidos (ver §10).

## 2. Objetivos

- Objetivo 1: existir un contrato abstracto `I*Repository` por cada repo crítico, con todos sus métodos públicos y firmas exactas.
- Objetivo 2: cada clase concreta declare `implements I*Repository` sin cambiar su implementación ni sus firmas.
- Objetivo 3: los contratos sean mockeables (solo métodos; sin estado interno ni `Ref`/`HTTPDioClient` en la interfaz).
- Objetivo 4: agregar tests de contrato que instancien cada repo contra un `HTTPDioClient` con Dio mock y verifiquen que la implementación satisface la interfaz (compilación + llamada básica).
- Objetivo 5: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Declara `implements IPaymentsRepository` en `PaymentsRepository` | El compilador verifica que todos los métodos del contrato existen |
| Test | Sustituye `IPaymentsRepository` por un mock en un notifier | Notifier testeable sin red |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| Revisor | Consulta la interfaz para conocer el contrato de un repo | Contrato único y documentado |

## 4. Requisitos funcionales

- RF-1: Crear archivo `lib/app/data/repositories/contracts/_repository_contracts.dart` (o un archivo por repo en `lib/app/data/repositories/contracts/`) con las interfaces abstractas:
  - `IPaymentsRepository`
  - `IPropertyRepository` (incluye métodos de `FacilityRepoMixin` y `AmenityRepoMixin`)
  - `IMyRentRepository`
  - `IMaintenanceRepository`
  - `IApplicationRepository`
  - `ICommonRepository`
- RF-2: Cada interfaz declara **solo métodos públicos** (sin getters de estado, sin `ref`, sin `dioClient`, sin `eventBus`). Solo firmas `Future<…> method(…)`.
- RF-3: Los métodos que devuelven `Either<String, T>` mantienen ese tipo en la interfaz.
- RF-4: Las clases concretas añaden `implements I*Repository` en su declaración:
  - `class PaymentsRepository implements IPaymentsRepository { … }`
  - `class PropertyRepository extends BaseRepository implements IPropertyRepository { … }`
  - `class MyRentRepository implements IMyRentRepository { … }`
  - `class MaintenanceRepository implements IMaintenanceRepository { … }`
  - `class ApplicationRepository implements IApplicationRepository { … }`
  - `class CommonRepository implements ICommonRepository { … }`
- RF-5: Exportar las interfaces desde `lib/app/data/repositories/repositories.dart` (y por tanto desde `core.dart` si ya se exporta `repositories.dart`).
- RF-6: No modificar implementaciones, firmas, parámetros por defecto ni cuerpos de métodos.
- RF-7: Tests de contrato en `test/repository_contracts_p4_1_test.dart`:
  - T1: `PaymentsRepository(client)` es asignable a `IPaymentsRepository`.
  - T2: `PropertyRepository` (via `ProviderContainer` con override de `httpDioClientProvider`) es asignable a `IPropertyRepository`.
  - T3: `MyRentRepository(client)` es asignable a `IMyRentRepository`.
  - T4: `MaintenanceRepository(client)` es asignable a `IMaintenanceRepository`.
  - T5: `ApplicationRepository(client)` es asignable a `IApplicationRepository`.
  - T6: `CommonRepository(client)` es asignable a `ICommonRepository`.
  - T7: cada interfaz puede ser implementada por un mock mínimo (verificación de que el contrato es mockeable) — opcional, dependiente de mocktail (P4-6); si mocktail no está disponible, omitir T7 y documentar.
- RF-8: Las interfaces **no** incluyen eventos (`*Event` enums) ni providers; esos siguen en los archivos concretos.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; no cambia firmas públicas ni comportamiento.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés (`I*Repository`); comentarios en español solo si aportan valor; sin comentarios superfluos.
- RNF-4 (testabilidad): interfaces puras, sin `BuildContext`, sin dependencias de `Ref`/`HTTPDioClient`.
- RNF-5 (alcance): no se añaden dependencias nuevas en P4-1 (mocktail queda para P4-6).

## 6. Flujos principales

### Flujo 1: Declaración de interfaz
1. Se crea `IPaymentsRepository` con los métodos públicos de `PaymentsRepository`.
2. `PaymentsRepository` añade `implements IPaymentsRepository`.
3. `fvm flutter analyze` verifica que el contrato se cumple (0 issues).

### Flujo 2: Uso en tests de contrato
1. Test construye `HTTPDioClient` con Dio mock.
2. Instancia `PaymentsRepository(client)`.
3. Asigna a variable tipada `IPaymentsRepository repo = paymentsRepo;` (verifica asignabilidad).
4. Llama a un método básico (p. ej. `getOfflinePaymentMethodList`) y verifica respuesta mockeada.

### Flujo 3: Mocking futuro (P4-6)
1. Con mocktail instalado, `class MockPaymentsRepository extends Mock implements IPaymentsRepository`.
2. Notifier recibe `IPaymentsRepository` en lugar de concreto (refactor opcional en P4-3/P4-8).

## 7. Flujos alternativos / casos de error

- Si una interfaz omite un método público por error → `fvm flutter analyze` falla en la clase concreta (`missing implementation`). Mitigación: generar la interfaz a partir de los métodos públicos del concreto y revisar diff.
- Si un método tiene parámetros opcionales con valores por defecto → la interfaz debe repetirlos exactamente (Dart no hereda defaults de la interfaz a la implementación, pero la firma debe coincidir).
- `PropertyRepository` extiende `BaseRepository` y usa mixins → la interfaz incluye los métodos de los mixins; la clase concreta ya los tiene por mixin.
- `UserRepository` queda fuera (P4-3); no se crea `IUserRepository` en P4-1.

## 8. Modelo de datos / contratos

### Interfaces y métodos (firmas resumidas)

**`IPaymentsRepository`**
- `Future<PaginatedSecurityDepositListModel> getSecurityDepositList({int page, String? search, String? status, String? fromDate, String? toDate, bool noPaging})`
- `Future<SecurityDepositDetailsModel> getSecurityDepositDetails(int id)`
- `Future<PaginatedRentPaymentListModel> getRentPaymentList({int page, String? search, String? status, String? fromDate, String? toDate, bool noPaging})`
- `Future<OfflinePaymentMethodListModel> getOfflinePaymentMethodList()`
- `Future<Either<String, …>> manageOfflinePayment(…)`
- `Future<PaginatedRefundRequestListModel> getRefundRequestList({…})`
- `Future<RefundReasonListModel> getRefundReasonList()`
- `Future<Either<String, …>> manageRefundRequest(…)`
- `Future<Either<String, …>> makeRefundPayment(…)`
- `Future<Either<String, …>> approveRefundPayment(…)`
- `Future<InvoiceDetailsModel> getInvoiceDetails(int id)`

**`IPropertyRepository`** (incluye mixins)
- `Future<PaginatedPropertyListModel> getProperties({int page, String? search, String? status, …})`
- `Future<PropertyResponseModel> getProperty(int id)`
- `Future<PropertyModel> manageProperty(PropertyModel data)`
- `Future<String> deleteProperty(int id)`
- `Future<String> changePropertyVisibility({int id, bool visibility})`
- `Future<HouseTypeListModel> getHouseType()`
- `Future<Either<String, PropertyReview>> manageReview({…})`
- `Future<PaginatedFavoriteListModel> getFavorites({int page})`
- `Future<String> createFavorite(int propertyId)`
- `Future<String> deleteFavorite(int favoriteId)`
- (mixins) `getFacilities`, `manageFacility`, `deleteFacility`, `getAmenities`, `manageAmenity`, `deleteAmenity`

**`IMyRentRepository`**
- `Future<PaginatedRentListModel> getRentList({…})`
- `Future<RentDetailsModel> getRentDetails(int id)`
- `Future<Either<String, RentDetailsModel>> manageRentInvite({…})`
- `Future<Either<String, RentDetailsModel>> approveRent(int id, …)`
- `Future<Either<String, RentDetailsModel>> cancelRent(int id, {String? title, String? reason})`
- `Future<Either<String, RentDetailsModel>> acceptRent(int id, …)`
- `Future<Either<String, RentDetailsModel>> processRent(int id, …)`

**`IMaintenanceRepository`**
- `Future<PaginatedMaintenanceListModel> getMaintenanceList({…})`
- `Future<MaintenanceDetailsModel> getMaintenanceDetails(int id)`
- `Future<Either<String, MaintenanceDetailsModel>> manageMaintenance({…})`
- `Future<Either<String, MaintenanceDetailsModel>> rejectMaintenance(int id, …)`
- `Future<Either<String, MaintenanceDetailsModel>> approveMaintenance(int id, …)`
- `Future<Either<String, MaintenanceDetailsModel>> completeMaintenance(int id, …)`
- `Future<MaintenanceReportModel> getMaintenanceReport({…})`

**`IApplicationRepository`**
- `Future<PaginatedApplicationListModel> getApplicationList({…})`
- `Future<ApplicationDetailsModel> getApplicationDetails(int id)`
- `Future<ApplicationDetailsModel> manageApplication(Application data)`
- `Future<Either<String, ApplicationDetailsModel>> processApplication(…)`
- `Future<Either<String, ApplicationDetailsModel>> signApplication(…)`
- `Future<Either<String, ApplicationDetailsModel>> rejectApplication(…)`
- `Future<Either<String, ApplicationDetailsModel>> approveApplication(…)`

**`ICommonRepository`**
- `Future<LegalInfoModel> getTermsCondition()`
- `Future<LegalInfoModel> getAboutUs()`
- `Future<NotificationListModel> getNotifications()`
- `Future<Either<String, String>> markAllNotificationsAsRead()`
- `Future<Either<String, String>> markNotificationAsRead(String id)`
- `Future<ContactUsResponseModel> getSupportSession()`
- `Future<Either<String, ChatBubbleModel>> sendMessage({…})`

- **Archivos nuevos:**
  - `lib/app/data/repositories/contracts/_repository_contracts.dart` (o uno por interfaz)
  - `test/repository_contracts_p4_1_test.dart`
- **Archivos modificados:**
  - `lib/app/data/repositories/payments/_payments_repository.dart` (+ `implements`)
  - `lib/app/data/repositories/property/property_repository.dart` (+ `implements`)
  - `lib/app/data/repositories/my_rent/_my_rent_repository.dart` (+ `implements`)
  - `lib/app/data/repositories/maintenance/_maintenance_repository.dart` (+ `implements`)
  - `lib/app/data/repositories/application/_application_repository.dart` (+ `implements`)
  - `lib/app/data/repositories/common/_common_repository.dart` (+ `implements`)
  - `lib/app/data/repositories/repositories.dart` (exportar contratos)
- **Clases:** nuevas interfaces `I*Repository`; clases concretas sin cambio de API pública.
- **Contratos preservados:** todas las firmas y retornos se mantienen idénticos.

## 9. Criterios de aceptación

- [x] CA-1: Existen interfaces `IPaymentsRepository`, `IPropertyRepository`, `IMyRentRepository`, `IMaintenanceRepository`, `IApplicationRepository`, `ICommonRepository`.
- [x] CA-2: Las 6 clases concretas declaran `implements I*Repository`.
- [x] CA-3: `fvm flutter analyze --fatal-infos` 0 issues (incluye verificación de implementación completa).
- [x] CA-4: Interfaces exportadas desde `repositories.dart`.
- [x] CA-5: Tests T1–T6 (asignabilidad) en `test/repository_contracts_p4_1_test.dart` pasan.
- [x] CA-6: `fvm flutter test` en verde (existentes + nuevos).
- [x] CA-7: No se modificaron firmas ni cuerpos de métodos (diff solo añade `implements` + `@override` + archivo de contratos + tests).
- [x] CA-8: `UserRepository` no se incluye (documentado para P4-3).
- [x] CA-9: Repos no críticos (Dashboard, Withdraw, LandlordTenant, Labor) documentados como diferidos.

## 10. Fuera de alcance

- Refactor de constructores/DI (todos a `HTTPDioClient` o `Ref`) → P4-3.
- `UserRepository` (AsyncNotifier, estado + datos) → P4-3 (separar estado de datos).
- Repos no críticos (Dashboard, Withdraw, LandlordTenant, Labor): sus interfaces seguirán el mismo patrón (`IDashboardRepository`, `IWithdrawRepository`, `ITenantRepository`, `ILaborRepository`) en **P4-2** (nueva tarea del plan), o en un spec P4-1b si se decide ampliar alcance. **No se crean en P4-1** para mantener el cambio pequeño.
- Mocking con mocktail → P4-6 (P4-1 no añade dependencias).
- Tests de comportamiento de repos (endpoints/null-safety) → P4-8.
- Reducción de god files → P4-9.
- Cambios de UX o lógica de negocio.

## 11. Riesgos y dependencias

- **Riesgo:** generar la interfaz a mano puede omitir un método o un parámetro opcional. Mitigación: copiar firma exacta desde el concreto y validar con `fvm flutter analyze` (error si falta implementación).
- **Riesgo:** parámetros opcionales con defaults no se propagan desde la interfaz a la implementación (Dart). Mitigación: repetir defaults en ambos lados (ya existen en el concreto; añadirlos también en la interfaz).
- **Riesgo:** `PropertyRepository` requiere `Ref` en constructor → test de asignabilidad (T2) debe usar `ProviderContainer` con override de `httpDioClientProvider` (patrón de `auth_p1_4_test.dart`).
- **Dependencia:** P1-7 implementado (helper `httpErrorMessage`) — no afecta interfaces.
- **Dependencia:** P3 cerrada (notificaciones) — `ICommonRepository` incluye `markNotificationAsRead`.
- **Dependencia de seguimiento:** P4-3 (DI) consumirá estas interfaces para inyectarlas en notifiers.

## 12. Plan de implementación (alto nivel)

- Fase 1: Crear directorio `lib/app/data/repositories/contracts/` y archivo(s) de interfaces.
- Fase 2: Transcribir métodos públicos de cada repo crítico a su interfaz (copiar firmas exactas).
- Fase 3: Añadir `implements I*Repository` a las 6 clases concretas.
- Fase 4: Exportar contratos desde `repositories.dart`.
- Fase 5: Crear `test/repository_contracts_p4_1_test.dart` (T1–T6).
- Fase 6: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en sesión: alcance = repos críticos (Payments, Property, MyRent, Maintenance, Application, Common); DI unificado y UserRepository quedan para P4-3; tests de contrato incluidos; repos no críticos diferidos y documentados.)
- (Pendiente de decisión del mantenedor: ¿crear interfaces de repos no críticos en este mismo spec o en P4-3? Recomendación: P4-3, junto con la unificación de DI, para mantener PRs pequeños.)