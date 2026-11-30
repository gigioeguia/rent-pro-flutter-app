# Overrides de dependencias

Registro consolidado de los overrides de dependencias del proyecto Rent Pro.
Complementa `pubspec.yaml` y `pubspec_overrides.yaml`; debe mantenerse sincronizado con ellos.

## 1. Precedencia importante

`pubspec_overrides.yaml`, cuando existe, tiene precedencia sobre la sección `dependency_overrides` de `pubspec.yaml`. Validado empíricamente en P5-1: con el archivo presente, `intl` resuelve a 0.20.2 (dependencia directa); al removerlo, resuelve a 0.18.1 (override). Tras P5-1, `pubspec.yaml` ya no declara `dependency_overrides` (eliminados `intl` y `collection`), por lo que no hay overrides inactivos que mantener. Solo `pubspec_overrides.yaml` mantiene los overrides activos de git (`searchfield`, `country_code_picker`).

## 2. Overrides documentados

| Paquete | Archivo | Override actual | Motivo | Plan de salida | Fase |
|---------|---------|-----------------|--------|----------------|------|
| `intl` | `pubspec.yaml` (eliminado en P5-1) | — (override eliminado) | Estaba inactivo por precedencia de `pubspec_overrides.yaml` (validado empíricamente en P5-1: con el archivo presente resuelve 0.20.2; al removerlo resuelve 0.18.1). La dependencia directa `^0.20.2` rige. | Eliminado. Sin plan de salida adicional. | P5-1 (cerrado) |
| `collection` | `pubspec.yaml` (eliminado en P5-1) | — (override eliminado) | Override redundante (igual a la dependencia `^1.19.1`), inactivo por precedencia. | Eliminado. Sin plan de salida adicional. | P5-1 (cerrado) |
| `searchfield` | `pubspec_overrides.yaml` | git `iamtoricool/searchfield` @ `80038fd…` (pinneado en P5-1) | Fix no publicado en pub.dev. | Mantener fork pinneado; volver a pub.dev cuando se publique el fix (P5-1p). | P5-1 (pinning cerrado) |
| `infinite_scroll_pagination` | `pubspec_overrides.yaml` (eliminado en P5-1e) | — (override eliminado) | Override de path a `vendor/infinite_scroll_pagination` (vendoreado para Flutter 3.50). Migrado a `^6.0.0` de pub.dev. | Eliminado. Sin plan de salida adicional. | P5-1e (implementado 2026-11-30) |

## 3. Dependencias git (no overrides)

Referencia detallada (reproducibilidad, refs mutables, precedencia): ver `specs/00-p0-11-reproducibility-risk.md`.

- `stylish_bottom_bar`: git `iamtoricool/stylish_bottom_bar` @ `6561f21…` (pinneado en P5-1).

## 4. Riesgo de reproducibilidad (P0-11)

Las dependencias git usan refs mutables y los overrides de `pubspec.yaml` pueden estar inactivos por la precedencia de `pubspec_overrides.yaml`. Esto rompe la reproducibilidad y la trazabilidad.

### 4.1 Dependencias git con refs mutables

Refs pinneados en P5-1 (2026-11-29): `stylish_bottom_bar` → `6561f21…`, `searchfield` → `80038fd…`, `country_code_picker` → `6855a73…`. Los resolved-ref no cambiaron; solo el campo `ref` del lockfile pasó de branch a commit.

| Paquete | Repositorio | Ref mutable | resolved-ref actual | Riesgo | Mitigación | Fase |
|---------|-------------|-------------|---------------------|--------|------------|------|
| `stylish_bottom_bar` | `iamtoricool/stylish_bottom_bar` | `master` | `6561f211a36a39579379190c31a4ff6fb83b3c68` | Ref mutable; fork puede desaparecer o cambiar | Pin a commit/tag; evaluar volver a pub.dev | P5 |
| `searchfield` | `iamtoricool/searchfield` | `fix-issue-248` | `80038fd6d7e9c17a351263de68949cc761bb33e7` | Ref mutable (branch); fix no publicado en pub.dev | Pin a commit/tag; volver a pub.dev cuando se publique el fix | P5 |
| `country_code_picker` | `mdshakilmia22/CountryCodePicker` | `main` | `6855a733fe5be3df038ca1c0f5361be1d1003ad0` | Ref mutable; fork puede desaparecer o cambiar | Pin a commit/tag; evaluar volver a pub.dev | P5 |

### 4.2 Precedencia de overrides

`pubspec_overrides.yaml` tiene precedencia sobre toda la sección `dependency_overrides` de `pubspec.yaml`. Validado empíricamente en P5-1 (2026-11-29): al remover temporalmente `pubspec_overrides.yaml`, `intl` pasó de 0.20.2 a 0.18.1 (el override de `pubspec.yaml` se activó) y `collection` permaneció en 1.19.1. Con el archivo presente, ambos quedan gobernados por la dependencia directa (`intl ^0.20.2`, `collection ^1.19.1`). El bloque `dependency_overrides` fue eliminado de `pubspec.yaml` en P5-1, por lo que ya no hay overrides inactivos que mantener.

### 4.3 Plan de mitigación (P5, no implementado en P0-11)
- Pinnear los refs git a commits/tags específicos.
- Validar empíricamente la precedencia eliminando temporalmente `pubspec_overrides.yaml` en una rama de prueba.
- Evaluar volver a pub.dev para `searchfield`/`country_code_picker`/`stylish_bottom_bar`.
- Implementar check `--enforce-lockfile` en CI para verificar `pubspec.lock` actualizado.

Ver spec dedicada: `specs/00-p0-11-reproducibility-risk.md`.

## 5. Proceso para agregar o modificar un override

1. El desarrollador propone el override en el PR con justificación.
2. Se agrega a `pubspec.yaml` o `pubspec_overrides.yaml`.
3. Se registra en este documento (motivo, archivos, plan de salida, fase).
4. Se actualizan los comentarios inline en el archivo correspondiente.
5. El revisor valida documentación y plan de salida.

## 6. Relación con otras fases

- P0-11: valida reproducibilidad, precedencia y pinning de refs git.
- P5: modernización de dependencias y eliminación de overrides cuando sea posible.
- P5-1e: bump `infinite_scroll_pagination` 4.1.0 (vendor) → 6.0.0 (pub.dev); eliminado override de path y directorio `vendor/infinite_scroll_pagination`; `PaginatedControllerMixin` reescrito como adaptador v6; 23 consumidores envueltos con `PagingListener`; `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde (incluye test re-habilitado).
- P5-1g: bump `google_fonts` 6.3.3 → 9.0.0 (línea compatible con `material_ui` 1.11.1; 8.x devolvía `TextTheme` del SDK y no compilaba contra `ThemeData` de `material_ui`). API `GoogleFonts.lato*` estable, sin cambios en `lib/app/core/theme/_app_theme.dart`. Dependencia transitiva `cupertino_ui` resuelta automáticamente. `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde.
- P5-1h: bump `file_picker` 10.3.10 → 11.0.3 (API basada en instancia `FilePicker.platform` → métodos estáticos `FilePicker.pickFiles`; mantiene `FilePickerResult`). Call sites actualizados en `lib/app/widgets/file_form_field/_file_form_field.dart` y `lib/app/pages/common/contact_us/_contact_us_view_provider.dart`; guard de `path == null`. Sin cambios en iOS deployment target (12.0) ni Android minSdk (21). `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde. Migración a 12/13 diferida hasta P5-1l + iOS 14.
- P5-1i: bump `dropdown_button2` 2.3.9 → 4.0.0 (API basada en `value` → `valueListenable` y `DropdownMenuItem` → `DropdownItem`). Wrapper `CustomDropdown` mantiene su API pública (`value` + `onChanged`) con `StatefulWidget` + `ValueNotifier` interno; `CustomDropdownMenuItem` pasa a extender `DropdownItem` con altura por tipo (navigator 38, resto 48). Usos directos adaptados (`AcnooDateFilterDropdown`, `MortgageInputModal`, `FrequencySelectorField`) con notifier propio. Dependencia transitiva `cupertino_ui` resuelta automáticamente; herencia de `InputDecorationTheme`. `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde.
- P5-1j: bump `pinput` 5.0.2 → 7.0.0 (primera línea alineada con `material_ui`; corrige "No Material widget found" en Flutter 3.47). Sin cambios de código: `OtpVerificationView` (único uso) es compatible con 7.0.0 (`Pinput`, `PinTheme`, `copyDecorationWith`). Dependencia transitiva `cupertino_ui` resuelta automáticamente. `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde. Línea 6.x descartada (intermedia sobre `package:flutter/material.dart` congelado).
- P5-1k: bump `permission_handler` 12.0.3 → 13.0.2 (soporte Android 17 / `ACCESS_LOCAL_NETWORK`; fix de reporte de `permanentlyDenied` con "Ask every time"). `GlobalPermissionHandler` sin cambios de código (API compatible y patrón request-driven ya aplicado). `android/app/build.gradle`: `compileSdk = 37` (requerido por `permission_handler_android 14.1.x`); `minSdk`/`targetSdk` sin cambio. Dependencias transitivas (`permission_handler_android 14.1.x`, `permission_handler_apple 9.5.x`, `permission_handler_platform_interface 4.4.x`) resueltas automáticamente. `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde.
- P5-1l: migración combinada `device_info_plus` 12.4.0 → 13.3.0 + `file_picker` 11.0.3 → 13.4.1 (resuelve conflicto de `win32` 5 vs 6). Call sites adaptados a `FilePicker.pickFile()` (`_file_form_field.dart`, `_contact_us_view_provider.dart`). Toolchain Android: AGP 8.8.2 → 8.12.1, Gradle 8.10.2 → 8.14.0; Kotlin sin cambio. iOS deployment target 12.0 → 14.0 (`project.pbxproj`, 3 ocurrencias). `compileSdk` sin cambio (37). Dependencias transitivas (`win32 ^6.0.1`, `file_picker_*`, `device_info_plus_platform_interface ^8.1.0`) resueltas automáticamente. `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde.
- P5-1m: bump `open_file` 3.5.11 → 4.0.0 (elimina chequeo de `REQUEST_INSTALL_PACKAGES` en Android; fix SPM en iOS). Sin cambios de código: `_shared_widgets.dart` (único uso) es compatible con 4.0.0 (`OpenFile.open`, `ResultType.done`). Dependencias transitivas (`open_file_android 1.1.x`, `open_file_ios 1.1.x`, `open_file_platform_interface 1.1.x`) resueltas automáticamente. `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde. Requisitos mínimos (Flutter 3.41.0 / Dart 3.11.0) cumplidos por el proyecto (3.50.1 / 3.14.0).
- P5-1n: bump `equatable` 2.1.0 → 3.0.0 (sin `runtimeType` en comparación; sin override de `toString`; elimina `EquatableMixin`). Sin cambios de código: 8 usos (`extends Equatable` + `props`) compatibles con 3.0.0; ninguno usa `EquatableMixin` ni override de `toString`. Dependencias transitivas (`collection ^1.0.0`, `meta ^1.0.0`) resueltas automáticamente. `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde.
- P5-1o: bump `skeletonizer` 2.1.3 → 3.0.0 (`SkeletonizerConfigData` ya no extiende `ThemeExtension`; `.light()`/`.dark()` eliminados; `Bone.button`/`iconButton` ya no leen Material themes; `BoneButtonType` renombrado). Sin cambios de código: ~30 usos (`Skeletonizer`, `Skeleton.leaf/shade/unite/ignore`) compatibles con 3.0.0; no se usa `SkeletonizerConfigData`, `Bone.button` ni `BoneButtonType`. Sin dependencias transitivas nuevas (solo Flutter SDK). `pubspec.lock` regenerado y `--enforce-lockfile` verificado. `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde.