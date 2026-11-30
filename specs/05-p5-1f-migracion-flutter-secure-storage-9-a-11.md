# SPEC 05 (P5-1f) — Migración `flutter_secure_storage` 9 → 11

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`), SPEC 05 (P5-1c migración Riverpod 3), SPEC 05 (P5-1d migración auto_route 11), SPEC 05 (P5-1e migración infinite_scroll_pagination 6)
> **Date:** 2026-11-30
> **Objective:** Subir `flutter_secure_storage` de `^9.2.4` a `^10.3.4`, actualizando la configuración Android (Java 17, compileSdk 36) y manteniendo `SecureStorageService` con el constructor por defecto, dejando `fvm flutter analyze --fatal-infos` y `fvm flutter test` en verde sin romper contratos con el backend.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales (v9→v10→v11), beneficio (API soportada, alineación con Flutter 3.50 / minSdk 24) y riesgo de regresión.

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `flutter_secure_storage` instalado | `9.2.4` (pubspec `^9.2.4`, sin override) |
| Override/vendor relacionado | Ninguno (vendor solo `searchfield`) |
| `flutter_secure_storage` última en pub.dev | `11.0.0` (2026-08-06) |
| Archivos en `lib` que importan el paquete | 1 (`_secure_storage_service.dart`) |
| Consumidores de `SecureStorageService` | `main.dart`, `_api_http_client.dart`, `user_repository.dart`, `_sign_in_view_provider.dart`, `_global_overlay.dart` |
| APIs usadas | `FlutterSecureStorage()` (default), `read`, `write`, `delete`, `deleteAll` |
| `AndroidOptions` / `IOSOptions` / `webOptions` | No se usan (constructor por defecto) |
| Tests que tocan storage seguro | ~30+ usan `SecureStorageService.memory()`; ninguno importa el paquete directamente |
| Java actual | `VERSION_1_8` (`android/app/build.gradle`) |
| compileSdk actual | `flutter.compileSdkVersion` = 36 |
| minSdk actual | `flutter.minSdkVersion` = 24 |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `flutter_secure_storage` (runtime) | `^9.2.4` | `^10.3.4` | Obligatoria (este spec) | Medio | Alto | 2-3 días | Bump + lockfile |
| `AndroidOptions` (constructor) | default v9 | default v11 (RSA OAEP + AES-GCM, `migrateOnAlgorithmChange: true`) | Sin cambio en código | Bajo | Medio | — | Constructor por defecto se conserva |
| `encryptedSharedPreferences` | disponible (v9) | eliminado (v11) | No aplica | — | — | — | No se usa |
| `sharedPreferencesName` | disponible (v9) | eliminado (v11) | No aplica | — | — | — | No se usa (`storageNamespace` no requerido) |
| `read` / `write` / `delete` / `deleteAll` | v9 | v11 (sin cambio de firma) | Sin cambio | Bajo | Bajo | — | Sin cambios en `SecureStorageService` |
| Java (source/target) | 1.8 | 17 | Obligatoria | Medio | Medio | 0.25 d | Actualizar `build.gradle` |
| compileSdk | 36 (Flutter default) | 36 (v10) | Sin cambio | — | — | — | Sin cambios (Flutter default) |
| minSdk | 24 (Flutter default) | 24 (v11) | Sin cambio | — | — | — | Sin cambios |
| Override/vendor | ninguno | ninguno | Sin cambio | — | — | — | Sin cambios |
| Otros majors (google_fonts, etc.) | sin cambio | sin cambio | Fuera de alcance | — | — | — | Specs P5-1g…P5-1q |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `flutter_secure_storage 9.2.4`, mientras la línea soportada es `11.0.0`. La v9 usa algoritmos legacy (RSA PKCS1 + AES CBC) que fueron eliminados en v11; además, v10+ requiere Java 17 y compileSdk 36. Mantenerse en v9 acumula deuda de seguridad y bloquea la coherencia con el stack ya migrado (Flutter 3.50.1).
- **Motivación:** Cumplir P5-1f del plan de acción y alinear el almacenamiento seguro con el stack moderno. Aprovechar la migración automática de algoritmos (`migrateOnAlgorithmChange: true` por defecto) para no perder datos de usuarios existentes.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml` (`flutter_secure_storage: ^9.2.4` → `^10.3.4`) y regeneración de `pubspec.lock`.
  2. Actualización de `android/app/build.gradle`: `sourceCompatibility`/`jvmTarget` de `JavaVersion.VERSION_1_8` a `JavaVersion.VERSION_17` y `compileSdk = 36`.
  3. Verificación de que `SecureStorageService` compila sin cambios (constructor por defecto).
  4. Ejecución de `fvm flutter pub get --enforce-lockfile`.
  5. Actualización de `.analisis/plan_accion.md` (marcar P5-1f implementado) y `docs/dependency-overrides.md` (verificación).
- **Alcance (OUT):** migración de otros majors (P5-1g…P5-1q); cambios en `AndroidOptions` (se mantiene el constructor por defecto); widget/provider tests nuevos (P5-2); cobertura por módulo (P5-3); crash reporting (P5-4); backend Laravel/PHP.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `flutter_secure_storage: ^10.3.4`.
- Objetivo 2: `pubspec.lock` resuelve `flutter_secure_storage 11.0.0` (o compatible); `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 3: `android/app/build.gradle` con `sourceCompatibility`/`jvmTarget = JavaVersion.VERSION_17` y `compileSdk = 36`.
- Objetivo 4: `SecureStorageService` compila sin cambios funcionales (constructor por defecto).
- Objetivo 5: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 6: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 7: Sin cambios de contratos con el backend ni de UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencia y ajuste de build.gradle | Dependencia resuelta desde pub.dev, build Android funcional |
| Desarrollador | Mantiene constructor por defecto | Migración automática de algoritmos v9→v11 |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual de login/logout y persistencia de token | Comportamiento idéntico (o re-login aceptable) |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar `pubspec.yaml` `flutter_secure_storage: ^9.2.4` → `^10.3.4`.
- RF-2: Ejecutar `fvm flutter pub get` y commitear el `pubspec.lock` resultante.
- RF-3: Verificar `fvm flutter pub get --enforce-lockfile` exitoso.

### 4.2 Configuración Android

- RF-4: En `android/app/build.gradle`, cambiar `sourceCompatibility = JavaVersion.VERSION_1_8` → `JavaVersion.VERSION_17`.
- RF-5: En `android/app/build.gradle`, cambiar `jvmTarget = JavaVersion.VERSION_1_8` → `JavaVersion.VERSION_17`.
- RF-6: En `android/app/build.gradle`, cambiar `compileSdk = flutter.compileSdkVersion` → `compileSdk = 36`.
- RF-7: Verificar que `minSdk = flutter.minSdkVersion` (24) satisface el mínimo de v11 (24). Sin cambio.
- RF-8: Mantener `targetSdk = 35` (o actualizar a 36 si se requiere; fuera de alcance si no falla).

### 4.3 Verificación de código Dart

- RF-9: Confirmar que `SecureStorageService` compila sin cambios (constructor por defecto `const FlutterSecureStorage()`).
- RF-10: Confirmar que ningún consumidor usa APIs eliminadas (`encryptedSharedPreferences`, `sharedPreferencesName`, `readAll` con opciones, etc.).
- RF-11: No se modifican firmas ni comportamiento de `SecureStorageService`.

### 4.4 Documentación

- RF-12: Actualizar `.analisis/plan_accion.md` marcando P5-1f como implementado.
- RF-13: Actualizar `docs/dependency-overrides.md` verificando que no se introdujeron overrides.

## 5. Requisitos no funcionales

- RNF-1 (compatibilidad): contratos de repositorios/providers preservados; sin cambios de endpoints ni de UX.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` → 0 issues; `fvm flutter test` en verde.
- RNF-3 (reproducibilidad): `fvm flutter pub get --enforce-lockfile` exitoso; sin override nuevo.
- RNF-4 (alcance): no se migran otros majors ni se toca código de negocio; no se añaden opciones explícitas a `FlutterSecureStorage`.
- RNF-5 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-6 (regresión): smoke manual de login/logout y persistencia de token (re-login aceptable si la migración falla).

## 6. Flujos principales

### Flujo 1: Bump de dependencia

1. Editar `pubspec.yaml` → `flutter_secure_storage: ^10.3.4`.
2. `fvm flutter pub get`.
3. Verificar `fvm flutter pub get --enforce-lockfile`.
4. Commitear `pubspec.lock`.

### Flujo 2: Configuración Android

1. En `android/app/build.gradle`, actualizar `sourceCompatibility`/`jvmTarget` a `VERSION_17`.
2. Actualizar `compileSdk` a `37`.
3. Verificar `minSdk` (24) satisface el mínimo.
4. `fvm flutter build apk --debug` (o `--release`) para validar.

### Flujo 3: Verificación de código Dart

1. `fvm flutter analyze --fatal-infos` → 0.
2. `fvm flutter test` → todos en verde.

### Flujo 4: Validación final

1. `fvm flutter analyze --fatal-infos` → 0.
2. `fvm flutter test` → todos en verde.
3. `fvm flutter pub get --enforce-lockfile` → exitoso.
4. Smoke manual de login/logout y persistencia de token.

## 7. Flujos alternativos / casos de error

- Si la migración automática de algoritmos falla en un dispositivo → `resetOnError` (true por defecto) borra los datos y el usuario re-inicia sesión. Comportamiento aceptable (token/credenciales se reingresan).
- Si `compileSdk 36` no está disponible en el SDK local → instalar platform 37 o mantener 36 y documentar; pero v11 lo requiere.
- Si Java 17 no está instalado → configurar `JAVA_HOME` o instalar JDK 17.
- Si algún consumidor usa `encryptedSharedPreferences` (no es el caso) → migrar a `storageNamespace` o al constructor por defecto.
- Si el build release falla por minificación/obfuscación → revisar reglas de ProGuard/R8 (fuera de alcance si no aparece).

## 8. Modelo de datos / contratos

### Archivos a modificar

| # | Archivo | Cambio |
|---|---------|--------|
| 1 | `pubspec.yaml` | `flutter_secure_storage: ^9.2.4` → `^10.3.4` |
| 2 | `pubspec.lock` | regenerado |
| 3 | `android/app/build.gradle` | `sourceCompatibility`/`jvmTarget` → `VERSION_17`; `compileSdk` → 37 |
| 4 | `.analisis/plan_accion.md` | marcar P5-1f implementado |
| 5 | `docs/dependency-overrides.md` | verificación |

### Archivos sin cambios (verificados)

- `lib/app/services/secure_storage/_secure_storage_service.dart` — compila sin cambios.
- Consumidores (`main.dart`, `_api_http_client.dart`, `user_repository.dart`, `_sign_in_view_provider.dart`, `_global_overlay.dart`) — sin cambios.

### Clases/interfaces

- `SecureStorageService`: sin cambios de firma.
- `FlutterSecureStorage`: constructor por defecto conservado.

## 9. Criterios de aceptación

- [x] CA-1: `pubspec.yaml` contiene `flutter_secure_storage: ^10.3.4`.
- [x] CA-2: `pubspec.lock` resuelve `flutter_secure_storage 11.0.0` (o compatible); `fvm flutter pub get --enforce-lockfile` exitoso.
- [x] CA-3: `android/app/build.gradle` con `sourceCompatibility = JavaVersion.VERSION_17` y `jvmTarget = JavaVersion.VERSION_17`.
- [x] CA-4: `android/app/build.gradle` con `compileSdk = 36`.
- [x] CA-5: `fvm flutter analyze --fatal-infos` → 0 issues.
- [x] CA-6: `fvm flutter test` → todos en verde (517 baseline).
- [ ] CA-7: `fvm flutter build apk --debug` (o `--release`) exitoso. (Pendiente: entorno Gradle 8.10.2 < 9.3.1 requerido por Flutter 3.50.1; fuera de alcance de este spec.)
- [ ] CA-8: Smoke manual de login/logout y persistencia de token sin crash.
- [x] CA-9: No se introdujeron overrides ni cambios de contratos con backend.

## 10. Fuera de alcance

- Migración de otros majors (P5-1g…P5-1q).
- Cambios en `AndroidOptions` (se mantiene el constructor por defecto).
- Widget/provider tests nuevos (P5-2) y cobertura por módulo (P5-3).
- Crash reporting (P5-4) y documentación de arquitectura (P5-5).
- Backend Laravel/PHP/Redis/MySQL.

## 11. Riesgos y dependencias

- **Riesgo:** la migración automática de algoritmos puede fallar en dispositivos con Keystore corrupto → `resetOnError` borra datos y el usuario re-inicia sesión. Mitigación: aceptable (token/credenciales se reingresan).
- **Riesgo:** `compileSdk 36` puede no estar instalado en el SDK local → instalar platform 37 o documentar. Mitigación: CA-7.
- **Riesgo:** Java 17 puede no estar disponible en el entorno de build → configurar `JAVA_HOME`. Mitigación: CA-7.
- **Riesgo:** el lockfile regenerado puede introducir bumps transitivos no deseados → fijar versiones y documentar.
- **Dependencia:** P5-1b cerrado (Flutter 3.50.1 / `material_ui`) — prerequisito (minSdk 24).
- **Dependencia:** Fase 0-4 cerradas (CI, analyze 0, tests verdes) — baseline para medir regresiones.
- **Dependencia de seguimiento:** P5-1g…P5-1q consumen este spec como baseline de storage seguro v11.

## 12. Plan de implementación (alto nivel)

- Fase 1: Bump de dependencia + lockfile (RF-1…RF-3).
- Fase 2: Configuración Android (RF-4…RF-8).
- Fase 3: Verificación de código Dart (RF-9…RF-11).
- Fase 4: Documentación (RF-12…RF-13).
- Fase 5: Validación final (`analyze --fatal-infos`, `test`, `--enforce-lockfile`, build, smoke manual).

## 13. Preguntas abiertas

- (Resueltas en grill-me: target `^10.3.4` de pub.dev; constructor por defecto; Java 17; compileSdk 36; verificar minSdk; un PR con commits por etapa.)
- (Pendiente de implementación: confirmar que `flutter_secure_storage 11.0.0` no introduce cambios en la API de `read`/`write`/`delete`/`deleteAll`.)
- (Pendiente de implementación: decidir si el smoke manual (CA-8) se ejecuta en emulador Android o dispositivo físico.)
- (Pendiente de implementación: verificar que `docs/dependency-overrides.md` no requiera cambios tras el bump.)