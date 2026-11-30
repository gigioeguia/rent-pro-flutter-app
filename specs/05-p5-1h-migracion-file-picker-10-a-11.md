# SPEC 05 (P5-1h) — Migración `file_picker` 10 → 11

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Migrar `file_picker` de `^10.3.10` a `^11.0.3` actualizando los dos call sites que usan la API basada en instancia (`FilePicker.platform.pickFiles`) a la API estática (`FilePicker.pickFiles`), manteniendo `FilePickerResult` y sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales (10→11), beneficio (API estática, WASM, correcciones de seguridad), riesgo de regresión y el costo real de la migración.

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `file_picker` instalado | `10.3.10` (pubspec `^10.3.10`, sin override) |
| `file_picker` latest estable (línea 11) | `11.0.3` (2026-07-31, min Dart SDK 3.4) |
| `file_picker` latest estable (global) | `13.4.1` (2026-11-21, min Dart SDK 3.10) |
| Archivos en `lib` que importan el paquete | 2 (`lib/app/widgets/file_form_field/_file_form_field.dart`, `lib/app/pages/common/contact_us/contact_us_view.dart` + su provider) |
| APIs usadas | `FilePicker.platform.pickFiles(allowMultiple, type, allowedExtensions)`, `FilePickerResult?`, `isSinglePick`, `files.first.path` |
| Tests que tocan file_picker | Ninguno |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` (`.fvmrc`, `pubspec` `sdk: ^3.14.0`) |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| iOS deployment target | `12.0` (`ios/Runner.xcodeproj/project.pbxproj`) |
| Android minSdk | `21` (`android/app/build.gradle`) |
| Conflicto de `win32` (línea 12/13) | `file_picker >=12` depende de `win32 ^6.3.0` (vía `windows_file_picker`), incompatible con `device_info_plus ^12.4.0` (win32 ^5.11.0). Resuelve solo subiendo `device_info_plus` a 13 (P5-1l). |
| Spike de compatibilidad (rama temporal) | Cambio a `^11.0.3` + llamada estática `FilePicker.pickFiles(...)` → `fvm flutter pub get` OK (`Changed 1 dependency!`); `analyze --fatal-infos` 0 issues; código compila sin cambios de modelo |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `file_picker` (runtime) | `^10.3.10` | `^11.0.3` | Obligatoria (este spec) | Bajo | Bajo | 0.5-1 d | Bump + llamada estática |
| `FilePicker.platform` (API basada en instancia) | usado | eliminado | Obligatoria (este spec) | Bajo | Bajo | — | Reemplazar por `FilePicker.pickFiles` |
| `FilePickerResult` | usado | se mantiene en 11 | Sin cambio de modelo | Bajo | Bajo | — | Sin edición de lógica de negocio |
| `file_picker` 12/13 (federada) | — | diferida | No recomendada ahora | Medio-Alto | Medio | 1-2 d (+ P5-1l) | Spec futuro tras P5-1l y subida iOS a 14 |
| `device_info_plus` | `^12.4.0` | sin cambio | Sin cambio | — | — | — | No tocar en este spec |
| iOS deployment target | `12.0` | sin cambio | Sin cambio | — | — | — | No subir en este spec |
| `path` nulo en `PlatformFile` | no guardado | guard añadido | Recomendada (este spec) | Bajo | Bajo | — | Cancelar selección si `path == null` |

### 0.3 Por qué se descarta la línea 12/13 en este spec

`file_picker` 12.x/13.x es una reescritura federada que elimina `FilePickerResult`, cambia `pickFiles()` para devolver `List<PlatformFile>` directamente, añade `pickFile()` y requiere `win32 ^6.3.0` (conflicto con `device_info_plus ^12.4.0`) e iOS ≥14.0. El proyecto aún no ha migrado `device_info_plus` (P5-1l) ni subido el target iOS. Migrar aquí obligaría a incluir P5-1l y el cambio de target iOS en el mismo PR, aumentando el riesgo y el alcance fuera de las 1–2 días previstas. La línea 11.0.3 ya incluye las correcciones de seguridad relevantes (path traversal CWE-22 en 11.0.2 y eliminación de Apache Tika en 11.0.3) y mantiene compatibilidad con el stack actual, por lo que es el paso mínimo y coherente. La migración a 13.x queda como spec dedicado posterior.

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1h | Migrar a `file_picker` 11.0.3 (no 12/13 en este spec) |
| API de selección única | Mantener `FilePicker.pickFiles(...)` (11 sigue devolviendo `FilePickerResult?`); usar `pickFile()` cuando se migre a 13 |
| Target iOS | Sin cambio (12.0) |
| `device_info_plus` | Sin cambio (no incluir P5-1l aquí) |
| Manejo de `path` nulo | Guard `if (path == null) return;`, sin logging en producción |
| Tests nuevos | No; validar con analyze + tests existentes + smoke manual |
| Documentación de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` (P5-1h implementado) |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `file_picker 10.3.10`, cuya API de selección se basa en la instancia `FilePicker.platform` y en `FilePickerResult`. La línea 10.x acumula deuda frente a la 11.x (API estática, WASM, correcciones de seguridad) y el plan P5-1 ya contemplaba esta migración como spec dedicado (P5-1h, 1–2 días).
- **Motivación:** Cumplir P5-1h del plan de acción con el menor riesgo posible: aprovechar las correcciones de seguridad de 11.x (path traversal en 11.0.2, eliminación de Tika en 11.0.3) y la API estática, sin abrir el frente de la reescritura federada (12/13) ni de `device_info_plus`/iOS.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `file_picker: ^10.3.10` → `file_picker: ^11.0.3`.
  2. Regeneración de `pubspec.lock` (`fvm flutter pub get`).
  3. Migración de los dos call sites: `FilePicker.platform.pickFiles(...)` → `FilePicker.pickFiles(...)`.
  4. Guard de `path == null` en ambos call sites (cancelación silenciosa).
  5. Verificación de `fvm flutter analyze --fatal-infos` (0 issues) y `fvm flutter test` (verde).
  6. Actualización de `docs/dependency-overrides.md` y `.analisis/plan_accion.md` (marcar P5-1h implementado).
- **Alcance (OUT):** migración a 12/13 (federada), adopción de `FilePicker.pickFile()`/`PlatformFile`, bump de `device_info_plus` (P5-1l), subida de iOS a 14.0, cambios en backend, widget/provider tests nuevos (P5-2), cobertura por módulo (P5-3), crash reporting (P5-4).

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `file_picker: ^11.0.3`.
- Objetivo 2: `pubspec.lock` resuelve `file_picker 11.0.3` (o compatible 11.x); `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 3: Los dos call sites compilan usando `FilePicker.pickFiles(...)` y `FilePickerResult?` sin cambios de lógica de negocio.
- Objetivo 4: Guard de `path == null` añadido en ambos call sites.
- Objetivo 5: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 6: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 7: Sin cambios en contratos con el backend ni en UX.
- Objetivo 8: Roadmap de dependencias actualizado (P5-1h marcado implementado).

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencia y regeneración de lockfile | Dependencia resuelta desde pub.dev en la línea 11.x |
| Desarrollador | Actualiza los dos call sites a la API estática | Compilación exitosa sin cambios funcionales |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual: seleccionar archivo en Contact Us y en campos de archivo (`FileFormField`) | Selección y envío funcionan como en baseline |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar en `pubspec.yaml` la línea `file_picker: ^10.3.10` por `file_picker: ^11.0.3`.
- RF-2: No modificar constraints de `device_info_plus` ni de otras dependencias.
- RF-3: Regenerar `pubspec.lock` con `fvm flutter pub get` (sin `--enforce-lockfile` en local) y commitearlo.

### 4.2 Compatibilidad de código

- RF-4: En `lib/app/widgets/file_form_field/_file_form_field.dart`, reemplazar `FilePicker.platform.pickFiles(...)` por `FilePicker.pickFiles(...)` manteniendo `allowMultiple`, `type` y `allowedExtensions`.
- RF-5: En `lib/app/pages/common/contact_us/_contact_us_view_provider.dart`, reemplazar `FilePicker.platform.pickFiles(...)` por `FilePicker.pickFiles(...)` manteniendo `allowMultiple`, `type` y `allowedExtensions`.
- RF-6: Mantener el uso de `FilePickerResult?`, `isSinglePick` y `files` (siguen disponibles en 11.0.3).
- RF-7: Añadir guard `if (path == null) return;` (o `return Either.failure('Request cancelled.')` en el provider) antes de construir `File(path!)`, para cubrir plataformas donde `path` puede ser nulo.
- RF-8: No introducir imports de `file_picker_web` ni de paquetes federados en código de la app.

### 4.3 Documentación

- RF-9: Actualizar `docs/dependency-overrides.md` (sección 6, relación con otras fases) con una línea para P5-1h (versión resuelta y justificación).
- RF-10: Marcar P5-1h como implementado en `.analisis/plan_accion.md` (tabla de majors diferidos).

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso tras el commit del lockfile.
- RNF-4: Sin cambios en el tamaño de bundle perceptibles.
- RNF-5: Sin cambios en contratos con el backend ni en UX.
- RNF-6: Sin cambios en iOS deployment target ni en Android minSdk.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (1 línea: `file_picker: ^10.3.10` → `^11.0.3`).
  - `pubspec.lock` (regenerado por `pub get`).
  - `lib/app/widgets/file_form_field/_file_form_field.dart` (llamada estática + guard de `path`).
  - `lib/app/pages/common/contact_us/_contact_us_view_provider.dart` (llamada estática + guard de `path`).
  - `docs/dependency-overrides.md` (línea de P5-1h en sección 6).
  - `.analisis/plan_accion.md` (marcar P5-1h implementado).
- **Archivos que NO se modifican:**
  - `lib/app/core/...` (sin cambios de modelo).
  - `android/`, `ios/` (sin cambios nativos; iOS se mantiene en 12.0).
- **Dependencias transitivas nuevas:** ninguna adicional relevante (la línea 11 mantiene el mismo árbol de implementaciones que 10.x).
- **Riesgo de resolución:** `file_picker 11.0.3` requiere min Dart 3.4; el proyecto tiene 3.14.0, por lo que no hay conflicto. Verificado en spike (`Changed 1 dependency!`).
- **Riesgo de API:** `FilePickerResult` sigue existiendo en 11.0.3; la única diferencia es la eliminación de `FilePicker.platform` a favor de métodos estáticos. Verificado en spike (analyze 0).

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `file_picker: ^10.3.10` → `file_picker: ^11.0.3`.
2. Ejecutar `fvm flutter pub get`.
3. Editar `lib/app/widgets/file_form_field/_file_form_field.dart`: `FilePicker.platform.pickFiles(...)` → `FilePicker.pickFiles(...)` y añadir guard de `path == null`.
4. Editar `lib/app/pages/common/contact_us/_contact_us_view_provider.dart`: mismo reemplazo y guard.
5. Ejecutar `fvm flutter analyze --fatal-infos` (esperado: 0 issues).
6. Ejecutar `fvm flutter test` (esperado: 517/517 verde).
7. Ejecutar `fvm flutter pub get --enforce-lockfile` (verificar reproducibilidad).
8. Actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md`.
9. Commit en rama `spec-05-p5-1h-migracion-file-picker-10-a-11` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `file_picker: ^11.0.3`. ✅
- CA-2: `pubspec.lock` resuelve `file_picker` a `11.0.3` (o compatible 11.x). ✅
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ✅
- CA-4: `fvm flutter analyze --fatal-infos` → 0 issues. ✅
- CA-5: `fvm flutter test` → todos en verde (517 baseline). ✅
- CA-6: `lib/app/widgets/file_form_field/_file_form_field.dart` y `lib/app/pages/common/contact_us/_contact_us_view_provider.dart` usan `FilePicker.pickFiles(...)` (sin `.platform`). ✅
- CA-7: Guard de `path == null` presente en ambos call sites. ✅
- CA-8: Smoke manual: seleccionar archivo en Contact Us y en un campo de archivo funciona (archivo se envía/selecciona). ⏳ (pendiente manual)
- CA-9: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1h implementado. ✅
- CA-10: Sin cambios en iOS deployment target ni en Android minSdk. ✅

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Eliminación de `FilePicker.platform` en 11.x | Baja (validado) | Medio | Spike confirmó compilación con `FilePicker.pickFiles`; si falla, mantener 10.3.10 y revisar API |
| `path == null` en plataformas móviles | Baja | Bajo | Guard añadido; cancelación silenciosa preserva UX actual |
| Regresión en selección de archivos | Baja | Medio | Smoke manual CA-8 en Android/iOS |
| Conflicto de `win32` si se intenta 12/13 | Alta (si se mezcla) | Alto | Fuera de alcance; migración a 13 requiere P5-1l previo |
| Cambios en `FileType.custom`/`allowedExtensions` | Baja | Medio | Spike con `FileType.custom` + extensions pasó analyze; validar en smoke |

## 10. Fuera de alcance

- Migración a `file_picker` 12/13 (federada) y adopción de `FilePicker.pickFile()`/`PlatformFile`.
- Bump de `device_info_plus` (P5-1l) y subida de iOS a 14.0.
- Widget/provider tests y cobertura (P5-2/P5-3).
- Crash reporting (P5-4).
- Cambios en backend o en UX.

## 11. Verificación

```bash
fvm flutter pub get
fvm flutter pub get --enforce-lockfile
fvm flutter analyze --fatal-infos
fvm flutter test
```

Resultado esperado (según spike): `Changed 1 dependency!`, analyze 0 issues, 517/517 tests verdes.

---
**Decisión final de la evaluación:** la migración a `file_picker` 11.0.3 es recomendable y de bajo riesgo porque (a) el proyecto ya usa solo dos call sites con `FilePicker.platform.pickFiles`, (b) la línea 11 mantiene `FilePickerResult` y evita la reescritura federada, (c) incluye las correcciones de seguridad relevantes (path traversal 11.0.2, eliminación de Tika 11.0.3), y (d) el costo es una línea de `pubspec.yaml` más dos ediciones de llamada. La migración a 13.x queda diferida hasta cerrar P5-1l y subir iOS a 14.0.
