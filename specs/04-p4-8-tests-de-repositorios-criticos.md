# SPEC 04 (P4-8) — Tests de repositorios críticos

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-3, P1-4, P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1, P4-2, P4-3, P4-4a, P4-4b, P4-5, P4-6, P4-7)
> **Date:** 2026-11-29
> **Objective:** Agregar tests de repositorios críticos (`UserRepository`, `PaymentsRepository`, `PropertyRepository` + mixin facilities/amenities) que validen endpoints (verbo, path, query params, body, headers), parsing end-to-end y null-safety, usando repos reales contra un `Dio` mock, sin refactorizar repos ni cambiar contratos.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Tests de repos (endpoints) | inexistentes (solo P1-4 para auth) | Obligatoria | Bajo | Alto (detección de regresiones de endpoint) | 2-3 días | `test/repositories/*_repository_test.dart` |
| Parsing end-to-end | validado a nivel modelo (P4-7) | Recomendada | Bajo | Medio (valida integración repo→modelo) | 1-2 días | Reusar maps de P4-7 |
| Null-safety en repos | inconsistente (`_response.data?['data']` → `fromJson(null)`) | Recomendada | Bajo | Alto (evita crashes con payloads parciales) | 0.5-1 día | Null-guards mínimos documentados |
| Mocking (`mocktail`) | 1.0.5 (dev) | Obligatoria | Bajo | Alto | ya instalado (P4-6) | Reusar harness `test/helpers/` |
| Cobertura | umbral 2% | Opcional | Bajo | Bajo | — | **Sin cambio** (P5-3) |

## 1. Contexto y problema

- **Problema:** No existen tests que validen que los repositorios críticos llaman a los endpoints correctos con los parámetros/cuerpo/headers esperados ni que el mapeo end-to-end (HTTP → modelo) funcione. Varios repos acceden a `_response.data?['data']` y pasan el resultado a `fromJson`, que puede ser `null` y provocar crash. Los tests de contrato (P4-1/P4-2) solo verifican asignabilidad; los de modelos (P4-7) validan parsing aislado.
- **Motivación:** Cumplir P4-8 del plan de acción: "Tests de repositorios críticos — auth, payments, property — Endpoints y null-safety".
- **Alcance (IN):**
  1. Crear `test/repositories/` con un archivo por repo: `user_repository_test.dart`, `payments_repository_test.dart`, `property_repository_test.dart`.
  2. Cubrir todos los métodos públicos de los 3 repos (auth ~11, payments 11, property 16 incl. mixin).
  3. Por método: happy path (verbo + path + query params + body + header + parsing ≥2 campos), caso vacío/parcial (no lanza) para los que parsean modelo, y aserción de `FormData` (tipo) en multipart.
  4. Un caso `DioException` → `Exception`/`Either.failure` por repo y un caso de status no-200 por repo (método representativo).
  5. Null-guards mínimos en repos/modelos cuando un test lo exija.
- **Alcance (OUT):** fixtures JSON en archivos; helpers nuevos en `test/helpers/`; tests de notifiers/widgets; migración de tests existentes al harness; subida de umbral de cobertura (P5-3); reducción de god files (P4-9); tests de `getCountries` (asset bundle); aserción de side effects (event bus, `CurrencyService`); aserción campo-a-campo de `FormData`.

## 2. Objetivos

- Objetivo 1: existir un test de endpoint para cada método público de los 3 repos.
- Objetivo 2: cada happy path valida verbo + path + query params + body + header (cuando aplica) + parsing de ≥2 campos.
- Objetivo 3: cada método que parsea modelo tiene caso vacío/parcial sin crash (o null-guard mínimo aplicado).
- Objetivo 4: repos críticos no lanzan con payloads parciales/null en los paths ejercitados.
- Objetivo 5: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Añade/cambia un endpoint en un repo | El test detecta verbo/path/params/body/header rotos |
| Desarrollador | Recibe payload parcial del backend | El repo no lanza (null-guard) |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| Revisor | Consulta `test/repositories/` | Cobertura de endpoints documentada por repo |

## 4. Requisitos funcionales

### 4.1 Estructura de archivos

- RF-1: Crear directorio `test/repositories/`.
- RF-2: Crear 3 archivos: `user_repository_test.dart`, `payments_repository_test.dart`, `property_repository_test.dart`.
- RF-3: Cada archivo usa `group('<Repo> repository (P4-8)', () { ... })` con sub-grupos por método (`group('<methodName>', () { ... })`) y tests `T1 happy path`, `T2 empty/partial payload`, etc.
- RF-4: Imports: `package:flutter_test`, `package:flutter_riverpod`, `package:shared_preferences`, `package:dio/dio`, `package:rent_pro_own/...`, y `'../helpers/helpers.dart'`.

### 4.2 Setup común (real repo + mock Dio)

- RF-5: `TestWidgetsFlutterBinding.ensureInitialized()` en `main()` antes de usar SharedPreferences.
- RF-6: `makeHttpClient()` / `makeMockDio(onRequest: ...)` del harness para construir cliente y Dio.
- RF-7: Para `PaymentsRepository` y `PropertyRepository`: instanciar directamente `Repo(client)` con `client.restClient = mockDio`. Para `PropertyRepository`, construir **después** de fijar el token en el cliente (por `putAuthHeader: true`).
- RF-8: Para `UserRepository` (AsyncNotifier): usar `makeContainer(client: client)` y `container.read(userRepositoryProvider)` para disparar `build()` (que llama `getUser()`). El mock Dio debe ramificar por `options.path` devolviendo un payload de usuario para `/user` y respuestas canned por método. Invocar métodos vía `container.read(userRepositoryProvider.notifier).<method>()`.
- RF-9: Token por defecto `'test-token'` para repos autenticados (setear con `client.setToken('test-token', false)` antes de construir el repo); clientes sin token para endpoints públicos de auth (sign-in, sign-up, OTP, reset code) y aserción de ausencia de `Authorization`.

### 4.3 Happy path por método

- RF-10: Para cada método, un test que:
  1. Captura `RequestOptions` en el `onRequest` del mock Dio.
  2. Resuelve con un `Response` cuyo `data` es un JSON representativo mínimo (reusar patrones de P4-7: paginado con 1 item, modelo con ≥2 campos).
  3. Aserca verbo (`options.method`), path (`options.path`), `queryParameters` (exacto, incluyendo nulls o el filtrado del código), body (`options.data`) cuando aplica, y presencia/ausencia de `Authorization` en `options.headers`.
  4. Aserca que el resultado no es error y que ≥2 campos clave del modelo/retorno tienen el valor esperado.
- RF-11: Los maps se definen inline (sin archivos JSON).
- RF-12: Multipart: aserción de que `options.data` es `FormData` (type check) + path/verbo/header/respuesta; sin aserción campo-a-campo (Q9).

### 4.4 Null-safety

- RF-13: Para cada método que parsea un modelo desde la respuesta, un test con payload vacío/parcial (`{}` o `{'data': null}`) que verifique que no lanza (`returnsNormally`) o, si lanza, aplicar null-guard mínimo en el repo/modelo y documentar.
- RF-14: Métodos que devuelven `String`/`Either` sin parseo de modelo (delete/create favorite, delete property, etc.) no requieren caso vacío; solo caso de error.

### 4.5 Errores

- RF-15: Un caso por repo donde el mock Dio rechaza con `DioException` y se aserca que el método lanza `Exception` o retorna `Either.failure` con el mensaje mapeado (`httpErrorMessage`), usando un método representativo documentado en la tabla (§8).
- RF-16: Un caso por repo de status no-200 (p. ej. 404/500) con el mismo método representativo, asercando `Exception`/`Either.failure`.

### 4.6 Multipart / archivos temporales

- RF-17: Los tests que requieren `File` (manageOfflinePayment, manageProperty, updateProfile, manageRefundRequest, makeRefundPayment, manageReview, manageFacility, manageAmenity) crean un archivo temporal bajo `Directory.systemTemp` (`File('${Directory.systemTemp.path}/…')..writeAsBytesSync([1, 2, 3])`) y lo eliminan con `addTearDown(() => file.deleteSync())` (o `if exists`).
- RF-18: No se añaden archivos binarios al repositorio.

### 4.7 Null-guards mínimos (hardening)

- RF-19: Si un test de caso vacío falla por acceso a `null` (p. ej. `PropertyModel.fromJson(_response.data?['data'])` con `_data == null`), corregir el repo añadiendo guard mínimo (`final _data = _response.data?['data']; if (_data is! Map<String, dynamic>) throw/return …` o `fromJson(_data ?? {})`) y documentar en §11. No se refactorizan firmas ni se cambian contratos.

### 4.8 Estilo

- RF-20: Nombres en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.
- RF-21: Sin `mocktail` stubbing con `any()` de tipos custom (no se stubbean métodos de repo); no se requiere `registerFallbackValue`.
- RF-22: No se importan fixtures ni helpers nuevos.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; no cambia firmas públicas ni comportamiento observable (salvo null-guards mínimos documentados).
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): tests sin red ni I/O real (salvo archivos temporales en system temp).
- RNF-5 (alcance): no se añaden dependencias; no se sube el umbral de cobertura; no se refactorizan god files.
- RNF-6 (mantenibilidad): un archivo por repo; sub-grupos por método; inventario en §8.

## 6. Flujos principales

### Flujo 1: PaymentsRepository (repo directo + mock Dio)

```dart
test('T1 getSecurityDepositList happy path', () async {
  RequestOptions? captured;
  final dio = makeMockDio(onRequest: (options, handler) {
    captured = options;
    handler.resolve(Response(
      requestOptions: options,
      data: <String, dynamic>{
        'message': 'ok',
        'data': <String, dynamic>{
          'current_page': 1, 'last_page': 1, 'per_page': 10, 'total': 1,
          'data': <Map<String, dynamic>>[
            <String, dynamic>{'id': 2, 'invoice_no': 'INV', 'total_amount': 20},
          ],
        },
      },
      statusCode: 200,
    ));
  });
  final client = await makeHttpClient(dio: dio);
  await client.setToken('test-token', false);
  final repo = PaymentsRepository(client);

  final result = await repo.getSecurityDepositList(page: 2, search: 'q');

  expect(captured!.method, 'GET');
  expect(captured!.path, DAPIEndpoints.securityDeposits);
  expect(captured!.queryParameters, containsPair('page', 2));
  expect(captured!.queryParameters, containsPair('search', 'q'));
  expect(captured!.headers['Authorization'], 'Bearer test-token');
  expect(result.data!.data, hasLength(1));
  expect(result.data!.data!.first.id, 2);
});
```

### Flujo 2: PropertyRepository (auth global)

```dart
final client = await makeHttpClient(dio: dio);
await client.setToken('test-token', false);
final repo = PropertyRepository(client); // putAuthHeader: true → header global
```

Las aserciones de header usan `captured!.headers['Authorization']` (o `options.headers` según cómo Dio fusione; verificar en implementación y documentar).

### Flujo 3: UserRepository (AsyncNotifier)

```dart
final client = await makeHttpClient(dio: dio); // dio ramifica por path
await client.setToken('test-token', false);
final container = makeContainer(client: client);
addTearDown(container.dispose);
// build() dispara getUser() → /user
final repo = container.read(userRepositoryProvider.notifier);
final result = await repo.signIn(email: 'a@b.com', password: 'secret');
// aserciones sobre captured (path /sign-in, method POST, body, ausencia de auth)
```

El mock Dio debe devolver un payload de usuario para `/user` (build) y respuestas canned para el método bajo test, ramificando por `options.path`.

### Flujo 4: Null-safety

```dart
test('T2 getSecurityDepositDetails empty payload does not throw', () async {
  final dio = makeMockDio(onRequest: (options, handler) {
    handler.resolve(Response(requestOptions: options, data: <String, dynamic>{}, statusCode: 200));
  });
  ...
  expect(() => repo.getSecurityDepositDetails(1), returnsNormally);
});
```

### Flujo 5: Error mapping (representativo por repo)

```dart
test('T... DioException maps to Exception', () async {
  final dio = makeMockDio(onRequest: (options, handler) {
    handler.reject(DioException(requestOptions: options, type: DioExceptionType.badResponse, response: Response(requestOptions: options, statusCode: 400, data: <String, dynamic>{'message': 'boom'})));
  });
  ...
  expect(() => repo.<representativeMethod>(...), throwsA(isA<Exception>()));
});
```

Para métodos `Either`, asercar `result.isFailure` y mensaje.

### Flujo 6: Validación final

1. `fvm flutter analyze --fatal-infos` 0 issues.
2. `fvm flutter test test/repositories/` en verde.

## 7. Flujos alternativos / casos de error

- Si un modelo requiere una clave no-null para no lanzar → usar el mapa mínimo que la incluya (con `[]` o `{}`) y documentar en comentario de una línea (consistente con P4-7 RF-8).
- Si `fromJson` usa `DateTime.parse` sin guard → null-guard mínimo en el modelo (P4-7 RF-10) y documentar.
- Si un método accede a `_response.data?['data']` y es `null` → aplicar guard en el repo (RF-19) y documentar.
- Si `rootBundle` es necesario (`getCountries`) → excluir y documentar como validación manual (asset bundle no disponible en unit tests puros).
- Si un método multipart requiere `File` → crear archivo temporal en system temp y limpiar (RF-17).
- Si Dio fusiona headers de forma que el global de `PropertyRepository` no aparezca en `options.headers` → documentar el mecanismo real observado y ajustar la aserción (sin cambiar código).
- Si un test de happy path falla por tipo incorrecto en el map inline → corregir el map, no el repo, salvo bug real (entonces corregir y documentar).

## 8. Modelo de datos / contratos

### 8.1 Archivos nuevos

- `test/repositories/user_repository_test.dart`
- `test/repositories/payments_repository_test.dart`
- `test/repositories/property_repository_test.dart`

### 8.2 Archivos modificados (solo si se requiere hardening)

- `lib/app/data/repositories/...` y/o `lib/app/data/models/...` — null-guards mínimos documentados.

### 8.3 Inventario de métodos

#### UserRepository (auth) — base URL `/api/v1`

| # | Método | Verbo | Endpoint | Auth | Parsea modelo | Notas (representativo) |
|---|---|---|---|---|---|---|
| 1 | `getUser` | GET | `/user` | sí | `UserModel` | setea `CurrencyService` y `state` |
| 2 | `signIn` | POST | `/sign-in` | no | `SignInModel` | setea token; `update()` → getUser |
| 3 | `signOut` | GET | `/sign-out` | sí | — | limpia token/storage/state |
| 4 | `signUp` | POST | `/sign-up` | no | — | body email/password/name/role |
| 5 | `submitOtp` | POST | `/submit-otp` | no | `OtpSubmitModel` | lógica saveToken |
| 6 | `resubmitOtp` | POST | `/resend-otp` | no | — | |
| 7 | `getResetPasswordOtp` | POST | `/send-reset-code` | no | — | contentType json |
| 8 | `changePassword` | POST | `/user-password-reset` | sí | — | body password/password_confirmation/email |
| 9 | `updateProfile` | POST | `/profile-setup` | sí | `UserModel` | multipart; setea state |
| 10 | `getCountries` | — | asset bundle | — | — | **Excluido** (validación manual) |
| 11 | `getSubscriptionPlans` | GET | `/plans` | sí | `SubscriptionPlanModel` | |
| — | `clearUser` | — | — | — | — | helper de estado; sin HTTP (excluido) |

**Representativo para error mapping:** `getUser` (GET, lanza? devuelve Either.failure) — usar `signIn` o `getSubscriptionPlans` para caso que lanza `Exception`. Documentar en el test.

#### PaymentsRepository (payments)

| # | Método | Verbo | Endpoint | Auth | Parsea modelo | Query/Body |
|---|---|---|---|---|---|---|
| 1 | `getSecurityDepositList` | GET | `/tenant/security-deposits` | sí | paginado `SecurityDepositDetails` | page, search, status, from_date, to_date, no_paginate |
| 2 | `getSecurityDepositDetails` | GET | `/tenant/security-deposits/{id}` | sí | `SecurityDepositDetailsModel` | |
| 3 | `getRentPaymentList` | GET | `/tenant/rent-payments` | sí | paginado `RentPaymentDetails` | page, search, payment_status, from_date, to_date, no_paginate |
| 4 | `getOfflinePaymentMethodList` | GET | `/offline-gateway` | sí | `OfflinePaymentMethodModel` | |
| 5 | `manageOfflinePayment` | POST | `/tenant/offline-payment/{gatewayId}/{invoiceId}` | sí | — (Either<String,String>) | multipart: payment_note, payment_receipt, payment_type |
| 6 | `getRefundRequestList` | GET | `/tenant/refund-request` | sí | paginado `RefundRequestDetails` | page, status, from_date, to_date |
| 7 | `getRefundReasonList` | GET | `/tenant/refund-reason` | sí | `RefundReasonModel` | |
| 8 | `manageRefundRequest` | POST | `/tenant/refund-request` | sí | `RefundRequestDetails` | multipart (toRequest) |
| 9 | `makeRefundPayment` | POST | `/tenant/refund-request/upload-receipt/{id}` | sí | `RefundRequestDetailsModel` | multipart: attachment |
| 10 | `approveRefundPayment` | POST | `/tenant/refund-request/approved/{id}` | sí | `RefundRequestDetailsModel` | |
| 11 | `getInvoiceDetails` | GET | `{invoicePath}` (dinámico) | sí | `InvoiceDetailsModel` | path pasado por caller |

**Representativo para error mapping:** `getSecurityDepositList` (devuelve `Exception`) y `manageOfflinePayment` (devuelve `Either.failure`); documentar ambos.

#### PropertyRepository (property + mixins)

| # | Método | Verbo | Endpoint | Auth (global) | Parsea modelo | Query/Body |
|---|---|---|---|---|---|---|
| 1 | `getProperties` | GET | `/landlord/properties` | sí | paginado `PropertyModel` | page, status, search, sorting, category_id, country, per_page, show_recommendate, no_paginate, available_rent, type (nulls removidos) |
| 2 | `getProperty` | GET | `/landlord/properties/{id}` | sí | `PropertyResponseModel` | |
| 3 | `manageProperty` | POST | `/landlord/properties` o `/landlord/properties/{id}` (+`_method=put`) | sí | `PropertyModel` (de `data`) | multipart |
| 4 | `deleteProperty` | DELETE | `/landlord/properties/{id}` | sí | — (String) | |
| 5 | `changePropertyVisibility` | POST | `/landlord/properties/status` | sí | — (String) | body property_id, is_published |
| 6 | `getHouseType` | GET | `/house-types` | sí | `HouseTypeListModel` | |
| 7 | `manageReview` | POST | `/tenant/review` o `/tenant/review/{id}` (+`_method=put`) | sí (sin options, global) | `PropertyReview` (de `data`) | multipart FormData |
| 8 | `getFavorites` | GET | `/tenant/favorite` | sí | paginado `FavoriteProperty` | page |
| 9 | `createFavorite` | POST | `/tenant/favorite` | sí | — (String) | body property_id |
| 10 | `deleteFavorite` | DELETE | `/tenant/favorite/{id}` | sí | — (String) | |
| 11 | `getFacilities` | GET | `/landlord/facilities` | sí | `FacilityAmenityListModel` | page, no_paginate (0/1), search |
| 12 | `manageFacility` | POST | `/landlord/facilities` o `/landlord/facilities/{id}` (+`_method=put`) | sí | `FacilityAmenity` (de `data`) | multipart |
| 13 | `deleteFacility` | DELETE | `/landlord/facilities/{id}` | sí | — (String) | |
| 14 | `getAmenities` | GET | `/landlord/amenities` | sí | `FacilityAmenityListModel` | page, no_paginate (0/1), search |
| 15 | `manageAmenity` | POST | `/landlord/amenities` o `/landlord/amenities/{id}` (+`_method=put`) | sí | `FacilityAmenity` (de `data`) | multipart |
| 16 | `deleteAmenity` | DELETE | `/landlord/amenities/{id}` | sí | — (String) | |

**Representativo para error mapping:** `getProperties` (devuelve `Exception`) y `manageReview` (devuelve `Either.failure`); documentar ambos.

### 8.4 Clases/funciones

- Tests: `group` por repo y por método; helpers del harness (`makeHttpClient`, `makeMockDio`, `makeContainer`) sin cambios.
- Null-guards mínimos en repos/modelos cuando un test lo exija.

### 8.5 Contratos preservados

- Interfaces `I*Repository` sin cambios.
- Firmas de repositorios sin cambios (salvo null-guards documentados).
- No se añaden dependencias.

## 9. Criterios de aceptación

- [x] CA-1: Existe `test/repositories/` con los 3 archivos de test.
- [x] CA-2: Cada método público de los 3 repos tiene al menos un happy-path test de endpoint (verbo + path + params/body/header + parsing).
- [x] CA-3: Cada método que parsea modelo tiene caso vacío/parcial sin crash (o null-guard aplicado y documentado).
- [x] CA-4: Métodos multipart verifican tipo `FormData` y usan archivo temporal limpiado.
- [x] CA-5: Cada repo tiene un caso `DioException` y un caso de status no-200 documentados.
- [x] CA-6: `getCountries` documentado como excluido (validación manual).
- [x] CA-7: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-8: `fvm flutter test test/repositories/` en verde.
- [x] CA-9: `fvm flutter test` completo en verde (existentes + nuevos).
- [x] CA-10: No se añadieron fixtures JSON ni helpers nuevos en `test/helpers/`.
- [x] CA-11: No se subió el umbral de cobertura ni se refactorizaron god files.
- [x] CA-12: Los null-guards aplicados están documentados en §11 (lista de archivos/métodos).

## 10. Fuera de alcance

- Fixtures JSON en archivos → no (maps inline).
- Helpers nuevos en `test/helpers/` → no (reusar harness).
- Tests de notifiers/providers/widgets → fuera (P4-8 solo repos).
- Migración de tests existentes al harness → incremental, fuera de este spec.
- `getCountries` (asset bundle) → validación manual.
- Side effects (event bus, `CurrencyService`, token) → no se asercionan (salvo token en header).
- `clearUser` / helpers de estado sin HTTP → fuera.
- Reducción de god files → P4-9.
- Subida de umbral de cobertura → P5-3.
- Cambios de UX o lógica de negocio.

## 11. Riesgos y dependencias

- **Riesgo:** `UserRepository` es `AsyncNotifier`; `build()` ejecuta `getUser()` y requiere un payload de usuario en el mock Dio ramificado por path. Mitigación: documentar el patrón (Flujo 3) y ramificar por `options.path`.
- **Riesgo:** Varios repos acceden a `_response.data?['data']` y llaman `fromJson(null)`; el caso vacío fallará y requerirá null-guard (RF-19). Mitigación: guard mínimo documentado.
- **Riesgo:** `PropertyRepository` fija el header de auth en el constructor (`putAuthHeader: true`); si el token se setea después de construir, el header no aparecerá. Mitigación: setear token antes de construir (RF-9).
- **Riesgo:** Dio puede fusionar headers globales de forma que `options.headers` no refleje el global; la aserción debe ajustarse al comportamiento real observado (Flujo 2).
- **Riesgo:** Métodos multipart usan `getTypedData` (fdevs_fitkit) sobre `File`; requieren archivo real. Mitigación: archivo temporal en system temp + limpieza (RF-17).
- **Riesgo:** `getInvoiceDetails` recibe un path dinámico; el test debe pasar un path de prueba y asercar igualdad exacta.
- **Riesgo:** `getProperties` filtra nulls con `removeWhere`; `getRentPaymentList`/`getSecurityDepositList` pasan nulls. Las aserciones deben reflejar el código (RF-10, Q19).
- **Null-guards aplicados (CA-12):** `PropertyRepository.manageProperty` (`_response.data?['data']`), `PropertyRepository.manageReview` (`_response.data?['data']`), `FacilityRepoMixin.manageFacility` y `AmenityRepoMixin.manageAmenity` (`_response.data['data']`) — cada uno normaliza a `Map<String, dynamic>` vacío cuando no es mapa. Sin cambios de firma ni contratos.
- **Dependencia:** P4-6 (harness) y P4-7 (modelos validados) implementados.
- **Dependencia de seguimiento:** P4-9 (god files) y P5-3 (cobertura) consumirán estos tests.

## 12. Plan de implementación (alto nivel)

- Fase 1: Crear `test/repositories/` y los 3 archivos con imports + grupos vacíos; `fvm flutter analyze` en verde.
- Fase 2: Implementar happy path por método (verbo + path + params/body/header + parsing) para payments y property (repos directos).
- Fase 3: Implementar happy path para auth (AsyncNotifier, ramificación por path).
- Fase 4: Añadir casos vacío/parcial por método que parsea modelo; aplicar null-guards mínimos donde fallen.
- Fase 5: Añadir casos multipart (FormData type + archivo temporal) para los métodos correspondientes.
- Fase 6: Añadir caso `DioException` y status no-200 por repo (método representativo).
- Fase 7: `fvm flutter analyze --fatal-infos` + `fvm flutter test test/repositories/` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en sesión de grill-me: alcance = todos los métodos públicos de los 3 repos; archivos = uno por repo bajo `test/repositories/`; estrategia = repo real + mock Dio; auth = AsyncNotifier con ramificación por path; header = token por defecto para autenticados, ausencia para públicos; null-safety = caso vacío por método que parsea + null-guards mínimos; errores = un DioException + un status no-200 por repo; multipart = tipo FormData + archivo temporal; query params = exactos según código; parsing = ≥2 campos; getCountries excluido; skeletons incluidos; cobertura sin cambio.)
- (Pendiente de implementación: confirmar cómo Dio fusiona el header global de `PropertyRepository` en `options.headers` para fijar la aserción exacta.)

se verifica el spec