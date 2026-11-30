# SPEC 05 (P5-1l) — Migración combinada `device_info_plus` 12 → 13 + `file_picker` 11 → 13

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`), SPEC 05 (P5-1k compileSdk 37)
> **Date:** 2026-11-30
> **Objective:** Migrar `device_info_plus` de `^12.4.0` a `^13.3.0` y `file_picker` de `^11.0.3` a `^13.4.1` en un solo cambio coherente (resolviendo el conflicto de `win32` 5 vs 6), actualizando el toolchain Android (AGP/Gradle/Kotlin) y el deployment target de iOS a 14.0, sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`, y sin cambios de UX.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales (`device_info_plus` 12.4.0 → 13.3.0; `file_picker` 11.0.3 → 13.4.1), conflicto de `win32` (5 vs 6), beneficio (unificar `win32 ^6`, soporte Android 17/iOS 14, API federada), riesgo de regresión y costo real de la adaptación.

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `device_info_plus` instalado | `12.4.0` (pubspec `^12.4.0`, sin override) |
| `device_info_plus` latest estable | `13.3.0` (2026-10-01, min Flutter 3.41.6 / Dart 3.11) |
| `file_picker` instalado | `11.0.3` (pubspec `^11.0.3`, sin override) |
| `file_picker` latest estable | `13.4.1` (2026-11-21, min Flutter 3.38 / Dart 3.10) |
| Conflicto de `win32` | `device_info_plus 13.x` requiere `win32 ^6.0.1`; `file_picker 11.x` requiere `win32 ^5.9.0`. No resuelve en aislado |
| Uso de `device_info_plus` en `lib`/`test` | Ninguno (dependencia declarada pero sin uso directo) |
| Uso de `file_picker` en `lib` | 2 archivos (`_file_form_field.dart`, `_contact_us_view_provider.dart`) vía `FilePicker.pickFiles` + `FilePickerResult` |
| `compileSdk` actual | `37` (actualizado en P5-1k) |
| Toolchain Android actual | AGP 8.8.2, Gradle 8.10.2, Kotlin 2.2.10 |
| Requisitos `device_info_plus` 12.x/13.x | AGP ≥8.12.1, Gradle ≥8.13, Kotlin 2.2.0 |
| Requisitos `file_picker` 12.x | AGP 8.5.2, Gradle 8.7 |
| iOS deployment target actual | `12.0` (`ios/Runner.xcodeproj/project.pbxproj`, 3 ocurrencias) |
| Plataforma Android instalada | `android-37` disponible |
| Gradle 8.14.0 disponible | Sí (`~/.gradle/wrapper/dists`) |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` (`.fvmrc`, `pubspec` `sdk: ^3.14.0`) |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `device_info_plus` (runtime) | `^12.4.0` | `^13.3.0` | Obligatoria (este spec) | Bajo | Bajo | combinado | Bump + docs |
| `file_picker` (runtime) | `^11.0.3` | `^13.4.1` | Obligatoria (este spec) | Medio | Medio | combinado | Bump + adaptación de call sites |
| `win32` (transitiva) | `^5.9.0` (vía file_picker 11) | `^6.0.1` | Sin cambio en código | Bajo | Bajo | — | Se resuelve automáticamente al unificar |
| AGP (Android) | `8.8.2` | `8.12.1` | Recomendada (este spec) | Medio | Medio | — | Requerido por `device_info_plus` 12.x |
| Gradle (wrapper) | `8.10.2` | `8.14.0` | Recomendada (este spec) | Medio | Medio | — | Requerido por AGP 8.12.1 |
| Kotlin (Android) | `2.2.10` | sin cambio (≥2.2.0) | Sin cambio | — | — | — | Ya cumple requisito |
| iOS deployment target | `12.0` | `14.0` | Obligatoria (este spec) | Bajo | Bajo | — | Requerido por `file_picker` 12.x |
| `compileSdk` (Android) | `37` | sin cambio | Sin cambio | — | — | — | Ya actualizado en P5-1k |
| `minSdk`/`targetSdk` (Android) | `21`/`35` | sin cambio | Sin cambio | — | — | — | No requerido |

### 0.3 Breaking changes relevantes

#### `device_info_plus` 12.4.0 → 13.3.0
1. **13.0.0**: breaking — bump `win32` 5.15.0 → 6.0.0. Min Flutter 3.41.6, Dart 3.11.0, iOS 13.0, macOS 10.15.
2. **12.0.0**: breaking — elimina `serialNumber` de `AndroidDeviceInfo`; requiere AGP ≥8.12.1, Gradle ≥8.13, Kotlin 2.2.0; cambia compile SDK. No afecta al proyecto (no se usa `device_info_plus` en `lib`/`test`).
3. No se observan cambios de API que afecten al proyecto (sin uso directo).

#### `file_picker` 11.0.3 → 13.4.1
1. **12.0.0**: breaking — elimina `FilePickerResult`; `pickFiles()` ahora devuelve `List<PlatformFile>` (lista vacía en lugar de `null`); `pickFile()` devuelve `PlatformFile?`; `allowMultiple` por defecto `true` en `pickFiles()`; `withData`/`withReadStream`/`readSequential` deprecados; iOS mínimo 14.0; min Flutter 3.38/Dart 3.10.
2. **13.0.0**: breaking — `PlatformFile.length()` ahora devuelve `Future<int?>` (antes `Future<int>`); eliminación de parámetros deprecados desde 12.0.0.
3. Adaptación de call sites: reemplazar `FilePicker.pickFiles(...)` + `isSinglePick`/`.files` por `FilePicker.pickFile(...)` + null-check de `path`.

#### Toolchain Android
1. `device_info_plus` 12.x requiere AGP ≥8.12.1, Gradle ≥8.13, Kotlin 2.2.0. El proyecto tiene AGP 8.8.2, Gradle 8.10.2, Kotlin 2.2.10. Se actualiza AGP a 8.12.1 y Gradle a 8.14.0 (disponible); Kotlin ya cumple.

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1l | Migración combinada: `device_info_plus` 12→13 + `file_picker` 11→13 |
| Conflicto de `win32` | Resolver unificando ambas migraciones en un solo spec |
| Toolchain Android | Incluir AGP 8.8.2→8.12.1, Gradle 8.10.2→8.14.0; Kotlin sin cambio |
| iOS deployment target | Subir a 14.0 |
| Call sites de `file_picker` | Adaptar a `pickFile()` (selección única) |
| Pruebas | Sin tests nuevos; smoke manual en Android/iOS |
| Documentación de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |
| Rama y PR | Sí; rama `spec-05-p5-1l-migracion-device-info-plus-12-a-13-y-file-picker-11-a-13` + PR contra `main` |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `device_info_plus 12.4.0` y `file_picker 11.0.3`. Bumpear solo `device_info_plus` a 13.x falla en resolución por el conflicto de `win32` (5 vs 6) con `file_picker 11.x`. Además, `file_picker` 11.x mantiene la API legacy (`FilePickerResult`, `isSinglePick`), y `device_info_plus` 12.x exige un toolchain Android (AGP 8.12.1, Gradle 8.13) superior al instalado.
- **Motivación:** Cumplir P5-1l del plan de acción de forma coherente: unificar `win32 ^6`, migrar `file_picker` a la API federada 13.x, actualizar el toolchain Android y el deployment target de iOS a 14.0, sin romper analyze ni tests.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `device_info_plus: ^12.4.0` → `^13.3.0` y `file_picker: ^11.0.3` → `^13.4.1`.
  2. Regeneración de `pubspec.lock` (`fvm flutter pub get`).
  3. Verificación de `fvm flutter pub get --enforce-lockfile`.
  4. Actualización de `android/settings.gradle`: AGP `8.8.2` → `8.12.1`.
  5. Actualización de `android/gradle/wrapper/gradle-wrapper.properties`: Gradle `8.10.2` → `8.14.0`.
  6. Actualización de `ios/Runner.xcodeproj/project.pbxproj`: `IPHONEOS_DEPLOYMENT_TARGET = 12.0` → `14.0` (3 ocurrencias).
  7. Adaptación de `lib/app/widgets/file_form_field/_file_form_field.dart` (`FilePicker.pickFiles` → `FilePicker.pickFile`, manejo de `PlatformFile?`).
  8. Adaptación de `lib/app/pages/common/contact_us/_contact_us_view_provider.dart` (mismo patrón).
  9. Verificación de `fvm flutter analyze --fatal-infos` (0 issues) y `fvm flutter test` (verde).
  10. Actualización de `docs/dependency-overrides.md` (entrada P5-1l) y `.analisis/plan_accion.md` (marcar P5-1l implementado).
- **Alcance (OUT):** adopción de `PlatformFile.lengthSync()`/`readAsBytes()` avanzados; widget/provider tests nuevos (P5-2); migración de otras dependencias (P5-1m…P5-1q); cambios de backend; cambios de UX.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `device_info_plus: ^13.3.0` y `file_picker: ^13.4.1`.
- Objetivo 2: `pubspec.lock` resuelve ambas a versiones compatibles; `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 3: `android/settings.gradle` con AGP `8.12.1`; `gradle-wrapper.properties` con Gradle `8.14.0`.
- Objetivo 4: `ios/Runner.xcodeproj/project.pbxproj` con `IPHONEOS_DEPLOYMENT_TARGET = 14.0`.
- Objetivo 5: Call sites adaptados a `FilePicker.pickFile()` (selección única) sin `FilePickerResult`/`isSinglePick`.
- Objetivo 6: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 7: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 8: Sin cambios en contratos con el backend ni en UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump combinado + toolchain + iOS target + adaptación de call sites | Dependencias resueltas y compilando |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual en Android/iOS (selección de archivo en formularios y contacto) | Comportamiento idéntico al baseline |

## 4. Requisitos funcionales

### 4.1 Bump de dependencias

- RF-1: Cambiar en `pubspec.yaml` `device_info_plus: ^12.4.0` → `^13.3.0`.
- RF-2: Cambiar en `pubspec.yaml` `file_picker: ^11.0.3` → `^13.4.1`.
- RF-3: No modificar constraints de otras dependencias.
- RF-4: Regenerar `pubspec.lock` con `fvm flutter pub get` y commitearlo.
- RF-5: Verificar reproducibilidad con `fvm flutter pub get --enforce-lockfile`.

### 4.2 Toolchain Android

- RF-6: En `android/settings.gradle`, cambiar AGP `8.8.2` → `8.12.1`.
- RF-7: En `android/gradle/wrapper/gradle-wrapper.properties`, cambiar Gradle `8.10.2` → `8.14.0`.
- RF-8: No modificar Kotlin (ya `2.2.10` ≥ 2.2.0) ni `compileSdk` (ya 37).

### 4.3 iOS deployment target

- RF-9: En `ios/Runner.xcodeproj/project.pbxproj`, cambiar las 3 ocurrencias de `IPHONEOS_DEPLOYMENT_TARGET = 12.0` a `14.0`.

### 4.4 Adaptación de call sites

- RF-10: En `_file_form_field.dart`, reemplazar `FilePicker.pickFiles(...)` por `FilePicker.pickFile(...)` (selección única), eliminando el uso de `FilePickerResult`/`isSinglePick`/`.files`; usar `PlatformFile?` y su `.path`.
- RF-11: En `_contact_us_view_provider.dart`, mismo patrón con `FilePicker.pickFile(...)`.
- RF-12: Mantener la validación de `path == null` (cancelación) y el flujo de `onSelectFile`/`attachment`.

### 4.5 Documentación

- RF-13: Actualizar `docs/dependency-overrides.md` (entrada P5-1l) con versiones resueltas y justificación.
- RF-14: Marcar P5-1l como implementado en `.analisis/plan_accion.md`.

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso tras el commit del lockfile.
- RNF-4: Sin cambios en contratos con el backend ni en UX.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (2 líneas).
  - `pubspec.lock` (regenerado).
  - `android/settings.gradle` (AGP).
  - `android/gradle/wrapper/gradle-wrapper.properties` (Gradle).
  - `ios/Runner.xcodeproj/project.pbxproj` (3 ocurrencias).
  - `lib/app/widgets/file_form_field/_file_form_field.dart` (call site).
  - `lib/app/pages/common/contact_us/_contact_us_view_provider.dart` (call site).
  - `docs/dependency-overrides.md` (entrada P5-1l).
  - `.analisis/plan_accion.md` (marcar P5-1l implementado).
- **Archivos que NO se modifican:**
  - `android/app/build.gradle` (compileSdk ya 37; minSdk/targetSdk sin cambio).
  - `lib/app/services/` (sin uso de `device_info_plus`).
  - `test/` (sin tests de file picker).
- **Dependencias transitivas nuevas:** `win32 ^6.0.1` (unificado), `file_picker_platform_interface ^4.x`, `android_file_picker ^2.x`, `file_picker_darwin ^2.x`, `file_picker_linux ^2.x`, `windows_file_picker ^2.x`, `file_picker_web ^4.x`, `device_info_plus_platform_interface ^8.1.0`. No requieren configuración.
- **Riesgo de resolución:** `file_picker 13.4.1` y `device_info_plus 13.3.0` requieren `win32 ^6`; al unificar ambas migraciones se resuelve. AGP 8.12.1/Gradle 8.14.0 disponibles.

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `device_info_plus: ^12.4.0` → `^13.3.0` y `file_picker: ^11.0.3` → `^13.4.1`.
2. Ejecutar `fvm flutter pub get`.
3. Editar `android/settings.gradle`: AGP `8.8.2` → `8.12.1`.
4. Editar `android/gradle/wrapper/gradle-wrapper.properties`: Gradle `8.10.2` → `8.14.0`.
5. Editar `ios/Runner.xcodeproj/project.pbxproj`: 3 ocurrencias `IPHONEOS_DEPLOYMENT_TARGET = 12.0` → `14.0`.
6. Adaptar `_file_form_field.dart` a `FilePicker.pickFile(...)`.
7. Adaptar `_contact_us_view_provider.dart` a `FilePicker.pickFile(...)`.
8. Ejecutar `fvm flutter pub get --enforce-lockfile`.
9. Ejecutar `fvm flutter analyze --fatal-infos` (esperado: 0 issues).
10. Ejecutar `fvm flutter test` (esperado: 517/517 verde).
11. Actualizar `docs/dependency-overrides.md` (entrada P5-1l).
12. Marcar P5-1l como implementado en `.analisis/plan_accion.md`.
13. Commit en rama `spec-05-p5-1l-migracion-device-info-plus-12-a-13-y-file-picker-11-a-13` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `device_info_plus: ^13.3.0` y `file_picker: ^13.4.1`. ✅
- CA-2: `pubspec.lock` resuelve ambas a versiones compatibles 13.x. ✅
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ✅
- CA-4: `android/settings.gradle` contiene AGP `8.12.1`. ✅
- CA-5: `android/gradle/wrapper/gradle-wrapper.properties` contiene Gradle `8.14.0`. ✅
- CA-6: `ios/Runner.xcodeproj/project.pbxproj` contiene `IPHONEOS_DEPLOYMENT_TARGET = 14.0` (3 ocurrencias). ✅
- CA-7: Call sites adaptados a `FilePicker.pickFile()` sin `FilePickerResult`/`isSinglePick`. ✅
- CA-8: `fvm flutter analyze --fatal-infos` → 0 issues. ✅
- CA-9: `fvm flutter test` → todos en verde (517 baseline). ✅
- CA-10: Smoke manual en Android/iOS (selección de archivo en formularios y contacto) sin regresión. ⏳ (pendiente manual)
- CA-11: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1l implementado. ✅

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Conflicto de `win32` impide resolución | Media | Alto | Unificar ambas migraciones en este spec (CA-1/CA-2) |
| Toolchain Android (AGP/Gradle) incompatible | Media | Alto | Actualizar a AGP 8.12.1/Gradle 8.14.0 (CA-4/CA-5); Kotlin ya cumple |
| Regresión en selección de archivos (path null/cancelación) | Media | Medio | Mantener guard `path == null`; smoke manual CA-10 |
| iOS deployment target 14.0 excluye iOS 12/13 | Baja | Bajo | Requerido por `file_picker` 12.x; documentado |
| `PlatformFile.length()` ahora `Future<int?>` | Baja | Bajo | No se usa `length()` en call sites; solo `.path` |

## 10. Fuera de alcance

- Adopción de `PlatformFile.lengthSync()`/`readAsBytes()` avanzados.
- Widget/provider tests nuevos (P5-2).
- Migración de otras dependencias (P5-1m…P5-1q).
- Cambios de `minSdk`/`targetSdk`/firma.
- Cambios de backend o de UX.

## 11. Verificación

```bash
fvm flutter pub get
fvm flutter pub get --enforce-lockfile
fvm flutter analyze --fatal-infos
fvm flutter test
```

Resultado esperado: resolución exitosa de `device_info_plus` 13.3.0 y `file_picker` 13.4.1, analyze 0 issues, 517/517 tests verdes.

---

**Decisión final de la evaluación:** la migración combinada es necesaria y recomendable porque el conflicto de `win32` impide migrar `device_info_plus` de forma aislada, y `file_picker` 11.x mantiene la API legacy (`FilePickerResult`). Unificar ambas migraciones resuelve el conflicto, actualiza el toolchain Android a los requisitos de `device_info_plus` 12.x y alinea iOS a 14.0 (exigido por `file_picker` 12.x). El costo es mayor (toolchain + call sites), pero es el único camino coherente sin dejar deuda bloqueante.
path: specs/05-p5-1l-migracion-device-info-plus-12-a-13-y-file-picker-11-a-13.md