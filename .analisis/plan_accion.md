# Plan de acción – Remediación de Rent Pro

Consolida los hallazgos de:
- `.analisis/revision_funcional.md`
- `.analisis/deuda_tecnologica.md`
- `.analisis/seguridad_vulnerabilidades.md`

## Objetivo

Reducir riesgo de seguridad, estabilizar flujos críticos y mejorar mantenibilidad sin romper funcionalidad existente.

## Principios

- No romper contratos con backend.
- Cambios incrementales por PRs pequeños.
- Cada corrección debe incluir tests o evidencia manual.
- Priorizar CI/seguridad y autenticación antes que refactor.

## Fases

### Fase 0 – CI/CD, excepciones documentadas y tests base (P0, 1-2 semanas) ✅ CERRADA

**Estado:** Completada el 2026-11-26. Baseline verificado: `flutter analyze` 0 issues, `flutter test` 26/26 verde, cobertura 2.4% (umbral 2%).

Objetivo: establecer pipeline reproducible, documentar excepciones y tener una base de tests estable antes de tocar código de producción.

#### Puntos a cubrir

- Pipeline CI con FVM (Flutter 3.35.0 / Dart 3.9.0).
- Ejecución de `flutter analyze` (0 errores; warnings justificados).
- Ejecución de `flutter test` (baseline en verde).
- Cobertura inicial y reporte (lcov).
- Quality gates (fallar si analyze/test fallan).
- Documentación de excepciones (lints ignorados, overrides, deprecations).
- Tests base de lógica pura (mortgage calculator determinista).
- Smoke tests de arranque (app inicia sin crash).
- Documentación de comandos locales (README/CONTRIBUTING).

| ID | Tarea | Archivos clave | Criterio de aceptación |
|----|-------|----------------|------------------------|
| P0-1 | Configurar pipeline CI (GitHub Actions) | `.github/workflows/ci.yml` | Pipeline ejecuta analyze + test + coverage; matriz de runners (ubuntu-latest para Android/tests, macos-latest para iOS) |
| P0-2 | Fijar versión de Flutter/Dart (FVM) en CI | `.fvmrc`, workflow | CI usa Flutter 3.35.0 |
| P0-3 | Consolidar excepciones de análisis (lints) | `analysis_options.yaml` | Excepciones documentadas y justificadas |
| P0-4 | Documentar overrides de dependencias | `pubspec.yaml`, docs | Overrides listados con razón y plan de salida |
| P0-5 | Estabilizar tests del calculador | `_mortgage_calculator.dart`, test file | `fvm flutter test` en verde |
| P0-6 | Agregar smoke test de arranque | `test/` | App inicia sin crash en test |
| P0-7 | Configurar reporte de cobertura | workflow, `coverage/` | Reporte lcov generado y archivado; umbral inicial bajo, incrementar gradualmente (10% → 30% → 60%) |
| P0-8 | Quality gates (fail on error) | workflow | PR bloqueado si analyze/test fallan |
| P0-9 | Documentar comandos locales | `README.md` / `CONTRIBUTING.md` | Comandos reproducibles |
| P0-10 | Limpiar issues de `flutter analyze` (32 infos) y CI estricto | `lib/...` (imports, prints, deprecations), `.github/workflows/ci.yml` | `flutter analyze` sin issues; CI con `flutter analyze` (fatal infos) |
| P0-11 | Documentar riesgo de reproducibilidad de dependencias git/overrides (no bloqueante para P0-2) | `pubspec.yaml`, `pubspec_overrides.yaml`, `specs/00-p0-2-fvm-version.md` | Riesgo documentado en spec P0-2 (sección 10/11); sin corrección en esta fase |

### Fase 1 – Seguridad crítica (P1, 1-2 semanas) ✅ CERRADA (2026-11-27)

**Estado:** Cerrada el 2026-11-27. Los 7 specs (P1-1…P1-7) implementados; `fvm flutter analyze` 0 issues; `fvm flutter test` 44/44 verde; build release exitoso (109.8 MB con minify+shrink+obfuscación). Quedan **4 criterios de validación manual en dispositivo** pendientes (P1-5 CA-6/CA-7, P1-6 CA-3/CA-8), asignados a QA/mantenedor antes de publicar en Play Store. No bloquean el cierre de la fase.

| ID | Tarea | Archivos clave | Criterio |
|----|-------|----------------|----------|
| P1-1 | Eliminar token Envato hardcoded y purchase code del cliente | `splash_view.dart`, `_app_config.dart` | Validación movida a backend o eliminada |
| P1-2 | Rotar credenciales y remover keystore del repo | `build.gradle`, `rentpro.jks` | Keystore fuera de VCS |
| P1-3 | Migrar token/credenciales a secure storage | `_api_http_client.dart`, `_sign_in_view_provider.dart` | No secretos en SharedPreferences |
| P1-4 | Corregir `getAuthHeader`, signOut y onRevoke | `_api_http_client.dart`, `user_repository.dart`, `_global_overlay.dart` | Logout completo; no `Bearer null` |
| P1-5 | Activar minify/shrink en release | `build.gradle` | Release ofuscado |
| P1-6 | Revisar permisos Android legacy | `AndroidManifest.xml` | Solo permisos necesarios |
| P1-7 | Normalizar error parsing null-safe | Repositorios (60+ call sites) | No crash por body null/non-Map |

### Fase 2 – Flujos funcionales críticos (P2, 2-4 semanas) ✅ CERRADA (2026-11-27)

**Estado:** Cerrada el 2026-11-27. Los 10 specs (P2-1…P2-10) implementados; `fvm flutter analyze` 0 issues; `fvm flutter test` 81/81 verde. Quedan **4 criterios de validación manual en dispositivo/emulador** pendientes (P2-5 CA-6, P2-6 CA-5, P2-7 CA-5, P2-8 CA-8), asignados a QA/mantenedor antes de publicar. No bloquean el cierre de la fase.

| ID | Tarea | Archivos clave | Criterio |
|----|-------|----------------|----------|
| P2-1 | Corregir endpoints withdraw (user vs admin) | `_withdraw_repository.dart` | CRUD contra `userMethods` |
| P2-2 | Enviar `deposit_id` en refund requests | `_tenant_manage_refund_request_view_provider.dart`, `_refund_request_details_model.dart` | Refund asociado al depósito |
| P2-3 | Corregir mapeo de categoría en edición | `_property_model.dart` | Paso 3 inicializa |
| P2-4 | Resetear `selectedUnitId` al cambiar propiedad | `_landlord_manage_rent_invitation_view_provider.dart` | No unit stale |
| P2-5 | Contactar landlord en My Rent details | `tenant_my_rent_details_view.dart` | WhatsApp/email al landlord |
| P2-6 | Corregir total amount en pagos tenant | `tenant_rent_payment_list_view.dart` | Muestra `totalAmount` |
| P2-7 | Validar formularios de perfil | `landlord_setup_profile_view.dart`, manage tenant | Submit bloqueado si inválido |
| P2-8 | Corregir condición de aprobación de renta | `landlord_rent_invitation_details_view.dart` | Requiere acuerdo firmado |
| P2-9 | Corregir ApplicationStatus null handling | `_status_enum_types.dart` | null no es `all` |
| P2-10 | Corregir condición de vehículos | `_tenant_profile_details.dart` | Render correcto |

### Fase 3 – Estado y UX (P3, 2-3 semanas) ✅ CERRADA (2026-11-28)

**Estado:** Cerrada el 2026-11-28. Los 9 specs (P3-1…P3-9) implementados; `fvm flutter analyze` 0 issues; `fvm flutter test` 125+ verde. Quedan **criterios de validación manual en dispositivo/emulador** pendientes (P3-1 CA-8, P3-6 CA-6/CA-7, P3-7 CA-5, P3-9 CA-10/CA-11 y verificación opcional de P3-2/P3-3/P3-4/P3-5), asignados a QA/mantenedor antes de publicar. No bloquean el cierre de la fase. Backend: endpoint `GET /read-notification/{id}` expuesto (P3-8) y typo `read-nitifications` corregido.

| ID | Tarea | Archivos clave | Criterio |
|----|-------|----------------|----------|
| P3-1 | Cancelar suscripciones/listeners | maintenance providers/views, property list | Sin leaks |
| P3-2 | Corregir online payment callback | `_online_payment_view.dart`, `_shared_widgets.dart` | Callback solo final |
| P3-3 | Notificaciones navegables | `notification_list_view.dart`, details view | Detalle real |
| P3-4 | Offline payment note bound | `_offline_payment_view.dart` + provider | Nota enviada |
| P3-5 | Corregir contacto previo en Contact Us | `contact_us_view.dart` | Sender anterior correcto |
| P3-6 | Corregir initEdit ordering | `tenant_manage_maintenance_view.dart`, `manage_tenant_view.dart` | Inicialización segura |
| P3-7 | Ajustar OTP validator a 6 dígitos | `otp_verification_view.dart` | No acepta incompletos |
| P3-8 | Estado leído/no leído en notificaciones | `notification_list_view.dart`, `notification_details_view.dart`, `_notification_model.dart` | Distinción visual de leídas/no leídas y marcado como leída al abrir detalle (depende de endpoint por item o reutilización de `markAllNotificationsAsRead`) |
| P3-9 | Normalizar initEdit ordering en views restantes | property step pages (`step_two_fields`…`step_five_fields`), `landlord_manage_property_view.dart`, `landlord_manage_amenities_view.dart`, `landlord_manage_labor`, `landlord_manage_facilities` | Reordenar `super.initState()` antes de `_initEdit`/`initEdit` en todos los views con el mismo anti-patrón (seguimiento de P3-6, fuera de su alcance) |

### Fase 4 – Arquitectura y testabilidad (P4, 4-6 semanas) ✅ CERRADA (2026-11-29)

**Estado:** Cerrada el 2026-11-29. Los 9 specs (P4-1…P4-9) implementados; `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 454 verde. Quedan **criterios de validación manual en dispositivo/emulador** pendientes (P4-4a CA-9, P4-4b CA-10), asignados a QA/mantenedor antes de publicar. No bloquean el cierre de la fase. Null-guards documentados en P4-7/P4-8; god files reducidos (<500 LOC); paginación unificada (23 archivos con pageDispose); mocktail + harness disponible.

| ID | Tarea | Archivos clave | Criterio |
|----|-------|----------------|----------|
| P4-1 | Definir interfaces de repositorios | `repositories.dart`, repos | Contratos testables |
| P4-2 | Interfaces de repositorios no críticos | `dashboard`, `withdraw`, `landlord/tenants`, `labor` repos | Contratos testables + tests de contrato (asignabilidad) para los 4 repos, siguiendo el patrón de P4-1 |
| P4-3 | Eliminar singletons globales | `HTTPDioClient`, `CurrencyService`, `GlobalOverlayService` | DI consistente |
| P4-4 | Unificar paginación | 14 vistas manuales | Uso de mixin |
| P4-5 | Mover lógica pura fuera de UI | `_mortgage_calculator.dart`, formatters | Testable sin BuildContext |
| P4-6 | Agregar mocktail y harness de tests | `pubspec.yaml`, `test/helpers` | Mocks reutilizables |
| P4-7 | Tests de modelos | 30 modelos | Parsing validado |
| P4-8 | Tests de repositorios críticos | auth, payments, property | Endpoints y null-safety |
| P4-9 | Reducir god files | `_property_model.dart`, `_tenant_profile_form_fields.dart`, `_property_details.dart` | <500 LOC por archivo |

### Fase 5 – Modernización y calidad (P5, 6-12 semanas) — P5-1 cerrada (2026-11-30)

| ID | Tarea | Criterio |
|----|-------|----------|
| P5-1 | Plan de upgrades de dependencias | Eliminar overrides manuales |
| P5-2 | Widget/provider tests | Flujos críticos cubiertos |
| P5-3 | Cobertura mínima por módulo | ≥60% core/pagos/auth |
| P5-4 | Crash reporting sin datos sensibles | Errores monitoreados (implementado 2026-11-30; spec `specs/05-p5-4-crash-reporting-sin-datos-sensibles.md`) |
| P5-5 | Documentación y convenciones | Guía de arquitectura |
| P5-6 | CI con FVM + coverage | Pipeline verde |

#### P5-1 — Majors diferidos (specs dedicados, dependen de P5-1)

| ID | Tarea | Estimación | Spec |
|----|-------|------------|------|
| P5-1b | Bump SDK Flutter 3.35.0 → 3.50.1 + Dart 3.9 → 3.14 + migración a `material_ui` | 2-4 semanas | `specs/05-p5-1b-bump-sdk-flutter-3.50.1.md` (implementado 2026-11-29) |
| P5-1c | Migración flutter_riverpod 2 → 3 (Ref API) | 1-2 semanas | `specs/05-p5-1c-migracion-flutter-riverpod-3-ref-api.md` (Implementado 2026-11-29) |
| P5-1d | Migración auto_route 10 → 11 (material_ui) | 3-5 días | `specs/05-p5-1d-migracion-auto-route-11-material-ui.md` (Implementado 2026-11-29) |
| P5-1e | Migración infinite_scroll_pagination 4 → 6 | 1-2 semanas | `specs/05-p5-1e-migracion-infinite-scroll-pagination-4-a-6.md` (Implementado 2026-11-30) |
| P5-1f | Migración flutter_secure_storage 9 → 10/11 | 2-3 días | `specs/05-p5-1f-migracion-flutter-secure-storage-9-a-11.md` (Implementado 2026-11-30) |
| P5-1g | Evaluación bump google_fonts 6 → 8/9 | 1-2 días | `specs/05-p5-1g-evaluacion-bump-google-fonts-6-a-9.md` (Implementado 2026-11-30) |
| P5-1h | Migración file_picker 10 → 11/13 | 1-2 días | `specs/05-p5-1h-migracion-file-picker-10-a-11.md` (Implementado 2026-11-30) |
| P5-1i | Migración dropdown_button2 2 → 3/4 | 1 día | `specs/05-p5-1i-migracion-dropdown-button2-2-a-4.md` (Implementado 2026-11-30) |
| P5-1j | Migración pinput 5 → 6/7 | 1 día | `specs/05-p5-1j-migracion-pinput-5-a-7.md` (Implementado 2026-11-30) |
| P5-1k | Migración permission_handler 12 → 13 | 1-2 días | `specs/05-p5-1k-migracion-permission-handler-12-a-13.md` (Implementado 2026-11-30) |
| P5-1l | Migración device_info_plus 12 → 13 | 1 día | `specs/05-p5-1l-migracion-device-info-plus-12-a-13-y-file-picker-11-a-13.md` (Implementado 2026-11-30) |
| P5-1m | Migración open_file 3 → 4 | 1 día | `specs/05-p5-1m-migracion-open-file-3-a-4.md` (Implementado 2026-11-30) |
| P5-1n | Migración equatable 2 → 3 | 1 día | `specs/05-p5-1n-migracion-equatable-2-a-3.md` (Implementado 2026-11-30) |
| P5-1o | Migración skeletonizer 2 → 3 | 1 día | `specs/05-p5-1o-migracion-skeletonizer-2-a-3.md` (Implementado 2026-11-30) |
| P5-1p | Evaluación searchfield fork → pub.dev 2.x | 2-3 días | `specs/05-p5-1p-evaluacion-searchfield-fork-a-pubdev-2.md` (Implementado 2026-11-30) |
| P5-1q | Evaluación reemplazo stylish_bottom_bar | 2-4 días | `specs/05-p5-1q-evaluacion-reemplazo-stylish-bottom-bar.md` (Implementado 2026-11-30) |

## Dependencias entre fases

- Fase 0 debe completarse antes de Fase 1.
- Fase 1 antes de Fase 4.
- Fase 5 puede ejecutarse en paralelo con Fase 4 en módulos no críticos.

## Estimación total

- Fase 0: 1-2 semanas
- Fase 1: 1-2 semanas
- Fase 2: 2-4 semanas
- Fase 3: 2-3 semanas
- Fase 4: 4-6 semanas
- Fase 5: 6-12 semanas

**Total aproximado:** 16-29 semanas (según capacidad del equipo).

## Métricas de éxito

- Pipeline CI en verde.
- `fvm flutter test` en verde.
- 0 secretos hardcoded.
- 0 passwords en SharedPreferences.
- Cobertura ≥60% en módulos críticos.
- Reducción de crashes por null parsing.
- Release ofuscado y firmado de forma segura.

## Próximo paso

Fase 0, Fase 1, Fase 2, Fase 3 y Fase 4 cerradas. Iniciar Fase 5 (modernización y calidad). Pendientes manuales: smoke de release en dispositivo y descargas en Android 7/10/11+/13+ (P1-5 CA-6/CA-7, P1-6 CA-3/CA-8); validación manual de P2 (P2-5 CA-6, P2-6 CA-5, P2-7 CA-5, P2-8 CA-8); validación manual de P3 (P3-1 CA-8, P3-6 CA-6/CA-7, P3-7 CA-5, P3-9 CA-10/CA-11, y verificación opcional de P3-2/P3-3/P3-4/P3-5); validación manual de P4 (P4-4a CA-9, P4-4b CA-10); y configurar branch protection en GitHub (marcar `quality-gate` como required) según `docs/quality-gates.md`.
