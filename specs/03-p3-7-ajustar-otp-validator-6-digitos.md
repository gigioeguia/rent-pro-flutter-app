# SPEC 03-P3-7 — Ajustar OTP validator a 6 dígitos (P3-7)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0)
> **Date:** 2026-11-28
> **Objective:** Corregir el validador del campo OTP en `OtpVerificationView` para que exija los 6 dígitos que declara `Pinput` (length: 6), rechazando entradas de 1 a 5 caracteres.

---

### 0. Evaluación de pila (grill-me)

| Componente | Estado actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `OtpVerificationView` validador inline `value.length < 4` | Acepta 4+ caracteres | Obligatoria | Medio | Medio (envío de OTP incompleto al backend) | 0.05 día | Cambiar umbral a `< 6` |
| `Pinput` con `length: 6` | Correcto | Sin cambio | — | — | — | Mantener |
| `OTPVerificationViewNotifier.handleOTPSubmit` | No valida longitud | No recomendada (fuera de alcance) | Bajo | Bajo | — | Hallazgo separado; validación permanece en la vista |
| Tests de OTP | Ausentes | Diferida | Bajo | Bajo | 0.1 día | Añadir test del validador (CA-5) |

---

### 1. Contexto y problema

- **Problema:** En `lib/app/pages/auth/otp_verification/otp_verification_view.dart` (líneas 128-136), el validador del `Pinput` rechaza solo entradas con menos de 4 caracteres (`value.length < 4`), mientras el campo declara `length: 6`. Esto permite enviar al backend un OTP de 4 o 5 dígitos, generando errores de validación tardíos y una UX engañosa. Hallazgo de `.analisis/revision_funcional.md` (`otp_verification_view.dart:102,128-136`: validador acepta 4+ caracteres cuando Pinput es de 6) y tarea P3-7 del `.analisis/plan_accion.md`.
- **Motivación:** Alinear la validación del cliente con la longitud real del código (6 dígitos) para bloquear el envío de códigos incompletos antes de llamar al backend.
- **Alcance:** Únicamente el validador inline en `otp_verification_view.dart`. No se toca el provider, los modelos, los repositorios, el backend ni i18n. Se añade un test unitario del validador.

---

### 2. Objetivos

- Objetivo 1: Cambiar la condición `value.length < 4` a `value.length < 6` en el validador de `Pinput`.
- Objetivo 2: Mantener el mensaje de error existente (`context.t.form.otp.errors.invalid`) para entradas incompletas.
- Objetivo 3: Añadir un test que verifique que valores de 1 a 5 caracteres son inválidos y 6 caracteres son válidos.
- Objetivo 4: `fvm flutter analyze` con 0 issues y `fvm flutter test` en verde.

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|-------|--------|-----------|
| Usuario (landlord/tenant) | Ingresa un OTP de 1 a 5 dígitos y pulsa "Continue" | El formulario no se envía; se muestra el error de OTP inválido |
| Usuario (landlord/tenant) | Ingresa los 6 dígitos del OTP y pulsa "Continue" | El formulario se envía al backend |
| Desarrollador | Aplica el cambio | `fvm flutter analyze` en verde; test unitario verde |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |

---

### 4. Requisitos funcionales

#### Grupo A — Vista

- RF-A1: En `OtpVerificationView`, el validador de `Pinput` debe rechazar valores con longitud menor a 6 (`value.length < 6`).
- RF-A2: Debe mantener el rechazo de valores nulos o vacíos (ya existente: `value == null || value.isEmpty`).
- RF-A3: El mensaje de error para entrada incompleta sigue siendo `context.t.form.otp.errors.invalid`.
- RF-A4: No modificar `Pinput` (length: 6), el controller, el provider ni el flujo de submit/resend.

#### Grupo B — Tests

- RF-B1: Añadir `test/otp_validator_p3_7_test.dart` que ejercite la lógica del validador (función pura extraída o equivalente) y verifique:
  - `null` → inválido (required).
  - `''` → inválido (required).
  - `'1'`…`'12345'` → inválido (invalid).
  - `'123456'` → válido (null).
- RF-B2: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde.

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firmas públicas de la vista y del provider sin cambios; solo se ajusta el umbral y se extrae (si aplica) una función pura para testear.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): la lógica del validador debe ser testeable sin `BuildContext`; si se extrae como función pura, aceptar el código OTP y devolver un bool/enum.
- RNF-5 (alcance): diff limitado a `otp_verification_view.dart` y el nuevo archivo de test.

---

### 6. Flujos principales

#### Flujo 1: OTP incompleto

1. El usuario abre la pantalla de verificación OTP.
2. Ingresa 4 dígitos en el `Pinput`.
3. Pulsa "Continue".
4. `FormWrapper.validate` invoca el validador, que devuelve `context.t.form.otp.errors.invalid`.
5. El formulario no se envía; se muestra el error bajo el campo.

#### Flujo 2: OTP completo

1. El usuario ingresa los 6 dígitos del OTP.
2. Pulsa "Continue".
3. El validador devuelve `null`.
4. `handleFormSubmit` invoca `controller.handleOTPSubmit(email, saveToken: ...)`.
5. Si el backend acepta, se ejecuta `widget.onComplete()`.

---

### 7. Flujos alternativos / casos de error

- Si el usuario ingresa 0 caracteres y pulsa "Continue", el validador devuelve el mensaje de requerido (`context.t.form.otp.errors.required`).
- Si el usuario pega un código de más de 6 caracteres, `Pinput` (length: 6) lo trunca; el validador acepta únicamente exactamente 6.
- Si el backend rechaza un OTP de 6 dígitos, el error se muestra en `otp_field` vía `handleOTPSubmit` (sin cambios).

---

### 8. Modelo de datos / contratos

#### 8.1 Archivo modificado

- `lib/app/pages/auth/otp_verification/otp_verification_view.dart`
  - Validador de `Pinput`: cambiar `value.length < 4` a `value.length < 6`.

#### 8.2 Archivo nuevo de test

- `test/otp_validator_p3_7_test.dart` (RF-B1). Para testear sin `BuildContext`, se recomienda extraer la lógica a una función pura (p. ej. `bool isOtpValid(String? value)`) en el mismo archivo o en un helper; si se mantiene inline, el test documenta el comportamiento esperado por inspección y se limita a la constante 6. Decisión final en el grilling: extraer función pura mínima si facilita el test.

#### 8.3 Sin cambios en

- `OTPVerificationViewNotifier` (provider), `UserRepository.submitOtp`, modelos, backend, i18n, navegación, call sites.

---

### 9. Criterios de aceptación

- [x] CA-1: En `otp_verification_view.dart`, el validador rechaza entradas de 1 a 5 caracteres (`value.length < 6`).
- [x] CA-2: En `otp_verification_view.dart`, el validador acepta exactamente 6 caracteres (`null`).
- [x] CA-3: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-4: `fvm flutter test` en verde, incluyendo `test/otp_validator_p3_7_test.dart`.
- [ ] CA-5 (manual, pendiente): Abrir la pantalla OTP en emulador, ingresar 4 dígitos y verificar que no se envía; ingresar 6 dígitos y verificar que se envía.

---

### 10. Fuera de alcance

- Validación de longitud en el provider (`handleOTPSubmit`) o en `UserRepository.submitOtp`. Hallazgo separado; la validación permanece en la vista.
- Cambios en `Pinput` (length ya es 6).
- Widget tests de la vista OTP (P5-2).
- Tests de integración con backend.
- Refactor del contador de reenvío o del manejo de errores del provider.

---

### 11. Riesgos y dependencias

- **Riesgo:** Si se extrae una función pura para testear, debe mantenerse mínima y sin dependencias de `BuildContext` para no ampliar el diff. Mitigación: preferir constante inline + test de la constante si la extracción complica.
- **Riesgo:** La validación solo en la vista no protege contra llamadas directas al provider; mitigado por el backend, que valida la longitud del OTP.
- **Dependencia:** SPEC 00 (Fase 0) implementado para ejecutar `fvm flutter analyze` en CI.
- **Dependencia:** FVM con Flutter 3.35.0 / Dart 3.9.0 (P0-2) para reproducibilidad.

---

### 12. Plan de implementación (alto nivel)

- Fase 1: Editar `otp_verification_view.dart` — cambiar `value.length < 4` a `value.length < 6`.
- Fase 2: Extraer (si aplica) función pura del validador y crear `test/otp_validator_p3_7_test.dart`.
- Fase 3: Ejecutar `fvm flutter analyze` y confirmar 0 issues.
- Fase 4: Ejecutar `fvm flutter test` y confirmar verde.
- Fase 5: Validación manual en emulador (CA-5) y captura antes/después.
- Fase 6: Commit `fix: require 6 digits in OTP validator (P3-7)`.

---

### 13. Verificación manual (pendiente — CA-5)

**Pasos:**
1. Compilar y ejecutar en emulador (`fvm flutter run`).
2. Abrir la pantalla de verificación OTP (registro o recuperación de contraseña).
3. Ingresar 4 dígitos y pulsar "Continue": verificar que no se envía y aparece el error de OTP inválido.
4. Ingresar los 6 dígitos correctos y pulsar "Continue": verificar que se envía y completa el flujo.

**Evidencia a registrar:** captura del error con 4 dígitos (opcional).

---

### 14. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: alcance limitado al validador de la vista; extracción de función pura solo si facilita el test; provider/backend fuera de alcance; CA manual pendiente).