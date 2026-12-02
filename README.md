# Rent Pro (Flutter)

[![CI](https://github.com/gigioeguia/rent-pro-flutter-app/actions/workflows/ci.yml/badge.svg)](https://github.com/gigioeguia/rent-pro-flutter-app/actions/workflows/ci.yml)

Acnoo Real Estate — a Flutter app for landlords and tenants (rentals, payments, maintenance, applications).

This repository is the development workspace. For the CodeCanyon customization guide (theming, localization, onboarding, etc.) see [`docs/README.md`](docs/README.md).

## Quickstart

Prerequisites: FVM 4.x and Git. The pinned Flutter SDK is defined in `.fvmrc` (Flutter 3.50.1 / Dart 3.14.0).

```bash
# 1. Install FVM (once)
dart pub global activate fvm

# 2. Install and select the pinned SDK
fvm install
fvm use 3.50.1
fvm flutter --version

# 3. Get dependencies
fvm flutter pub get

# 4. Run the app
fvm flutter run
```

### Verify your setup

```bash
fvm flutter doctor
fvm flutter analyze   # must report 0 issues
fvm flutter test      # must pass
```

## Common commands

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for the full, reproducible command reference (setup, daily development, codegen, tests/coverage, builds, cleanup, customization, and Make targets).

## Project status

- **Fase 0 (CI/CD, excepciones, tests base): ✅ cerrada** (2026-11-26). Baseline: `flutter analyze` 0 issues, `flutter test` 26/26 verde, cobertura 2.4% (umbral 2%).
- **Fase 1 (seguridad crítica): ✅ cerrada** (2026-11-27). `flutter analyze` 0 issues, `flutter test` 44/44 verde, build release OK (109.8 MB). Pendientes manuales: smoke de release en dispositivo y descargas en Android 7/10/11+/13+ (P1-5 CA-6/CA-7, P1-6 CA-3/CA-8).
- **Fase 2 (flujos funcionales críticos): ✅ cerrada** (2026-11-27). `flutter analyze` 0 issues, `flutter test` 81/81 verde. Pendientes manuales: P2-5 CA-6, P2-6 CA-5, P2-7 CA-5, P2-8 CA-8.
- **Fase 3 (estado y UX): ✅ cerrada** (2026-11-28). `fvm flutter analyze` 0 issues, `fvm flutter test` 125+ verde. Pendientes manuales: P3-1 CA-8, P3-6 CA-6/CA-7, P3-7 CA-5, P3-9 CA-10/CA-11.
- **Fase 4 (arquitectura y testabilidad): ✅ cerrada** (2026-11-29). `fvm flutter analyze --fatal-infos` 0 issues, `fvm flutter test` 454 verde. Pendientes manuales: P4-4a CA-9, P4-4b CA-10.
- **Fase 5 — P5-1 (majors diferidos): ✅ cerrada** (2026-11-30). `fvm flutter analyze --fatal-infos` 0 issues, `fvm flutter test` 517 verde. Incluye bump SDK 3.50.1/material_ui, Riverpod 3, auto_route 11, infinite_scroll 6, secure_storage 10, google_fonts 9, file_picker 13, dropdown_button2 4, pinput 7, permission_handler 13, device_info_plus 13 + file_picker 13, open_file 4, equatable 3, skeletonizer 3, searchfield 2 (pub.dev), eliminación de stylish_bottom_bar.
- Pipeline CI activo (`.github/workflows/ci.yml`): analyze + test + coverage + quality gate en PRs a `main`.
- Fase 5 completada (P5-1…P5-6). Ver [`.analisis/plan_accion.md`](.analisis/plan_accion.md).

## Project docs

- [`docs/architecture.md`](docs/architecture.md) — guía de arquitectura y convenciones.
- [`docs/build-toolchain.md`](docs/build-toolchain.md) — toolchain Android (Gradle/AGP/Kotlin/NDK) y pasos de build/release.
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — toolchain, setup, commands, analysis exceptions, dependency overrides, coverage.
- [`docs/README.md`](docs/README.md) — CodeCanyon customization guide.
- [`docs/coverage.md`](docs/coverage.md) — coverage calculation and ratchet plan.
- [`docs/quality-gates.md`](docs/quality-gates.md) — CI quality gates.
- [`docs/analysis-exceptions.md`](docs/analysis-exceptions.md) — analyzer exceptions registry.
- [`docs/dependency-overrides.md`](docs/dependency-overrides.md) — dependency overrides registry.
- [`.analisis/plan_accion.md`](.analisis/plan_accion.md) — remediation action plan.
- [`AGENTS.md`](AGENTS.md) — context and conventions for AI coding agents.

## License

Distributed under the CodeCanyon license. See the purchase terms for details.