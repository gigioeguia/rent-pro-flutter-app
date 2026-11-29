# SPEC 04 (P4-2) — Interfaces de repositorios no críticos

> **Status:** Implementado
> **Depends on:** SPEC 04 (P4-1), SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9)
> **Date:** 2026-11-29
> **Objective:** Definir contratos abstractos (`I*Repository`) para los 4 repositorios no críticos (Dashboard, Withdraw, LandlordTenant, Labor) y que cada implementación concreta los declare con `implements`, sin alterar firmas ni comportamiento, siguiendo el patrón de P4-1.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Interfaces de repositorios (no críticos) | inexistentes | Obligatoria | Bajo | Alto (contratos testables, mocking uniforme) | 1-2 días | Crear `I*Repository` abstract + `implements` en concretos |
| `BaseRepository` | abstract class (solo PropertyRepository) | Recomendada | Bajo | Medio | 0.5 día | Mantener como base de implementación; no es interfaz |
| DI unificado (`HTTPDioClient` vs `Ref`) | inconsistente | Obligatoria (P4-3) | Medio | Alto | 3-5 días | **Fuera de alcance**; documentado para P4-3 |
| Mocking (`mocktail`) | no instalado | Recomendada | Bajo | Alto | 0.5 día | Agregar en P4-6; P4-2 solo prepara contratos |

## 1. Contexto y problema

- **Problema:** Los repositorios no críticos (`LandlordDashboardRepository`, `LandlordWithdrawRepository`, `LandlordTenantRepository`, `LandlordLaborRepository`) no declaran ningún contrato abstracto, por lo que no pueden sustituirse por mocks en tests ni verificarse contra un contrato uniforme. P4-1 dejó documentados como diferidos.
- **Motivación:** Completar P4-2 del plan de acción: "Interfaces de repositorios no críticos — Contratos testables + tests de contrato (asignabilidad) para los 4 repos, siguiendo el patrón de P4-1".
- **Alcance:** Crear 4 interfaces abstractas (`IDashboardRepository`, `IWithdrawRepository`, `ITenantRepository`, `ILaborRepository`) con los métodos públicos exactos de cada concreto, y añadir `implements` + `@override` a las 4 clases. No se refactorizan constructores ni DI (P4-3). No se incluyen eventos ni providers en las interfaces.

## 2. Objetivos

- Objetivo 1: existir un contrato abstracto `I*Repository` por cada repo no crítico, con todos sus métodos públicos y firmas exactas.
- Objetivo 2: cada clase concreta declare `implements I*Repository` sin cambiar su implementación ni sus firmas.
- Objetivo 3: los contratos sean mockeables (solo métodos; sin estado interno ni `Ref`/`HTTPDioClient`).
- Objetivo 4: agregar tests de contrato que verifiquen asignabilidad de cada repo a su interfaz.
- Objetivo 5: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Declara `implements IDashboardRepository` en `LandlordDashboardRepository` | El compilador verifica que todos los métodos del contrato existen |
| Test | Sustituye `IWithdrawRepository` por un mock en un notifier | Notifier testeable sin red |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| Revisor | Consulta la interfaz para conocer el contrato | Contrato único y documentado |

## 4. Requisitos funcionales

- RF-1: Añadir a `lib/app/data/repositories/contracts/_repository_contracts.dart` las interfaces:
  - `IDashboardRepository`
  - `IWithdrawRepository`
  - `ITenantRepository`
  - `ILaborRepository`
- RF-2: Cada interfaz declara **solo métodos públicos** (sin getters de estado, sin `ref`, sin `dioClient`, sin `eventBus`). Solo firmas `Future<…> method(…)`.
- RF-3: Los métodos que devuelven `Either<String, T>` mantienen ese tipo en la interfaz.
- RF-4: Las clases concretas añaden `implements I*Repository`:
  - `class LandlordDashboardRepository implements IDashboardRepository`
  - `class LandlordWithdrawRepository implements IWithdrawRepository`
  - `class LandlordTenantRepository implements ITenantRepository`
  - `class LandlordLaborRepository implements ILaborRepository`
- RF-5: Se añade `@override` a cada método implementado.
- RF-6: No modificar implementaciones, firmas, parámetros por defecto ni cuerpos de métodos.
- RF-7: Tests de contrato en `test/repository_contracts_p4_2_test.dart`:
  - T1: `LandlordDashboardRepository(client)` es asignable a `IDashboardRepository`.
  - T2: `LandlordWithdrawRepository(client)` es asignable a `IWithdrawRepository`.
  - T3: `LandlordTenantRepository(client)` es asignable a `ITenantRepository`.
  - T4: `LandlordLaborRepository(client)` es asignable a `ILaborRepository`.
- RF-8: Las interfaces no incluyen eventos (`*Event` enums) ni providers ni typedefs locales; los typedefs se sustituyen por su tipo base (`PaginatedListModel<…>`).

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; no cambia firmas públicas ni comportamiento.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés (`I*Repository`); comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): interfaces puras, sin `BuildContext`, sin dependencias de `Ref`/`HTTPDioClient`.
- RNF-5 (alcance): no se añaden dependencias nuevas.

## 6. Flujos principales

### Flujo 1: Declaración de interfaz
1. Se crea `IDashboardRepository` con los métodos públicos de `LandlordDashboardRepository`.
2. `LandlordDashboardRepository` añade `implements IDashboardRepository`.
3. `fvm flutter analyze` verifica que el contrato se cumple (0 issues).

### Flujo 2: Uso en tests de contrato
1. Test construye `HTTPDioClient` con Dio mock.
2. Instancia `LandlordDashboardRepository(client)`.
3. Asigna a variable tipada `IDashboardRepository repo = dashboardRepo;`.
4. Verifica asignabilidad.

## 7. Flujos alternativos / casos de error

- Si una interfaz omite un método público por error → `fvm flutter analyze` falla en la clase concreta (`missing implementation`).
- Si un método tiene parámetros opcionales con valores por defecto → la interfaz debe repetirlos exactamente.
- Los repos no extienden `BaseRepository` (reciben `HTTPDioClient` directo), por lo que no hay mixins que plegar en la interfaz.

## 8. Modelo de datos / contratos

### `IDashboardRepository`
- `Future<DashboardDataModel<T>> getDashboardData<T>({required String path, required T Function(Map<String, dynamic>) dataType, DashboardFilterModel? filter})`

### `IWithdrawRepository`
- `Future<AdminWithdrawMethodModel> getAdminWithdrawMethods()`
- `Future<UserWithdrawMethodModel> getUserWithdrawMethods()`
- `Future<Either<String, UserWithdrawMethod>> manageUserWithdrawMethod({int? id, required UserWithdrawMethod data})`
- `Future<Either<String, String>> deleteUserWithdrawMethod(int id)`
- `Future<Either<String, WithdrawDetailsModel>> createUserWithdrawRequest({required int methodId, required num amount})`
- `Future<PaginatedListModel<WithdrawDetails>> getWithdrawRequests({int page = 1, bool noPaging = false, String? fromDate, String? toDate})`
- `Future<WithdrawSummaryModel> getWithdrawSummary(int id)`

### `ITenantRepository`
- `Future<PaginatedListModel<Tenant>> getTenants({int page = 1, String? search, String? filter, bool noPaging = false})`
- `Future<TenantDetails> getTenant(int id)`
- `Future<Tenant> manageTenant({int? id, required Tenant tenant})`

### `ILaborRepository`
- `Future<PaginatedListModel<Labor>> getLabors({int page = 1, bool noPaging = false})`
- `Future<Labor> getLabor(int id)`
- `Future<Either<String, Labor>> manageLabor({int? id, required Labor labor})`
- `Future<Either<String, String>> deleteLabor(int id)`

### Archivos
- **Modificados:**
  - `lib/app/data/repositories/contracts/_repository_contracts.dart` (añadir 4 interfaces)
  - `lib/app/data/repositories/landlord/dashboard/_dashboard_repository.dart` (+ `implements` + `@override`)
  - `lib/app/data/repositories/landlord/withdraw/_withdraw_repository.dart` (+ `implements` + `@override`)
  - `lib/app/data/repositories/landlord/tenants/_landlord_tenant_repository.dart` (+ `implements` + `@override`)
  - `lib/app/data/repositories/landlord/labor/_labor_repository.dart` (+ `implements` + `@override`)
- **Nuevos:**
  - `test/repository_contracts_p4_2_test.dart`

## 9. Criterios de aceptación

- [x] CA-1: Existen interfaces `IDashboardRepository`, `IWithdrawRepository`, `ITenantRepository`, `ILaborRepository`.
- [x] CA-2: Las 4 clases concretas declaran `implements I*Repository`.
- [x] CA-3: `fvm flutter analyze --fatal-infos` 0 issues.
- [x] CA-4: Interfaces exportadas desde `repositories.dart` (ya existente).
- [x] CA-5: Tests T1–T4 (asignabilidad) en `test/repository_contracts_p4_2_test.dart` pasan.
- [x] CA-6: `fvm flutter test` en verde (existentes + nuevos).
- [x] CA-7: No se modificaron firmas ni cuerpos de métodos.
- [x] CA-8: No se incluyen eventos ni providers en las interfaces.

## 10. Fuera de alcance

- Refactor de constructores/DI → P4-3.
- `UserRepository` (AsyncNotifier) → P4-3.
- Mocking con mocktail → P4-6.
- Tests de comportamiento de repos → P4-8.
- Reducción de god files → P4-9.
- Cambios de UX o lógica de negocio.

## 11. Riesgos y dependencias

- **Riesgo:** generar la interfaz a mano puede omitir un método o parámetro opcional. Mitigación: copiar firma exacta y validar con `fvm flutter analyze`.
- **Riesgo:** parámetros opcionales con defaults no se propagan desde la interfaz a la implementación. Mitigación: repetir defaults en ambos lados.
- **Dependencia:** P4-1 implementado (patrón y archivo de contratos).
- **Dependencia de seguimiento:** P4-3 consumirá estas interfaces para inyectarlas en notifiers.

## 12. Plan de implementación (alto nivel)

- Fase 1: Añadir 4 interfaces a `_repository_contracts.dart`.
- Fase 2: Añadir `implements` + `@override` a las 4 clases concretas.
- Fase 3: Crear `test/repository_contracts_p4_2_test.dart` (T1–T4).
- Fase 4: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en sesión de grill-me: alcance = 4 repos no críticos; ubicación = mismo archivo de contratos; nombres = `IDashboardRepository`, `IWithdrawRepository`, `ITenantRepository`, `ILaborRepository`; providers sin cambio; `@override` sí; tests solo asignabilidad; archivo de tests nuevo; P4-1 sin modificar.)
