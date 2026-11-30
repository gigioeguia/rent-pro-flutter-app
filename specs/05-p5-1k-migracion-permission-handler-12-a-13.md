# SPEC 05 (P5-1k) — Migración `permission_handler` 12 → 13

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Migrar `permission_handler` de `^12.0.3` a `^13.0.2`, actualizando `compileSdk` a 37 (requerido por 13.x), sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`, y sin cambios de UX.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales (12.0.3 → 13.0.0 → 13.0.2), beneficio (soporte Android 17 / `ACCESS_LOCAL_NETWORK`, fix de `permanentlyDenied` con "Ask every time"), riesgo de regresión y costo real de la adaptación.

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `permission_handler` instalado | `12.0.3` (pubspec `^12.0.3`, sin override) |
| `permission_handler` latest estable | `13.0.2` (2026-09-04, min Flutter 3.x) |
| Línea 13.x disponible | `13.0.0` (2026-09-02), `13.0.1`, `13.0.2` |
| Archivos en `lib` que importan el paquete | 1 (`lib/app/services/permisson_handler/_permisson_handler.dart`) |
| Usos directos de `Permission`/`request()`/`openAppSettings()` | 1 archivo (`GlobalPermissionHandler`, enum `GlobalPermissions`: `camera`, `gallery`) |
| Consumidores de `GlobalPermissionHandler`/`globalPermissionHandler` | Ninguno (servicio exportado por `services.dart` pero sin uso directo en `lib`/`test`) |
| Tests que tocan permission_handler | Ninguno |
| `compileSdk` actual | `flutter.compileSdkVersion` = 36 (`android/app/build.gradle`) |
| Plataforma Android instalada | `android-37` disponible en `$ANDROID_HOME/platforms` |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` (`.fvmrc`, `pubspec` `sdk: ^3.14.0`) |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| Spike de compatibilidad (rama `spike/permission-handler-13`) | Bump a `^13.0.2` + `fvm flutter pub get` → resuelve `13.0.2`; `analyze --fatal-infos` 0 issues; `test` 517/517 verde; sin cambios de código |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `permission_handler` (runtime) | `^12.0.3` | `^13.0.2` | Obligatoria (este spec) | Bajo | Bajo | 1 día | Bump + compileSdk 37 + lockfile + docs |
| `permission_handler_android` (transitiva) | `13.0.1` | `14.1.1` | Sin cambio en código | Bajo | Bajo | — | Se resuelve automáticamente |
| `compileSdk` (Android) | `flutter.compileSdkVersion` (36) | `37` | Recomendada (este spec) | Bajo | Bajo | — | Requerido por `permission_handler 13` |
| `targetSdk` (Android) | `35` | sin cambio | Sin cambio | — | — | — | No requerido por 13.x |
| Mantener `12.0.3` | — | descartada | No recomendada | Medio | Bajo | — | Acumula deuda y queda desalineado con Android 17 |

### 0.3 Breaking changes relevantes (12.0.3 → 13.0.2)

1. **13.0.0**: breaking — Android `compileSdkVersion` ahora es `37`. La librería `permission_handler_android` se compila con 37.
2. **13.0.0**: añade soporte al nuevo permiso Android 17 `ACCESS_LOCAL_NETWORK`.
3. **13.0.2**: actualiza `permission_handler_android` a 14.1.0, que corrige el reporte de `permanentlyDenied` tras seleccionar "Ask every time" en los ajustes de Android (issue #1206). La documentación recomienda detectar la denegación permanente a partir del resultado de `request()`, ya que `status` no puede detectarla.
4. **No se observan cambios de API en Dart** que afecten el uso actual: `Permission.camera`, `Permission.photos`, `request()`, `PermissionStatus.isGranted/isRestricted/isPermanentlyDenied` y `openAppSettings()` permanecen.
5. El código actual ya usa el resultado de `request()` (`result.isRestricted || result.isPermanentlyDenied`), por lo que sigue el patrón recomendado por 13.0.2 sin cambios.

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1k | Migrar a `permission_handler 13.0.2` |
| `compileSdk` | Actualizar a `37` en `android/app/build.gradle` |
| Cambios de código | Ninguno (API compatible; patrón request-driven ya aplicado) |
| Pruebas | Sin tests nuevos (no existen para `GlobalPermissionHandler`); smoke manual en Android (cámara/galería) |
| Documentación de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |
| Rama y PR | Sí; rama `spec-05-p5-1k-migracion-permission-handler-12-a-13` + PR contra `main` |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `permission_handler 12.0.3`, mientras la línea soportada es `13.0.2`. La 12.x no incluye el fix de reporte de `permanentlyDenied` con "Ask every time" ni soporte a Android 17 (`ACCESS_LOCAL_NETWORK`), y queda desalineada con el compileSdk 37 que exige la 13.x.
- **Motivación:** Cumplir P5-1k del plan de acción: migrar el paquete, actualizar `compileSdk` a 37 y mantener `GlobalPermissionHandler` sin cambios de UX.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `permission_handler: ^12.0.3` → `permission_handler: ^13.0.2`.
  2. Regeneración de `pubspec.lock` (`fvm flutter pub get`).
  3. Verificación de `fvm flutter pub get --enforce-lockfile`.
  4. Actualización de `android/app/build.gradle`: `compileSdk = flutter.compileSdkVersion` → `compileSdk = 37`.
  5. Verificación de `fvm flutter analyze --fatal-infos` (0 issues) y `fvm flutter test` (verde).
  6. Actualización de `docs/dependency-overrides.md` (entrada P5-1k) y `.analisis/plan_accion.md` (marcar P5-1k implementado).
- **Alcance (OUT):** cambios en `GlobalPermissionHandler`/`requestPermission`; adopción de `ACCESS_LOCAL_NETWORK`; tests nuevos (P5-2); migración de otras dependencias (P5-1l…P5-1q); cambios de backend; cambios de UX.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `permission_handler: ^13.0.2`.
- Objetivo 2: `pubspec.lock` resuelve `permission_handler` a `13.0.2` (o compatible 13.x); `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 3: `android/app/build.gradle` con `compileSdk = 37`.
- Objetivo 4: `GlobalPermissionHandler` compila sin cambios contra 13.0.2 y mantiene su comportamiento (cámara/galería).
- Objetivo 5: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 6: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 7: Sin cambios en contratos con el backend ni en UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencia + compileSdk + verificación | `permission_handler` 13.0.2 resuelto y compilando |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual en Android (solicitud de permiso de cámara/galería, denegación y apertura de ajustes) | Comportamiento idéntico al baseline |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar en `pubspec.yaml` la línea `permission_handler: ^12.0.3` por `permission_handler: ^13.0.2`.
- RF-2: No modificar constraints de otras dependencias.
- RF-3: Regenerar `pubspec.lock` con `fvm flutter pub get` (sin `--enforce-lockfile` en local) y commitearlo.
- RF-4: Verificar reproducibilidad con `fvm flutter pub get --enforce-lockfile`.

### 4.2 Android (compileSdk)

- RF-5: En `android/app/build.gradle`, cambiar `compileSdk = flutter.compileSdkVersion` por `compileSdk = 37`.
- RF-6: No modificar `minSdk`, `targetSdk` ni la configuración de firma.

### 4.3 Código

- RF-7: No modificar `lib/app/services/permisson_handler/_permisson_handler.dart`; la API usada es compatible con 13.0.2 y ya sigue el patrón request-driven.

### 4.4 Documentación

- RF-8: Actualizar `docs/dependency-overrides.md` con la nueva versión resuelta (13.0.2) y la justificación (compileSdk 37, fix de `permanentlyDenied`).
- RF-9: Marcar P5-1k como implementado en `.analisis/plan_accion.md` (tabla de majors diferidos y sección de estado).

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso tras el commit del lockfile.
- RNF-4: Sin cambios en contratos con el backend ni en UX.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (1 línea).
  - `pubspec.lock` (regenerado por `pub get`).
  - `android/app/build.gradle` (compileSdk 36 → 37).
  - `docs/dependency-overrides.md` (entrada P5-1k).
  - `.analisis/plan_accion.md` (marcar P5-1k implementado).
- **Archivos que NO se modifican:**
  - `lib/app/services/permisson_handler/_permisson_handler.dart` (API compatible).
  - `test/` (sin tests de permission_handler).
  - `android/app/src/main/AndroidManifest.xml` (sin cambios de permisos).
- **Dependencias transitivas nuevas:** `permission_handler_android` 14.1.x, `permission_handler_apple` 9.5.x, `permission_handler_platform_interface` 4.4.x. No requieren configuración.
- **Riesgo de resolución:** `permission_handler 13.0.2` requiere `compileSdk 37` en el consumidor para evitar fallos de build; la plataforma `android-37` está instalada. El spike confirmó `analyze` y `test` en verde.

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `permission_handler: ^12.0.3` → `permission_handler: ^13.0.2`.
2. Ejecutar `fvm flutter pub get`.
3. Editar `android/app/build.gradle`: `compileSdk = flutter.compileSdkVersion` → `compileSdk = 37`.
4. Ejecutar `fvm flutter pub get --enforce-lockfile` (verificar reproducibilidad).
5. Ejecutar `fvm flutter analyze --fatal-infos` (esperado: 0 issues).
6. Ejecutar `fvm flutter test` (esperado: 517/517 verde).
7. Actualizar `docs/dependency-overrides.md` (entrada P5-1k).
8. Marcar P5-1k como implementado en `.analisis/plan_accion.md`.
9. Commit en rama `spec-05-p5-1k-migracion-permission-handler-12-a-13` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `permission_handler: ^13.0.2`. ✅
- CA-2: `pubspec.lock` resuelve `permission_handler` a `13.0.2` (o compatible 13.x). ✅
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ✅
- CA-4: `android/app/build.gradle` contiene `compileSdk = 37`. ✅
- CA-5: `fvm flutter analyze --fatal-infos` → 0 issues. ✅
- CA-6: `fvm flutter test` → todos en verde (517 baseline). ✅
- CA-7: Smoke manual en Android (solicitud de permiso de cámara/galería, denegación y apertura de ajustes) sin regresión. ⏳ (pendiente manual)
- CA-8: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1k implementado. ✅

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Fallo de build por `compileSdk` inferior (36 vs 37) | Media | Medio | Actualizar a 37 (CA-4); plataforma instalada |
| Cambio de comportamiento de `permanentlyDenied` en Android 13+ | Media | Bajo | Código usa resultado de `request()` (patrón recomendado); smoke manual CA-7 |
| Regresión en solicitud de cámara/galería | Baja | Medio | Smoke manual CA-7 |
| `compileSdk 37` no disponible en CI | Baja | Medio | Plataforma instalada localmente; documentar requisito |

## 10. Fuera de alcance

- Adopción de `ACCESS_LOCAL_NETWORK` ni otros permisos nuevos.
- Cambios en `GlobalPermissionHandler`/`requestPermission`.
- Tests nuevos (P5-2).
- Migración de otras dependencias (P5-1l…P5-1q).
- Cambios de `minSdk`/`targetSdk`/firma.
- Cambios de backend o de UX.

## 11. Verificación

```bash
fvm flutter pub get
fvm flutter pub get --enforce-lockfile
fvm flutter analyze --fatal-infos
fvm flutter test
```

Resultado esperado: `Changed 1 dependency!` (o equivalente), analyze 0 issues, 517/517 tests verdes.

---

**Decisión final de la evaluación:** la migración a `permission_handler` 13.0.2 es recomendable y de riesgo bajo porque (a) el único uso (`GlobalPermissionHandler`) es compatible sin cambios de código, (b) ya sigue el patrón request-driven recomendado por 13.0.2, (c) el spike confirmó `analyze --fatal-infos` 0 issues y 517/517 tests verdes, y (d) el compileSdk 37 está disponible y alinea la app con Android 17. La actualización de `compileSdk` a 37 es necesaria para evitar fallos de build con `permission_handler_android 14.1.x`.
path: specs/05-p5-1k-migracion-permission-handler-12-a-13.md