# AGENTS.md — Rent Pro (Flutter)

Contexto para agentes de codificación que operan en este repositorio.

## Stack

- Flutter 3.35.0 / Dart 3.9.0 (fijado con FVM, ver `.fvmrc`).
- Backend Laravel (URL en producción documentada en `.analisis/pila_tecnologica.md`).
- Estado: Riverpod (mix de ChangeNotifier + AsyncNotifier/FutureProvider).
- Navegación: auto_route.
- HTTP: Dio (`HTTPDioClient` singleton mutable — deuda conocida, ver `.analisis/deuda_tecnologica.md`).

## Comandos (siempre con FVM)

```bash
fvm flutter pub get
fvm flutter analyze          # debe reportar 0 issues
fvm flutter test             # debe pasar (26 tests)
fvm flutter test --coverage
make coverage                # verifica umbral (2%)
```

Detalles y make targets en `CONTRIBUTING.md`.

## Estado del proyecto

- **Fase 0 cerrada** (2026-11-26): CI activo, analyze 0 issues, tests 26/26 verde, cobertura 2.4%.
- **Fase 1 cerrada** (2026-11-27): seguridad crítica (P1-1…P1-7) implementada; analyze 0 issues; tests 44/44 verde; build release OK (109.8 MB). Pendientes manuales: smoke de release en dispositivo y descargas en Android 7/10/11+/13+ (P1-5 CA-6/CA-7, P1-6 CA-3/CA-8).
- **Fase 2 cerrada** (2026-11-27): flujos funcionales críticos (P2-1…P2-10) implementados; analyze 0 issues; tests 81/81 verde. Pendientes manuales: P2-5 CA-6, P2-6 CA-5, P2-7 CA-5, P2-8 CA-8.
- **Fase 3 cerrada** (2026-11-28): estado y UX (P3-1…P3-9) implementados; `fvm flutter analyze` 0 issues; `fvm flutter test` 125+ verde. Pendientes manuales: P3-1 CA-8, P3-6 CA-6/CA-7, P3-7 CA-5, P3-9 CA-10/CA-11 (y verificación manual opcional de P3-2/P3-3/P3-4/P3-5).
- **Fase 4 cerrada** (2026-11-29): arquitectura y testabilidad (P4-1…P4-9) implementados; `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 454 verde. Pendientes manuales: P4-4a CA-9, P4-4b CA-10 (verificación de paginación en dispositivo).
- **Fase 5 — P5-1 cerrada** (2026-11-30): majors diferidos (P5-1b…P5-1q) implementados; `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde. Incluye bump SDK 3.50.1/material_ui, Riverpod 3, auto_route 11, infinite_scroll 6, secure_storage 10, google_fonts 9, file_picker 13, dropdown_button2 4, pinput 7, permission_handler 13, device_info_plus 13 + file_picker 13, open_file 4, equatable 3, skeletonizer 3, searchfield 2 (pub.dev), eliminación de stylish_bottom_bar. Pendientes manuales: smoke de release/dispositivo y descargas Android (P1-5/P1-6), validaciones manuales P2/P3/P4 y smokes de P5-1.
- Siguiente: P5-2 (widget/provider tests), P5-3 (cobertura por módulo), P5-4 (crash reporting), P5-5 (documentación), P5-6 (CI con FVM + coverage). Plan completo en `.analisis/plan_accion.md`.
- Pendiente manual: branch protection en GitHub (`quality-gate` required) — `docs/quality-gates.md`.

## Convenciones

- Código en inglés (nombres de variables, funciones, clases). Comentarios en español, solo cuando aporten valor.
- Clean code: funciones pequeñas, DRY, SOLID donde aplique. Sin magia ni comentarios superfluos.
- No romper contratos con backend.
- Cambios incrementales en PRs pequeños; cada corrección incluye tests o evidencia manual.
- Specs en `specs/00-p0-*.md` (spec-driven). Implementar con el skill `spec-impl`.

## Git y ramas

- **No hacer push directo a `main`.** Todo cambio entra por Pull Request desde una rama feature (`spec-XX-...` o `feat/...`).
- `main` está protegida: requiere PR, status check `quality-gate` en verde, sin force-push ni bypass.
- Una rama por spec/tarea; no acumular cambios no relacionados en la misma rama.
- No hacer force-push a `main` ni borrar la rama protegida.

## Seguridad (P0 pendiente de Fase 1)

- No commitear secretos. Token Envato y purchase code hardcoded son deuda conocida (`.analisis/seguridad_vulnerabilidades.md`).
- No guardar credenciales/tokens en SharedPreferences; migrar a `flutter_secure_storage` (Fase 1).
- No enviar `Bearer null` en headers (`_api_http_client.dart`).

## Documentación de contexto

Cargar antes de proponer cambios:

- `.analisis/README.md` — índice de la base de conocimiento.
- `.analisis/plan_accion.md` — plan por fases.
- `.analisis/revision_funcional.md`, `deuda_tecnologica.md`, `seguridad_vulnerabilidades.md`.
- `docs/analysis-exceptions.md`, `docs/dependency-overrides.md`.
- `docs/architecture.md` — guía de arquitectura y convenciones (capas, patrones, decisiones). **AGENTS.md mantiene convenciones canónicas para agentes; el detalle y los diagramas viven en la guía.**

## Análisis estricto

`flutter analyze` corre con `--fatal-infos` en CI. Cualquier info/warning/error bloquea PRs. Las excepciones deben registrarse en `docs/analysis-exceptions.md`.