# SPEC 05 (P5-1j) — Migración `pinput` 5 → 7

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Migrar `pinput` de `^5.0.1` a `^7.0.0`, alineándolo con `material_ui` (ya adoptado en P5-1b), sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`, y sin cambios de UX.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales (5.0.2 → 6.0.0 → 7.0.0), beneficio (alineación con `material_ui` y eliminación de la copia congelada de `package:flutter/material.dart`), riesgo de regresión y costo real de la adaptación.

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `pinput` instalado | `5.0.2` (pubspec `^5.0.1`, sin override) |
| `pinput` latest estable | `7.0.0` (2026-08-24, min Flutter 3.44 / Dart 3.12) |
| Línea 6.x disponible | `6.0.2` (2026-01-04, sobre `package:flutter/material.dart`) |
| Archivos en `lib` que importan el paquete | 1 (`lib/app/pages/auth/otp_verification/otp_verification_view.dart`) |
| Usos directos de `Pinput`/`PinTheme` | 1 archivo (campo OTP de 6 dígitos en `OtpVerificationView`) |
| Tests que tocan pinput | `test/otp_validator_p3_7_test.dart` (función pura `validateOtpLength`; sin widget test) |
| `material_ui` instalado | `1.11.1` (directo) |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` (`.fvmrc`, `pubspec` `sdk: ^3.14.0`) |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| Spike de compatibilidad (rama `spike/pinput-7`) | Bump a `^7.0.0` + `fvm flutter pub get` → resuelve `7.0.0`; `analyze --fatal-infos` 0 issues; `test` 517/517 verde; sin cambios de código |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `pinput` (runtime) | `^5.0.1` | `^7.0.0` | Obligatoria (este spec) | Bajo | Bajo | 1 día | Bump + lockfile + docs |
| `material_ui` (dependencia) | `1.11.1` | sin cambio | Sin cambio | — | — | — | Ya satisface `^1.0.0` |
| `cupertino_ui` (transitiva de 7.0.0) | no declarada | transitiva | Sin cambio en código | Bajo | Bajo | — | Se resuelve automáticamente |
| Línea 6.x (`6.0.2`) | — | descartada | No recomendada | Bajo | Bajo | — | Permanece sobre `package:flutter/material.dart` (congelado); no aporta alineación con `material_ui` y queda una versión intermedia |
| Mantener `5.0.2` | — | descartada | No recomendada | Medio | Bajo | — | Acumula deuda y queda desalineado con el stack `material_ui` |

### 0.3 Breaking changes relevantes (5.0.2 → 7.0.0)

1. **7.0.0 migra de `package:flutter/material.dart` a `material_ui`**: la copia en SDK está congelada y programada para eliminación (`flutter/flutter#184093`, `#172942`). Corrige "No Material widget found" en Flutter 3.47 para apps que usan `material_ui` (`debugCheckHasMaterial` compara por tipo exacto).
2. **7.0.0 requiere Flutter ≥ 3.44.0 y Dart ≥ 3.12.0** (piso que declara `material_ui`). El proyecto cumple (3.50.1 / 3.14.0).
3. **No se observan cambios de API en `Pinput`/`PinTheme`** que afecten el uso actual: `length`, `controller`, `defaultPinTheme`, `focusedPinTheme`, `errorPinTheme`, `forceErrorState`, `errorText`, `errorBuilder` y `validator` permanecen. `copyDecorationWith` mantiene su firma (`border`, `color`, etc.).
4. **6.0.0/6.0.1** solo añaden features (`hintLocales`, `showErrorWhenFocused`, `onTapUpOutside`, `onFocus` en Semantics, fix de borrado en iOS); no son breaking. Se descartan por ser la línea intermedia sobre `material.dart`.

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1j | Migrar a `pinput 7.0.0` |
| Alcance de cambios de código | Solo bump + lockfile + docs; sin cambios de UX ni adopción de features nuevas |
| Pruebas | Sin widget tests nuevos; `fvm flutter test` verde (517 baseline) + smoke manual de OTP |
| Documentación de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |
| Rama y PR | Sí; rama `spec-05-p5-1j-migracion-pinput-5-a-7` + PR contra `main` |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `pinput 5.0.2`, cuya UI se construye sobre `package:flutter/material.dart`. Tras P5-1b el proyecto ya migró a `material_ui` 1.11.1 para `ThemeData`/inputs, por lo que la copia en SDK queda congelada y `debugCheckHasMaterial` no reconoce un `Scaffold` de `material_ui` (issue #237). Mantener 5.0.2 acumula deuda y deja la app en una línea no alineada.
- **Motivación:** Cumplir P5-1j del plan de acción: migrar el paquete a la primera línea alineada con `material_ui` (7.0.0), sin romper analyze ni tests, y sin cambios de UX.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `pinput: ^5.0.1` → `pinput: ^7.0.0`.
  2. Regeneración de `pubspec.lock` (`fvm flutter pub get`).
  3. Verificación de `fvm flutter pub get --enforce-lockfile`.
  4. Verificación de `fvm flutter analyze --fatal-infos` (0 issues) y `fvm flutter test` (verde).
  5. Actualización de `docs/dependency-overrides.md` (entrada P5-1j) y `.analisis/plan_accion.md` (marcar P5-1j implementado).
- **Alcance (OUT):** adopción de features nuevas de pinput 7 (`showErrorWhenFocused`, `onTapUpOutside`, `hintLocales`); widget/provider tests nuevos (P5-2); migración de otras dependencias (P5-1k…P5-1q); cambios de backend; cambios de UX.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `pinput: ^7.0.0`.
- Objetivo 2: `pubspec.lock` resuelve `pinput 7.0.0` (o compatible 7.x); `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 3: `OtpVerificationView` compila sin cambios contra 7.0.0 y mantiene su comportamiento (campo de 6 dígitos, validación `validateOtpLength`, temas de pin).
- Objetivo 4: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 5: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 6: Sin cambios en contratos con el backend ni en UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencia y verificación | `pinput` 7.0.0 resuelto y compilando |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual de la pantalla OTP (render, ingreso de 6 dígitos, validación, submit, resend) | Comportamiento idéntico al baseline |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar en `pubspec.yaml` la línea `pinput: ^5.0.1` por `pinput: ^7.0.0`.
- RF-2: No modificar constraints de `material_ui` ni de otras dependencias.
- RF-3: Regenerar `pubspec.lock` con `fvm flutter pub get` (sin `--enforce-lockfile` en local) y commitearlo.
- RF-4: Verificar reproducibilidad con `fvm flutter pub get --enforce-lockfile`.

### 4.2 Código

- RF-5: No modificar `lib/app/pages/auth/otp_verification/otp_verification_view.dart` ni su provider; la API usada (`Pinput`, `PinTheme`, `copyDecorationWith`) es compatible con 7.0.0.
- RF-6: Mantener `validateOtpLength` y el enum `OtpValidation` sin cambios (cubiertos por `test/otp_validator_p3_7_test.dart`).

### 4.3 Documentación

- RF-7: Actualizar `docs/dependency-overrides.md` con la nueva versión resuelta (7.0.0) y la justificación (alineación con `material_ui`).
- RF-8: Marcar P5-1j como implementado en `.analisis/plan_accion.md` (tabla de majors diferidos y sección de estado).

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso tras el commit del lockfile.
- RNF-4: Sin cambios en el tamaño de bundle perceptibles.
- RNF-5: Sin cambios en contratos con el backend ni en UX.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (1 línea).
  - `pubspec.lock` (regenerado por `pub get`).
  - `docs/dependency-overrides.md` (entrada P5-1j).
  - `.analisis/plan_accion.md` (marcar P5-1j implementado).
- **Archivos que NO se modifican:**
  - `lib/app/pages/auth/otp_verification/otp_verification_view.dart` (API compatible).
  - `lib/app/pages/auth/otp_verification/_otp_verification_view_provider.dart`.
  - `test/otp_validator_p3_7_test.dart`.
  - `android/`, `ios/` (sin cambios nativos).
- **Dependencias transitivas nuevas:** `cupertino_ui` (requerida por `pinput` 7.0.0). No requiere configuración.
- **Riesgo de resolución:** `pinput` 7.0.0 requiere `material_ui ^1.0.0` y `cupertino_ui ^1.0.0`; el proyecto ya tiene `material_ui 1.11.1`, por lo que no hay conflicto. El spike lo confirmó.

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `pinput: ^5.0.1` → `pinput: ^7.0.0`.
2. Ejecutar `fvm flutter pub get`.
3. Ejecutar `fvm flutter pub get --enforce-lockfile` (verificar reproducibilidad).
4. Ejecutar `fvm flutter analyze --fatal-infos` (esperado: 0 issues).
5. Ejecutar `fvm flutter test` (esperado: 517/517 verde).
6. Actualizar `docs/dependency-overrides.md` (entrada P5-1j).
7. Marcar P5-1j como implementado en `.analisis/plan_accion.md`.
8. Commit en rama `spec-05-p5-1j-migracion-pinput-5-a-7` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `pinput: ^7.0.0`. ✅
- CA-2: `pubspec.lock` resuelve `pinput` a `7.0.0` (o compatible 7.x). ✅
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ✅
- CA-4: `fvm flutter analyze --fatal-infos` → 0 issues. ✅
- CA-5: `fvm flutter test` → todos en verde (517 baseline). ✅
- CA-6: Smoke manual de la pantalla OTP (render, ingreso de 6 dígitos, validación, submit, resend) sin regresión. ⏳ (pendiente manual)
- CA-7: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1j implementado. ✅

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Incompatibilidad silenciosa de `PinTheme`/`copyDecorationWith` con `material_ui` | Baja | Medio | Spike ya compiló y analizó en verde; smoke manual CA-6 |
| Herencia de `material_ui` `ThemeData` altera colores/bordes del pin | Media | Bajo | Smoke manual CA-6; revertir si hay regresión visual |
| `cupertino_ui` transitivo introduce conflictos futuros | Baja | Bajo | Documentado; se puede declarar explícitamente si se necesita |
| Regresión en validación OTP (6 dígitos) | Baja | Medio | `test/otp_validator_p3_7_test.dart` sigue verde (CA-5) |

## 10. Fuera de alcance

- Adopción de features nuevas de pinput 7 (`showErrorWhenFocused`, `onTapUpOutside`, `hintLocales`).
- Widget/provider tests nuevos (P5-2).
- Migración de otras dependencias (P5-1k…P5-1q).
- Bump de SDK Flutter/Dart (P5-1b, ya aplicado).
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

**Decisión final de la evaluación:** la migración a `pinput` 7.0.0 es recomendable y de riesgo bajo porque (a) el proyecto ya está en `material_ui` 1.11.1, (b) la 7.0.0 es la primera línea que migra a `material_ui` y corrige "No Material widget found" en Flutter 3.47, (c) el único uso (`OtpVerificationView`) es compatible sin cambios de código, y (d) el spike confirmó `analyze --fatal-infos` 0 issues y 517/517 tests verdes. La línea 6.x se descarta por ser intermedia y permanecer sobre `package:flutter/material.dart` (congelado).
path: specs/05-p5-1j-migracion-pinput-5-a-7.md