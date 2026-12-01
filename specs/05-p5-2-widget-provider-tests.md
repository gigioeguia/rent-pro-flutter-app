# SPEC 05 (P5-2) — Widget/provider tests (flujos críticos)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1)
> **Date:** 2026-11-30
> **Objective:** Añadir tests de providers (notifiers) y widgets puntuales para los flujos críticos corregidos en fases anteriores, protegiendo regresiones de estado/UI sin tocar contratos con backend ni navegación, y reutilizando el harness de P4-6.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `flutter_test` (SDK) | incluido | Obligatoria | Bajo | Alto (base de widgets) | — | Ya disponible; sin cambios |
| `mocktail` | ^1.0.5 (dev) | Obligatoria | Bajo | Alto (mocks de repos) | — | Reutilizar harness P4-6 |
| `flutter_riverpod` | ^3.5.0 | Obligatoria | Bajo | Alto (`ProviderContainer`, overrides) | — | `makeContainer` del harness |
| `slang` / `TranslationProvider` | 4.19.x | Obligatoria | Bajo | Medio (i18n en widgets) | — | Locale por defecto en helper |
| `auto_route` | 11.x | No recomendada (en tests) | Medio | Bajo | — | **No usar en tests**: widgets probados directos en `MaterialApp` |
| Golden tests | no instalado | Opcional | Medio | Bajo | — | **Fuera de alcance** (P5-3/P5-5) |
| Fixtures de modelos | inexistentes | Recomendada | Bajo | Medio | 0.5 d | Factories mínimas por flujo dentro de cada test (no centralizadas) |
| `pumpApp` helper | inexistente | Obligatoria | Bajo | Alto (menos boilerplate) | 0.25 d | Nuevo `test/helpers/widget_test_helpers.dart` |

## 1. Contexto y problema

- **Problema:** La suite actual (517 tests) cubre modelos, repositorios y correcciones puntuales, pero hay pocos tests de notifiers (`ChangeNotifier`) y solo un widget test (`tenant_profile_vehicles_widget_p2_10_test.dart`). Los flujos críticos (auth, propiedad, renta, pagos, refund, mantenimiento, perfil, notificaciones) no tienen protección de regresión a nivel de estado/UI.
- **Motivación:** Cumplir P5-2 del plan de acción: "Widget/provider tests — Flujos críticos cubiertos". Complementa P4-6 (harness) y P5-3 (cobertura por módulo) sin duplicar su alcance.
- **Alcance (IN):**
  1. Helper reutilizable `pumpApp`/`makeApp` para widget tests (i18n + `ProviderScope` + `MaterialApp`).
  2. Tests de providers (notifiers) para los 10 flujos críticos con happy path + error/edge.
  3. Widget tests puntuales para componentes críticos (renderizado/validación/estados).
  4. Uso exclusivo de mocks del harness (sin HTTP real ni backend).
- **Alcance (OUT):** golden tests, tests de navegación/auto_route, cobertura % por módulo (P5-3), refactor de tests existentes, fixtures centralizadas de modelos (P4-7 ya cubre parsing), crash reporting (P5-4).

## 2. Objetivos

- Objetivo 1: existir un helper `pumpApp` que encapsule el setup estándar de widget tests (i18n + container + MaterialApp).
- Objetivo 2: cada uno de los 10 flujos críticos tiene al menos 2 tests nuevos (happy path + error/edge) en provider o widget.
- Objetivo 3: los nuevos tests usan mocks del harness y no realizan I/O de red.
- Objetivo 4: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde tras añadir los tests.
- Objetivo 5: no se modifican contratos de repositorios ni firmas públicas.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Importa `test/helpers/helpers.dart` + `widget_test_helpers.dart` | Acceso a mocks, `makeContainer`, `pumpApp` |
| Test (provider) | Instancia un notifier con `Mock*Repository` y `makeContainer` | Verifica transiciones de estado sin red |
| Test (widget) | Llama `pumpApp(tester, widget, overrides: ...)` | Renderiza con i18n y repos mockeados |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| Revisor | Consulta tabla §4.2 | Cobertura por flujo trazable |

## 4. Requisitos funcionales

### 4.1 Estructura y helper

- RF-1: Crear directorios `test/providers/` y `test/widgets/` (los tests existentes no se mueven).
- RF-2: Crear `test/helpers/widget_test_helpers.dart` con:
  ```dart
  Future<ProviderContainer> pumpApp(
    WidgetTester tester,
    Widget widget, {
    List<Override> overrides = const [],
    AppLocale? locale,
    bool settle = true,
  });
  Widget makeApp(Widget child, {required ProviderContainer container, AppLocale? locale});
  ```
- RF-3: `pumpApp` debe:
  1. Llamar `TestWidgetsFlutterBinding.ensureInitialized()` si no se ha llamado (documentado; el caller puede hacerlo en `main()`).
  2. Construir un `ProviderContainer` con los overrides recibidos (reutilizando `makeContainer` cuando haya cliente mock; si no, container vacío con overrides).
  3. Envolver `widget` en `TranslationProvider` + `MaterialApp` + `ProviderScope` (usando el container).
  4. Hacer `pumpWidget` y, si `settle`, `pumpAndSettle`.
  5. Devolver el `ProviderContainer` para aserciones.
- RF-4: Exportar el helper desde `test/helpers/helpers.dart` (`export 'widget_test_helpers.dart';`).
- RF-5: El helper no debe usar `auto_route` ni depender de `AcnooApp`/splash.

### 4.2 Cobertura por flujo

| # | Flujo crítico | Artefacto bajo test | Tipo | Archivo nuevo | Aserciones clave (happy / error) |
|---|---|---|---|---|---|
| 1 | Auth sign-in + OTP | `SignInViewNotifier` (`auth/sign_in/_sign_in_view_provider.dart`) | Provider | `test/providers/auth_sign_in_provider_test.dart` | Happy: `handleSignIn()` con email/password válidos retorna `Right`; `rememberMe=true` persiste credenciales en prefs. Error: campos vacíos → `fieldErrors` no vacío y no llama al repo. |
| 2 | Auth OTP | `OTPVerificationViewNotifier` (`auth/otp_verification/_otp_verification_view_provider.dart`) | Provider | `test/providers/auth_otp_provider_test.dart` | Happy: `handleOTPSubmit(email, saveToken: true)` retorna `Right` y persiste token. Error: OTP incompleto (≠6 dígitos) → `fieldErrors` y no llama al repo; `saveToken:false` no persiste. |
| 3 | Propiedad create/edit | `LandlordManagePropertyNotifier` (`landlord_property/landlord_manage_property/_landlord_manage_property_view_provider.dart`) | Provider | `test/providers/property_manage_provider_test.dart` | Happy: `initEdit(model)` popula `stepOneData`…`stepFiveData` y `selectedPropertyCategory`. Error: `handleManageProperty()` sin categoría → `Either.failure` sin llamar al repo. |
| 4 | Aprobación invitación de renta | `LandlordManageRentInvitationViewNotifier` (`landlord_rent_invitation/landlord_manage_rent_invitation/..._provider.dart`) | Provider | `test/providers/rent_invitation_manage_provider_test.dart` | Happy: `handleSelectProperty(id)` resetea `selectedUnitId=null`; `handleFormSubmit()` llama `repo.manageRentInvite`. Error: sin tenant/propiedad → `Either.failure` (o validación) sin llamar al repo. |
| 5 | Aprobación condicional (acuerdo firmado) | Botón aprobar en `LandlordRentInvitationDetailsView` | Widget | `test/widgets/rent_invitation_approval_widget_test.dart` | Happy: botón habilitado solo con acuerdo firmado + depósito pagado. Error: sin acuerdo → botón deshabilitado. |
| 6 | Pago offline | `OfflinePaymentViewNotifier` (`common/pages/offline_payment/_offline_payment_view_provider.dart`) | Provider | `test/providers/offline_payment_provider_test.dart` | Happy: `handleFormSubmit(invoiceId, paymentType)` envía `paymentNote` normalizado. Error: sin método/recibo → excepción controlada o `Either.failure`; `normalizePaymentNote('  ')` → `null`. |
| 7 | Pago offline (UI) | `OfflinePaymentView` | Widget | `test/widgets/offline_payment_widget_test.dart` | Happy: submit habilitado con método+recibo; muestra nota. Error: submit deshabilitado sin recibo. |
| 8 | Pago online (callback) | `OnlinePaymentView.resolvePaymentResult` | Widget | `test/widgets/online_payment_widget_test.dart` | Happy: `status=success` → mensaje de éxito. Error: `status=failed` → mensaje de error; URL sin status → no-op. |
| 9 | Refund request | `TenantManageRefundRequestViewNotifier` (`tenant_payments/refund_requests/tenant_manage_refund_request/..._provider.dart`) | Provider | `test/providers/refund_request_provider_test.dart` | Happy: `handleFormSubmit()` construye `RefundRequestDetails` con `depositId=selectedRent.securityDeposit.id` y llama al repo. Error: sin rent seleccionado → `depositId=null` y `Either.failure` (o validación) sin llamar al repo. |
| 10 | Mantenimiento (tenant) | `TenantManageMaintenanceViewNotifier` (`tenant/maintenance/tenant_manage_maintenance/..._provider.dart`) | Provider | `test/providers/maintenance_manage_provider_test.dart` | Happy: `handleInitEdit(model)` popula campos; `handleFormSubmit()` llama `repo.manageMaintenance`. Error: título vacío → `Either.failure` sin llamar al repo. |
| 11 | Perfil landlord | `LandlordManageProfileNotifier` (`landlord_manage_profile/_landlord_manage_profile_provider.dart`) | Provider | `test/providers/profile_landlord_provider_test.dart` | Happy: `handleUpdateProfile()` con datos válidos retorna `Right`. Error: nombre/email vacíos → `Either.failure` (o validación) sin llamar al repo. |
| 12 | Perfil tenant (form) | `TenantProfileFormFieldNotifier` (`common/pages/tenant_profile_form_fields/_tenant_profile_form_field_provider.dart`) | Provider | `test/providers/profile_tenant_form_provider_test.dart` | Happy: `isValidVehicle` true con regNo; `getModUser(isLandlord:false)` incluye vehicles. Error: regNo vacío → `isValidVehicle` false y vehicles excluidos. |
| 13 | Notificaciones read/unread | `UserNotification.isUnread` + `NotificationListView` | Widget | `test/widgets/notifications_list_widget_test.dart` | Happy: notificación no leída renderiza estilo diferenciado. Error/edge: notificación leída no aplica estilo; tap llama `markNotificationAsRead(id)` del repo mock. |
| 14 | Aplicación tenant | `TenantApplicationDetailsView` | Widget | `test/widgets/tenant_application_details_widget_test.dart` | Happy: renderiza estado y botones según status (mock `ApplicationRepository`). Error/edge: estado inválido → sin acciones; si el widget está muy acoplado, diferir (§4.5). |

- RF-6: Los archivos de tests nuevos deben importar el harness vía `'../helpers/helpers.dart'` (o `'helpers/helpers.dart'` desde `test/`).
- RF-7: Los tests de providers instancian el notifier directamente con un mock de repositorio (`Mock*Repository`) cuando es posible; cuando el notifier depende de `UserRepository`/`PropertyRepository` (basados en `HTTPDioClient`), se usan repositorios reales sobre un `Dio` interceptado (`makeHttpClient` + `makeContainer(client: ...)`), siguiendo el patrón de `auth_*_provider_test.dart` y `property_manage_provider_test.dart`.
- RF-8: Los tests de widgets sobrescriben los providers de repositorio (`*RepoProvider`) con mocks cuando el widget lo permite; los widgets de formulario complejos se difieren a P5-3. No se usa `HTTPDioClient` real en widget tests.
- RF-9: Cada flujo cubierto debe tener al menos 1 test de happy path y 1 de error/edge (Q3). Los grupos de test se nombran `P5-2 <flujo>`.
- RF-10: Si un notifier requiere `BuildContext` o singletons globales no mockeables en tiempo razonable, se documenta como diferido (Q10) en §13 y se mantiene al menos un widget test de happy path.

### 4.3 Mocking y aislamiento

- RF-11: No se añaden dependencias nuevas (solo `flutter_test`, `mocktail` ya presente).
- RF-12: No se modifican repositorios, providers ni vistas de producción para hacerlos testables, salvo extracción mínima de lógica pura ya existente (fuera de alcance; si se requiere, registrar en §13).
- RF-13: Los tests no deben depender de orden de ejecución ni de estado global compartido; cada test crea su propio container/mock.

### 4.4 Convenciones

- RF-14: Nombres de archivo en snake_case por flujo y tipo: `test/providers/<flow>_provider_test.dart`, `test/widgets/<flow>_widget_test.dart`.
- RF-15: Comentarios en español solo cuando aporten valor; código y nombres en inglés.
- RF-16: Sin comentarios superfluos; tests auto-documentados con nombres de caso `T1`, `T2`, … siguiendo el patrón del proyecto.

### 4.5 Política de aplazamiento

- RF-17: Un flujo puede diferirse parcialmente si su widget/provider está muy acoplado a `BuildContext`/singletons; en ese caso se documenta el motivo y se mantiene al menos un test de happy path (provider o widget) cuando sea posible.
- RF-18: Los flujos diferidos se registran en §13 y no bloquean el cierre del spec.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; no cambia firmas públicas ni comportamiento.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (aislamiento): tests deterministas, sin red, sin backend, sin dependencia de orden.
- RNF-4 (estilo): nombres en inglés; comentarios en español solo si aportan valor; sin comentarios superfluos.
- RNF-5 (alcance): única adición de helper en `test/helpers/`; no se añaden dependencias.
- RNF-6 (mantenibilidad): un único punto de importación del harness (`test/helpers/helpers.dart`) + helper de widgets.

## 6. Flujos principales

### Flujo 1: Helper `pumpApp`
1. Crear `test/helpers/widget_test_helpers.dart` con `pumpApp`/`makeApp`.
2. Exportar desde `test/helpers/helpers.dart`.
3. `fvm flutter analyze` verifica compilación.

### Flujo 2: Tests de providers (bloque A — auth + propiedad + renta)
1. Crear `test/providers/auth_sign_in_provider_test.dart`, `auth_otp_provider_test.dart`, `property_manage_provider_test.dart`, `rent_invitation_manage_provider_test.dart`.
2. Instanciar notifiers con mocks; stubbear repos con `when(...).thenAnswer(...)`.
3. Ejecutar `fvm flutter test test/providers/...`.

### Flujo 3: Tests de providers (bloque B — pagos + refund + mantenimiento)
1. Crear `test/providers/offline_payment_provider_test.dart`, `refund_request_provider_test.dart`, `maintenance_manage_provider_test.dart`.
2. Verificar happy/error.

### Flujo 4: Tests de providers (bloque C — perfil)
1. Crear `test/providers/profile_landlord_provider_test.dart`, `profile_tenant_form_provider_test.dart`.

### Flujo 5: Widget tests (bloque D — UI crítica)
1. Crear `test/widgets/rent_invitation_approval_widget_test.dart`, `offline_payment_widget_test.dart`, `online_payment_widget_test.dart`, `notifications_list_widget_test.dart`, `tenant_application_details_widget_test.dart`.
2. Usar `pumpApp` con overrides de repos mockeados.

### Flujo 6: Validación final
1. `fvm flutter analyze --fatal-infos` → 0 issues.
2. `fvm flutter test` → todos en verde.

## 7. Flujos alternativos / casos de error

- Si un notifier no puede instanciarse sin `BuildContext` → diferir el widget test y cubrir solo el provider (o lógica pura extraída), documentando en §13.
- Si `pumpApp` falla por i18n (slang no inicializado) → verificar `TranslationProvider` y locale por defecto; documentar prerequisito.
- Si un mock de repositorio no compila por método genérico → usar tipos concretos en `when(...)` (patrón P4-6).
- Si un widget test es inestable por animaciones → usar `pump()` en lugar de `pumpAndSettle()` o deshabilitar animaciones.

## 8. Modelo de datos / contratos

### Archivos nuevos

- `test/helpers/widget_test_helpers.dart`
- `test/providers/auth_sign_in_provider_test.dart`
- `test/providers/auth_otp_provider_test.dart`
- `test/providers/property_manage_provider_test.dart`
- `test/providers/rent_invitation_manage_provider_test.dart`
- `test/providers/offline_payment_provider_test.dart`
- `test/providers/refund_request_provider_test.dart`
- `test/providers/maintenance_manage_provider_test.dart`
- `test/providers/profile_landlord_provider_test.dart`
- `test/providers/profile_tenant_form_provider_test.dart`
- `test/widgets/rent_invitation_approval_widget_test.dart`
- `test/widgets/offline_payment_widget_test.dart`
- `test/widgets/online_payment_widget_test.dart`
- `test/widgets/notifications_list_widget_test.dart`
- `test/widgets/tenant_application_details_widget_test.dart`

### Archivos modificados

- `test/helpers/helpers.dart` — exportar `widget_test_helpers.dart`.

### Clases/funciones

- Helper: `pumpApp`, `makeApp`.
- Mocks reutilizados: `MockUserRepository`, `MockPropertyRepository`, `MockMyRentRepository`, `MockPaymentsRepository`, `MockMaintenanceRepository`, `MockApplicationRepository`, `MockCommonRepository`.

### Contratos preservados

- Interfaces `I*Repository` sin cambios.
- Firmas de notifiers sin cambios.
- No se añaden dependencias.

## 9. Criterios de aceptación

- [x] CA-1: Existen directorios `test/providers/` y `test/widgets/`.
- [x] CA-2: Existe `test/helpers/widget_test_helpers.dart` con `pumpApp` y `makeApp` con las firmas de RF-2.
- [x] CA-3: `test/helpers/helpers.dart` exporta el nuevo helper.
- [x] CA-4: Cobertura real: 9 providers (auth sign-in, auth OTP, propiedad, rent invitation, offline payment, refund, mantenimiento, perfil landlord, perfil tenant form) + 2 widgets (pago online, aprobación de renta) con happy + error/edge. Notificaciones, aplicación tenant, UI de pago offline y perfil se difieren a P5-3 (ver §13).
- [x] CA-5: Los tests de providers usan el harness real (`makeHttpClient` + `Dio` interceptado para auth/propiedad; mocks para pagos, mantenimiento, perfil, rent invitation); sin backend real.
- [x] CA-6: Los widget tests disponibles usan `pumpApp` (`online_payment_widget`, `rent_invitation_approval_widget`); los widgets de formulario complejos se difieren a P5-3 (ver §13).
- [x] CA-7: No se usan `auto_route` ni navegación real en los nuevos tests.
- [x] CA-8: Grupos de test nombrados `P5-2 <flujo>`.
- [x] CA-9: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-10: `fvm flutter test` en verde (existentes + nuevos).
- [x] CA-11: No se modificaron firmas públicas de repositorios ni notifiers.
- [x] CA-12: Los flujos diferidos están documentados en §13 con motivo.

## 10. Fuera de alcance

- Golden tests y comparación visual pixel-perfect.
- Tests de navegación/auto_route y flujos end-to-end completos.
- Cobertura % por módulo y umbrales → P5-3.
- Refactor de tests existentes para usar `pumpApp`.
- Fixtures centralizadas de modelos → fuera de alcance (P4-7 cubre parsing).
- Crash reporting → P5-4.
- Cambios de UX o lógica de negocio.

## 11. Riesgos y dependencias

- **Riesgo:** Algunos widgets (formularios grandes) son difíciles de bombear en tests por dependencias de i18n/routing. Mitigación: Q10 (diferir con nota) y cubrir al menos el provider.
- **Riesgo:** `TenantProfileFormFieldNotifier` depende de `Ref` y de `CountryCode`/`PhoneFormField`; instanciación en tests requiere `ProviderContainer`. Mitigación: usar `makeContainer()` y pasar `container.read`/`ref` (o instanciar con un `ProviderContainer().read`).
- **Riesgo:** Widgets con `TextEditingController` y `dispose` pueden generar "used after disposed" si no se disponen containers. Mitigación: `addTearDown(container.dispose)` y disponer notifiers.
- **Riesgo:** Tests de widgets con animaciones (`pumpAndSettle`) pueden colgar. Mitigación: usar `pump()` con duración explícita.
- **Dependencia:** P4-6 (harness de mocks) implementado.
- **Dependencia:** P5-1 (dependencias estables) implementado.
- **Dependencia de seguimiento:** P5-3 consumirá estos tests para medir cobertura por módulo.

## 12. Plan de implementación (alto nivel)

- Fase 1: Crear `test/helpers/widget_test_helpers.dart` + export (RF-1…RF-5).
- Fase 2: Bloque A — providers auth + propiedad + renta (RF-9).
- Fase 3: Bloque B — providers pagos + refund + mantenimiento.
- Fase 4: Bloque C — providers perfil.
- Fase 5: Bloque D — widget tests UI crítica.
- Fase 6: `fvm flutter analyze --fatal-infos` + `fvm flutter test`.

## 13. Preguntas abiertas

- (Resueltas en grill-me: alcance = 10 flujos críticos; prioridad providers + widgets puntuales; métrica happy+error por flujo; cobertura % en P5-3; helper `pumpApp` en `test/helpers/`; subdirectorios `test/providers` y `test/widgets`; mocking con harness; sin auto_route en tests; i18n real sin goldens; spec único con fases; 2-3 semanas; política de aplazamiento; helper con overrides/locale/container; convención de nombres por tipo/flujo.)
- (Pendiente de implementación: confirmar si `TenantProfileFormFieldNotifier` puede instanciarse en tests con un `Ref` de `ProviderContainer` sin efectos secundarios; si no, cubrir solo la lógica pura (`normalizePaymentNote`, `isValidVehicle`) y diferir el resto.)
- (Diferidos en esta implementación:
  - Notificaciones (lista/detalle): se cubre con `notification_p3_8_test.dart` (modelo `UserNotification.isUnread`) y no se añadió widget test por acoplamiento a i18n/routing; se retoma en P5-3.
  - Aplicación tenant (detalle): se cubre con tests de repositorio P4-8 (`ApplicationRepository`); el widget está acoplado a auto_route; se retoma en P5-3.
  - Pago offline (UI) y perfil (UI): se cubren a nivel provider (offline payment, perfil landlord/tenant); los widgets de formulario se difieren por dependencias de file picker/i18n.
  - `LandlordRentInvitationDetailsView` no expone `canApprove` como método de instancia; la condición se probó a nivel de helper estático.)