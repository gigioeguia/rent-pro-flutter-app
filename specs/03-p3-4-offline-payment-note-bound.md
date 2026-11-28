# SPEC 03-P3-4 — Offline payment note bound (P3-4)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01-P1-7 (normalización de error parsing)
> **Date:** 2026-11-28
> **Objective:** Conectar el campo "Payment Note (Optional)" del formulario de pago offline al envío al backend, de modo que la nota ingresada por el usuario se incluya en la petición `payment_note`.

---

### 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `TextFormField` de nota sin controller/binding | — | Obligatoria | Bajo | Medio | 0.25 día | Añadir `paymentNoteController` en el notifier y bindear en la vista |
| `OfflinePaymentViewNotifier` sin dispose de controller | — | Obligatoria | Bajo | Bajo | 0.1 día | `dispose()` del controller |
| `manageOfflinePayment` ya soporta `paymentNote` | — | Sin cambio | Bajo | — | — | Reutilizar parámetro existente |
| Normalización (trim + null si vacío) | — | Recomendada | Bajo | Bajo | 0.1 día | Extraer `normalizePaymentNote` estático |
| Tests (función pura + captura repo) | — | Recomendada | Bajo | Medio | 0.25 día | `test/offline_payment_p3_4_test.dart` |

---

### 1. Contexto y problema

- **Problema:** En `OfflinePaymentView`, el `TextFormField` de "Payment Note (Optional)" (líneas 235-251) no tiene `controller` ni binding. El `OfflinePaymentViewNotifier` no expone estado de nota y su `handleFormSubmit` no pasa `paymentNote` a `_repo.manageOfflinePayment`. Como consecuencia, la nota ingresada por el usuario nunca llega al backend, aunque el repositorio ya soporte el campo `payment_note`.
- **Motivación:** `.analisis/revision_funcional.md` (nota de pago no se envía) y `.analisis/deuda_tecnologica.md` (UX/estado).
- **Alcance:** `lib/app/pages/common/pages/offline_payment/_offline_payment_view.dart` y `lib/app/pages/common/pages/offline_payment/_offline_payment_view_provider.dart`. El repositorio, modelos, backend e i18n no se tocan.

---

### 2. Objetivos

- Objetivo 1: El `TextFormField` de nota queda bindeado a un `TextEditingController` del notifier.
- Objetivo 2: `handleFormSubmit` envía la nota (normalizada) al repositorio mediante `paymentNote`.
- Objetivo 3: La nota se normaliza (`trim()` y `null` si queda vacía) mediante una función estática pura y testeable.
- Objetivo 4: El controller se dispone correctamente en `dispose()`.
- Objetivo 5: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde.

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Tenant/Landlord | Ingresa una nota en el pago offline y presiona PAY | La nota llega al backend en `payment_note` |
| Tenant/Landlord | Deja la nota vacía o solo espacios | Se envía `payment_note` null (sin nota) |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |

---

### 4. Requisitos funcionales

#### Grupo A — Provider
- RF-A1: Añadir campo `late final paymentNoteController = TextEditingController();` en `OfflinePaymentViewNotifier`.
- RF-A2: En `handleFormSubmit`, pasar `paymentNote: normalizePaymentNote(paymentNoteController.text)` a `_repo.manageOfflinePayment`.
- RF-A3: Implementar `@override void dispose()` que llame `paymentNoteController.dispose()` y luego `super.dispose()`.
- RF-A4: Añadir método estático puro:
  ```dart
  static String? normalizePaymentNote(String? raw) {
    final _trimmed = raw?.trim();
    if (_trimmed == null || _trimmed.isEmpty) return null;
    return _trimmed;
  }
  ```
- RF-A5: El método no tiene efectos secundarios ni depende de `BuildContext`/estado.

#### Grupo B — Vista
- RF-B1: Bindear `controller: controller.paymentNoteController` en el `TextFormField` de nota.
- RF-B2: Mantener label, hint, `maxLines: 3`, padding y estilo existentes sin cambios.
- RF-B3: No añadir validator ni límite de longitud (nota opcional).

#### Grupo C — Repositorio
- RF-C1: Sin cambios. `manageOfflinePayment` ya acepta `String? paymentNote` y lo envía como `payment_note` en el `FormData`.

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firma de `OfflinePaymentView` y call sites sin cambios; `handleFormSubmit` mantiene su firma (`invoiceId`, `paymentType`) y sigue retornando `Either<String, String>`.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): la normalización se expone como función estática pura para tests unitarios sin IO ni provider.
- RNF-5 (alcance): no se tocan modelos, repositorios, backend ni i18n.

---

### 6. Flujos principales

#### Flujo 1: Pago con nota
1. El usuario escribe una nota en el campo "Payment Note (Optional)".
2. Al presionar PAY, `handleFormSubmit` lee `paymentNoteController.text`, normaliza (trim) y pasa `paymentNote` al repositorio.
3. El repositorio incluye `payment_note` en el `FormData` y envía la petición.
4. El backend recibe y persiste la nota.

#### Flujo 2: Pago sin nota
1. El usuario deja el campo vacío o solo espacios.
2. `normalizePaymentNote` retorna `null`.
3. El repositorio envía `payment_note: null` (sin nota).

---

### 7. Flujos alternativos / casos de error

- Si el usuario ingresa solo espacios, se trata como sin nota (`null`).
- Si el campo contiene texto con espacios alrededor, se envía trimmed.
- Si el provider se dispone antes de enviar, el controller se dispone sin crash (`dispose()` null-safe vía override).

---

### 8. Modelo de datos / contratos

#### 8.1 Archivos modificados
- `lib/app/pages/common/pages/offline_payment/_offline_payment_view_provider.dart`
- `lib/app/pages/common/pages/offline_payment/_offline_payment_view.dart`

#### 8.2 Cambios en la clase (provider)
- Campo nuevo: `late final paymentNoteController = TextEditingController();` en `OfflinePaymentViewNotifier`.
- Método modificado: `handleFormSubmit` pasa `paymentNote: normalizePaymentNote(paymentNoteController.text)`.
- Método nuevo: `static String? normalizePaymentNote(String? raw)`.
- Método nuevo/override: `@override void dispose()`.

#### 8.3 Sin cambios en
- Repositorio (`manageOfflinePayment` ya soporta `paymentNote`), modelos, backend, i18n, navegación, call sites.

#### 8.4 Archivo nuevo de test
- `test/offline_payment_p3_4_test.dart`

---

### 9. Criterios de aceptación

- [x] CA-1: El `TextFormField` de nota está bindeado a `controller.paymentNoteController`.
- [x] CA-2: `handleFormSubmit` pasa `paymentNote` normalizado al repositorio.
- [x] CA-3: `normalizePaymentNote(null)` retorna `null`.
- [x] CA-4: `normalizePaymentNote('')` y `normalizePaymentNote('   ')` retornan `null`.
- [x] CA-5: `normalizePaymentNote('  hello  ')` retorna `'hello'`.
- [x] CA-6: Test repo-level captura el campo `payment_note` con valor trimmed cuando se pasa una nota.
- [x] CA-7: Test repo-level captura `payment_note` null/ausente cuando no se pasa nota.
- [x] CA-8: El controller se dispone en `dispose()` sin crash.
- [x] CA-9: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-10: `fvm flutter test` en verde (existentes + casos nuevos).

---

### 10. Fuera de alcance

- Validación de longitud o formato de la nota.
- Cambios en el repositorio o backend (ya soportan `payment_note`).
- Tests de widget del formulario (solo lógica pura + captura repo).
- Migración a Riverpod `ref.onDispose` (P4-2).

---

### 11. Riesgos y dependencias

- **Riesgo:** Si el controller no se dispone, leak menor. Mitigación: override `dispose()` siguiendo el patrón de `tenant_manage_maintenance`.
- **Riesgo:** `handleFormSubmit` usa `selectedMethod!` y `paymentReceipt!`; si se llama sin estado válido, lanza. Mitigación: la vista ya valida el formulario antes de invocar; fuera de alcance de este spec.
- **Dependencia:** Ninguna bloqueante.

---

### 12. Plan de implementación (alto nivel)

- Fase 1: Añadir `paymentNoteController` y `normalizePaymentNote` en el notifier; override `dispose()`.
- Fase 2: Conectar `paymentNote` en `handleFormSubmit`.
- Fase 3: Bindear controller en el `TextFormField` de la vista.
- Fase 4: Añadir `test/offline_payment_p3_4_test.dart` (función pura + captura repo).
- Fase 5: `fvm flutter analyze` + `fvm flutter test`.

---

### 13. Verificación manual (pendiente — CA opcional)

**Pasos:**
1. Abrir un pago offline en emulador/dispositivo.
2. Escribir una nota en "Payment Note (Optional)" y presionar PAY.
3. Verificar (logs/backend) que `payment_note` llega con el texto trimmed.
4. Repetir dejando la nota vacía y verificar que no se envía nota (o se envía null).

**Evidencia a registrar:** captura del request o del registro backend (opcional).

---

### 14. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: controller en provider + binding en vista; trim + null si vacío; sin validator ni max length; función pura `normalizePaymentNote` + test repo-level de captura; alcance solo vista + provider).