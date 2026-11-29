# SPEC 04 (P4-6) — Agregar mocktail y harness de tests

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1, P4-2, P4-3, P4-4a, P4-4b, P4-5)
> **Date:** 2026-11-29
> **Objective:** Agregar la dependencia `mocktail` y un harness de tests reutilizable (mocks de las 10 interfaces de repositorios + helpers de infraestructura: cliente HTTP, Dio mock y `ProviderContainer`), sin refactorizar tests existentes ni añadir fixtures de modelos, para habilitar mocking uniforme en P4-8 y reducir boilerplate en tests.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Mocking (`mocktail`) | no instalado | Obligatoria | Bajo | Alto (mocks sin codegen, null-safe) | 0.25 día | `mocktail: ^1.0.5` en dev_dependencies |
| Mocks de repositorios | inexistentes (solo asignabilidad real en tests) | Obligatoria | Bajo | Alto (mocking uniforme de las 10 interfaces) | 0.5 día | `Mock…Repository extends Mock implements I…Repository` en `test/helpers/mocks.dart` |
| Helpers de infraestructura (`makeHttpClient`, `makeMockDio`, `makeContainer`) | duplicados en ~20 tests | Recomendada | Bajo | Medio (menos boilerplate, setup consistente) | 0.25 día | Centralizar en `test/helpers/test_helpers.dart` |
| Fixtures de modelos de dominio | inexistentes | Opcional | Bajo | Medio | — | **Fuera de alcance** (P4-7/P4-8) |
| Refactor de tests existentes al harness | — | Opcional | Medio | Bajo | — | **Fuera de alcance** (P4-8) |
| Codegen (`build_runner`/`mockito`) | ya presente para auto_route | No recomendada | Medio | Bajo | — | No usar; mocktail no requiere codegen |

## 1. Contexto y problema

- **Problema:** No existe ninguna librería de mocking en el proyecto. Los tests de contrato (P4-1/P4-2) solo verifican asignabilidad de implementaciones reales contra interfaces, instanciando `HTTPDioClient` con Dio mock. No es posible sustituir un repositorio por un mock en un notifier o widget, y el setup de cliente/container/Dio se duplica en ~20 tests (patrón `SharedPreferences.setMockInitialValues` + `HTTPDioClient.initClient` + `InterceptorsWrapper`). Esto bloquea P4-8 (tests de repositorios críticos) y dificulta tests de notifiers.
- **Motivación:** Cumplir P4-6 del plan de acción: "Agregar mocktail y harness de tests — Mocks reutilizables". Desbloquea mocking uniforme sin codegen ni cambios de DI.
- **Alcance (IN):**
  1. Añadir `mocktail: ^1.0.5` a `dev_dependencies`.
  2. Crear `test/helpers/` con mocks de las 10 interfaces de repositorios + helpers de infraestructura + barrel.
  3. Añadir T7 (mockeabilidad) a los tests de contrato existentes.
  4. Añadir un test de humo `test/mocktail_harness_p4_6_test.dart`.
- **Alcance (OUT):** fixtures de modelos de dominio (P4-7), refactor/migración de tests existentes al harness (P4-8), mocking de notifiers/providers, registro centralizado de `registerFallbackValue` (se documenta, se implementa por test cuando se stubbee `any()` con tipos custom).

## 2. Objetivos

- Objetivo 1: `mocktail` disponible y resoluble (`fvm flutter pub get` en verde).
- Objetivo 2: existir un mock por cada interfaz de repositorio (`Mock…Repository extends Mock implements I…Repository`), compilable contra su contrato.
- Objetivo 3: existir helpers de infraestructura reutilizables (`makeHttpClient`, `makeMockDio`, `makeContainer`) que encapsulen el setup existente.
- Objetivo 4: los tests de contrato incluyan verificación de mockeabilidad (T7) para las 10 interfaces.
- Objetivo 5: existir un test de humo que instancie los 10 mocks y ejercite stubbing de mocktail + helpers de infraestructura.
- Objetivo 6: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde (existentes + nuevos).

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Importa `test/helpers/helpers.dart` | Acceso a los 10 mocks + helpers de infraestructura |
| Desarrollador | Declara `class MockPaymentsRepository extends Mock implements IPaymentsRepository` (ya provisto) | Mock listo sin codegen |
| Test | Sustituye `IPaymentsRepository` por `MockPaymentsRepository` en un notifier | Notifier testeable sin red |
| Test | Llama `makeHttpClient()` / `makeContainer()` | Setup consistente y aislado |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| Revisor | Consulta el harness | Mocks reutilizables y punto único de importación |

## 4. Requisitos funcionales

### 4.1 Dependencia

- RF-1: Añadir a `pubspec.yaml` en `dev_dependencies`:
  ```yaml
  mocktail: ^1.0.5
  ```
- RF-2: No añadir `mocktail` a `dependencies` ni nuevos overrides en `pubspec_overrides.yaml`.
- RF-3: `fvm flutter pub get` resuelve sin errores.

### 4.2 Mocks de repositorios

- RF-4: Crear `test/helpers/mocks.dart` con:
  ```dart
  import 'package:mocktail/mocktail.dart';
  import 'package:rent_pro_own/app/data/repositories/repositories.dart';

  class MockPaymentsRepository extends Mock implements IPaymentsRepository {}
  class MockPropertyRepository extends Mock implements IPropertyRepository {}
  class MockMyRentRepository extends Mock implements IMyRentRepository {}
  class MockMaintenanceRepository extends Mock implements IMaintenanceRepository {}
  class MockApplicationRepository extends Mock implements IApplicationRepository {}
  class MockCommonRepository extends Mock implements ICommonRepository {}
  class MockDashboardRepository extends Mock implements IDashboardRepository {}
  class MockWithdrawRepository extends Mock implements IWithdrawRepository {}
  class MockTenantRepository extends Mock implements ITenantRepository {}
  class MockLaborRepository extends Mock implements ILaborRepository {}
  ```
- RF-5: Cada mock es una clase vacía (solo `extends Mock implements I…Repository`); mocktail provee la implementación en runtime.
- RF-6: No se añaden overrides manuales ni métodos stubbeados en los mocks.

### 4.3 Helpers de infraestructura

- RF-7: Crear `test/helpers/test_helpers.dart` con funciones top-level:
  ```dart
  Future<HTTPDioClient> makeHttpClient({Dio? dio}) async { … }
  Dio makeMockDio({ void Function(RequestOptions options, RequestInterceptorHandler handler)? onRequest }) { … }
  ProviderContainer makeContainer({ HTTPDioClient? client, List<Override> overrides = const [] }) { … }
  ```
- RF-8: `makeHttpClient` encapsula:
  1. `TestWidgetsFlutterBinding.ensureInitialized()` **no** se llama dentro (responsabilidad del test); documentado en el helper.
  2. `SharedPreferences.setMockInitialValues({})`.
  3. `SharedPreferences.getInstance()`.
  4. `HTTPDioClient.initClient(prefs: prefs, secureStorage: SecureStorageService.memory())`.
  5. `await client.clearToken()`.
  6. Si se pasa `dio`, asigna `client.restClient = dio`.
  7. Devuelve el cliente.
- RF-9: `makeMockDio`:
  - Si `onRequest == null`, registra un `InterceptorsWrapper` que resuelve con `Response(requestOptions: options, data: {'message': 'ok'}, statusCode: 200)`.
  - Si se provee `onRequest`, lo registra tal cual.
- RF-10: `makeContainer`:
  - Construye la lista de overrides a partir de `client` (override de `httpDioClientProvider`) + `overrides` adicionales.
  - Devuelve `ProviderContainer(overrides: …)` sin disponerlo (el caller hace `addTearDown(container.dispose)`).
- RF-11: Los helpers importan únicamente paquetes ya disponibles (`flutter_test`, `flutter_riverpod`, `shared_preferences`, `dio`, `rent_pro_own/...`).

### 4.4 Barrel

- RF-12: Crear `test/helpers/helpers.dart`:
  ```dart
  export 'mocks.dart';
  export 'test_helpers.dart';
  ```
- RF-13: Los tests importan el harness vía ruta relativa `'helpers/helpers.dart'` (o `'../helpers/helpers.dart'` desde subdirectorios).

### 4.5 T7 en tests de contrato

- RF-14: En `test/repository_contracts_p4_1_test.dart`, añadir un caso por interfaz (T7–T12 o T7 agrupado) que instancie el mock correspondiente y verifique asignabilidad:
  ```dart
  test('T7 MockPaymentsRepository is IPaymentsRepository', () {
    final mock = MockPaymentsRepository();
    final IPaymentsRepository typed = mock;
    expect(typed, isA<IPaymentsRepository>());
  });
  ```
  (y equivalentes para las 6 interfaces críticas).
- RF-15: En `test/repository_contracts_p4_2_test.dart`, añadir equivalentes para las 4 interfaces no críticas.
- RF-16: Importar el harness en ambos archivos: `import 'helpers/helpers.dart';`.
- RF-17: No modificar los casos T1–T6 (asignabilidad de implementaciones reales) ni sus setups.

### 4.6 Test de humo

- RF-18: Crear `test/mocktail_harness_p4_6_test.dart` con:
  - Grupo `P4-6 mocktail harness`.
  - **T1:** instanciar los 10 mocks y asignar cada uno a su interfaz tipada; verificar `isA<I…Repository>()` (compilabilidad del harness).
  - **T2:** stubbing con mocktail: stubbear `MockWithdrawRepository().deleteUserWithdrawMethod(1)` (o equivalente que devuelva `Either<String, String>`) para retornar `Right('ok')` usando `when(() => …).thenAnswer((_) async => const Right('ok'))`, y verificar con `expect(await mock.deleteUserWithdrawMethod(1), const Right('ok'))`. Requiere importar `Either` (exportado por `repositories.dart`).
  - **T3:** helpers de infraestructura: `makeHttpClient()` produce dos instancias distintas (`isNot(same)`), y `makeMockDio()` resuelve con `{'message': 'ok'}`.
  - **T4:** `makeContainer(client: client)` overridea `httpDioClientProvider` con el cliente inyectado (`same`).
- RF-19: El test llama `TestWidgetsFlutterBinding.ensureInitialized()` en `main()` antes de usar SharedPreferences.
- RF-20: El test dispone containers con `addTearDown(container.dispose)`.

### 4.7 Estilo y compatibilidad

- RF-21: Nombres en inglés para mocks/helpers; comentarios en español solo si aportan valor.
- RF-22: Sin comentarios superfluos; código auto-documentado.
- RF-23: No se cambian contratos de repositorios ni firmas públicas.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; no cambia firmas públicas ni comportamiento.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés (`Mock…Repository`, `makeHttpClient`, etc.); comentarios en español solo si aportan valor; sin comentarios superfluos.
- RNF-4 (testabilidad): mocks puros (sin `BuildContext`, sin `Ref`/`HTTPDioClient`); helpers aislados y deterministas.
- RNF-5 (alcance): única dependencia nueva: `mocktail: ^1.0.5` en dev_dependencies.
- RNF-6 (mantenibilidad): un único barrel de importación para el harness; mocks sin cuerpos stubbeados.

## 6. Flujos principales

### Flujo 1: Instalación de mocktail
1. Se añade `mocktail: ^1.0.5` a `dev_dependencies`.
2. `fvm flutter pub get` resuelve dependencias.
3. `fvm flutter analyze` no se ve afectado (dev-only).

### Flujo 2: Creación del harness
1. Se crea `test/helpers/mocks.dart` con los 10 mocks.
2. Se crea `test/helpers/test_helpers.dart` con `makeHttpClient`, `makeMockDio`, `makeContainer`.
3. Se crea el barrel `test/helpers/helpers.dart`.
4. `fvm flutter analyze` verifica compilación de los helpers.

### Flujo 3: T7 en contract tests
1. Se importa el harness en ambos archivos de contrato.
2. Se añaden casos de asignabilidad de mocks.
3. `fvm flutter test test/repository_contracts_p4_1_test.dart test/repository_contracts_p4_2_test.dart` pasa.

### Flujo 4: Test de humo
1. Se crea `test/mocktail_harness_p4_6_test.dart`.
2. Instancia los 10 mocks, stubbea un método y ejercita helpers.
3. `fvm flutter test test/mocktail_harness_p4_6_test.dart` pasa (4/4).

## 7. Flujos alternativos / casos de error

- Si un mock no compila contra su interfaz (método omitido) → `fvm flutter analyze` falla en la clase mock (`missing implementation`). Mitigación: mocktail implementa automáticamente todos los métodos abstractos de la interfaz; verificar que la interfaz esté completa (P4-1/P4-2 ya lo garantizan).
- Si se stubbea `any()` con un tipo custom sin `registerFallbackValue` → mocktail lanza en runtime. Mitigación: documentar en el helper/test que cada test que use `any()` con tipos custom debe llamar `registerFallbackValue(...)` con una instancia válida antes del stubbing.
- Si `makeHttpClient` se llama sin `ensureInitialized` → `SharedPreferences.getInstance()` falla. Mitigación: documentar prerequisito en el helper y en el test de humo.
- Si `makeContainer` se dispone por el caller antes de usarse → `StateError`. Mitigación: documentar que el caller es responsable del ciclo de vida (`addTearDown`).
- Si mocktail 1.0.5 introduce incompatibilidad con Dart 3.9 → usar versión resuelta por `pub get`; documentar en §11. (Verificado: mocktail 1.0.5 soporta Dart SDK >=2.12 <4.0.)

## 8. Modelo de datos / contratos

### Archivos nuevos
- `test/helpers/mocks.dart`
- `test/helpers/test_helpers.dart`
- `test/helpers/helpers.dart`
- `test/mocktail_harness_p4_6_test.dart`

### Archivos modificados
- `pubspec.yaml` — añadir `mocktail: ^1.0.5` a `dev_dependencies`.
- `test/repository_contracts_p4_1_test.dart` — añadir T7–T12 (mockeabilidad) + import del harness.
- `test/repository_contracts_p4_2_test.dart` — añadir T5–T8 (mockeabilidad) + import del harness.

### Clases/funciones
- Mocks: `MockPaymentsRepository`, `MockPropertyRepository`, `MockMyRentRepository`, `MockMaintenanceRepository`, `MockApplicationRepository`, `MockCommonRepository`, `MockDashboardRepository`, `MockWithdrawRepository`, `MockTenantRepository`, `MockLaborRepository`.
- Helpers: `makeHttpClient({Dio? dio})`, `makeMockDio({onRequest})`, `makeContainer({client, overrides})`.

### Contratos preservados
- Interfaces `I*Repository` sin cambios.
- Firmas de repositorios sin cambios.
- No se añaden dependencias en `dependencies` (solo dev).

## 9. Criterios de aceptación

- [x] CA-1: `pubspec.yaml` incluye `mocktail: ^1.0.5` en `dev_dependencies` y `fvm flutter pub get` es exitoso.
- [x] CA-2: Existen `test/helpers/mocks.dart`, `test/helpers/test_helpers.dart`, `test/helpers/helpers.dart`.
- [x] CA-3: Los 10 mocks compilan y extienden `Mock implements I…Repository`.
- [x] CA-4: `makeHttpClient`, `makeMockDio` y `makeContainer` existen con las firmas especificadas.
- [x] CA-5: `test/repository_contracts_p4_1_test.dart` incluye casos de mockeabilidad para las 6 interfaces críticas y pasa.
- [x] CA-6: `test/repository_contracts_p4_2_test.dart` incluye casos de mockeabilidad para las 4 interfaces no críticas y pasa.
- [x] CA-7: Existe `test/mocktail_harness_p4_6_test.dart` con T1–T4 y pasa.
- [x] CA-8: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-9: `fvm flutter test` en verde (existentes + nuevos).
- [x] CA-10: No se modificaron firmas públicas de repositorios ni interfaces.
- [x] CA-11: No se añadieron fixtures de modelos (fuera de alcance, P4-7).
- [x] CA-12: No se refactorizaron tests existentes para consumir el harness (fuera de alcance, P4-8).

## 10. Fuera de alcance

- Fixtures/factories de modelos de dominio → P4-7.
- Tests de comportamiento de repositorios (endpoints/null-safety) → P4-8.
- Migración de tests existentes al harness → P4-8 (incremental).
- Mocking de notifiers/providers y widgets → P4-8/P5.
- Registro centralizado de `registerFallbackValue` → se implementa por test cuando se stubbee `any()` con tipos custom (documentado en §7).
- Reducción de god files → P4-9.
- Cambios de UX o lógica de negocio.

## 11. Riesgos y dependencias

- **Riesgo:** mocktail no requiere codegen, pero stubbing de métodos genéricos (p. ej. `getDashboardData<T>`) puede requerir anotaciones de tipo en `when(() => mock.getDashboardData<DashboardDataModel<…>>(…))`. Mitigación: el test de humo solo instancia mocks; el stubbing genérico se aborda en P4-8 con tipos concretos.
- **Riesgo:** `makeContainer` devuelve un container no dispuesto; si el caller olvida `addTearDown`, hay leak en tests. Mitigación: documentado en RF-10 y usado con `addTearDown` en el humo.
- **Riesgo:** helpers usan SharedPreferences y requieren `TestWidgetsFlutterBinding.ensureInitialized()` previo. Mitigación: documentado en RF-8 y RF-19.
- **Dependencia:** P4-1/P4-2 (interfaces) implementados — los mocks dependen de ellas.
- **Dependencia:** P4-3 (DI unificada) implementado — `makeContainer` usa `httpDioClientProvider`.
- **Dependencia de seguimiento:** P4-8 consumirá este harness para tests de repositorios críticos y notifiers.

## 12. Plan de implementación (alto nivel)

- Fase 1: Añadir `mocktail: ^1.0.5` a `dev_dependencies` y ejecutar `fvm flutter pub get`.
- Fase 2: Crear `test/helpers/mocks.dart` con los 10 mocks.
- Fase 3: Crear `test/helpers/test_helpers.dart` con `makeHttpClient`, `makeMockDio`, `makeContainer`.
- Fase 4: Crear barrel `test/helpers/helpers.dart`.
- Fase 5: Añadir T7–T12 (mockeabilidad) a `test/repository_contracts_p4_1_test.dart` y T5–T8 a `test/repository_contracts_p4_2_test.dart`.
- Fase 6: Crear `test/mocktail_harness_p4_6_test.dart` (T1–T4).
- Fase 7: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en sesión de grill-me: mocktail ^1.0.5 en dev_dependencies; mocks para las 10 interfaces; helpers de infraestructura incluidos; fixtures de modelos fuera de alcance; refactor de tests existentes fuera de alcance; T7 en contract tests incluido; estructura `test/helpers/{mocks,test_helpers,helpers}.dart`; test de humo incluido.)
- (Pendiente de decisión del mantenedor: ¿añadir un helper `registerFallbackValues()` en P4-8 cuando se necesite stubbear `any()` con tipos custom, o dejarlo por test? Recomendación: por test, para mantener el harness mínimo.)