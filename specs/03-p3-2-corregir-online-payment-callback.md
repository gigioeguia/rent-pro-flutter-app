# SPEC 03-P3-2 — Corregir callback de online payment (P3-2)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01-P1-7 (normalización de error parsing)
> **Date:** 2026-11-28
> **Objective:** Evitar que el callback de pago online se dispare en cargas intermedias del WebView, disparándolo únicamente cuando la URL final contiene `status=success`/`status=failed`, y evitar múltiples pops mediante un guard.

---

### 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `flutter_inappwebview` (^6.1.5) | Sin cambio | No recomendada (actualizar) | Bajo | Bajo | — | Mantener versión; no se requiere migración para este spec. |
| `fdevs_fitkit` (Either) | Sin cambio | No recomendada (actualizar) | Bajo | Bajo | — | Reutilizar `Either.success`/`Either.failure` existentes. |

---

### 1. Contexto y problema

- **Problema:** En `OnlinePaymentView`, `onLoadStart: (_, url) => _handlePaymentComplete(url)` se ejecuta en **cada** navegación del WebView. `_handlePaymentComplete` invoca `widget.onPayment` (conectado a `ctx.router.maybePop`) cuando `status=success/failed` **y** dispara `Either.failure('Invalid payment URL')` cuando `url == null || url.path.isEmpty` (cargas iniciales/intermedias). Esto provoca pops prematuros, cierres con resultado erróneo y múltiples disparos.
- **Motivación:** `.analisis/revision_funcional.md` (online payment callback en cargas intermedias) y `.analisis/deuda_tecnologica.md` (UX/estado).
- **Alcance:** `lib/app/pages/common/pages/online_payment/_online_payment_view.dart` y su test unitario. No se tocan `_shared_widgets.dart` ni los call sites (contrato preservado).

---

### 2. Objetivos

- Objetivo 1: El callback `onPayment` se dispara **solo** cuando la URL final contiene `status=success` o `status=failed`.
- Objetivo 2: Cargas intermedias / URL null / URL vacía → no-op (sin disparar `onPayment` ni `Either.failure`).
- Objetivo 3: Guard `_paymentHandled` evita múltiples disparos/pops.
- Objetivo 4: `OnlinePaymentView` dispone correctamente `pullToRefreshController` (sin leak).
- Objetivo 5: Lógica de decisión extraída como función estática pura y testeable.
- Objetivo 6: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde.

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Tenant/Landlord | Completa un pago online (renta, depósito, suscripción) | La vista de pago se cierra una sola vez con el resultado correcto |
| Tenant/Landlord | El gateway hace redirects intermedios | No se cierra la vista ni se dispara el callback |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |

---

### 4. Requisitos funcionales

#### Grupo A — Trigger y filtro (vista)
- RF-A1: Mantener `onLoadStart: (_, url) => _handlePaymentComplete(url)` como trigger (responsive, evita flash de la página final).
- RF-A2: `_handlePaymentComplete(WebUri? url)` consulta el guard `_paymentHandled`; si ya está en `true`, retorna sin hacer nada.
- RF-A3: Llamar a `resolvePaymentResult(url)`; si retorna `null`, retorna sin disparar (no-op).
- RF-A4: Si retorna un `Either`, setear `_paymentHandled = true` **antes** de invocar `widget.onPayment?.call(result)`.

#### Grupo B — Lógica pura
- RF-B1: Añadir método estático puro:
  ```dart
  static Either<String, String>? resolvePaymentResult(Uri? url) {
    final _status = url?.queryParameters['status'];
    if (_status == 'success') {
      return Either.success('Payment completed successfully.');
    }
    if (_status == 'failed') {
      final _message = url?.queryParameters['message'];
      return Either.failure(_message ?? 'Payment failed successfully.');
    }
    return null;
  }
  ```
- RF-B2: Eliminar la rama `Either.failure('Invalid payment URL')` para `url == null || url.path.isEmpty` (ahora no-op vía `null`).
- RF-B3: El método no tiene efectos secundarios ni depende de `BuildContext`/estado.

#### Grupo C — Lifecycle
- RF-C1: Añadir campo `bool _paymentHandled = false;` en `_OnlinePaymentViewState`.
- RF-C2: Añadir `dispose()` override:
  ```dart
  @override
  void dispose() {
    pullToRefreshController.dispose();
    super.dispose();
  }
  ```
- RF-C3: No alterar `onLoadStop`/`onProgressChanged`/`onWebViewCreated` ni la construcción de la URL.

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firma de `OnlinePaymentView` y de `onPayment` (`void Function(Either<String, String> result)?`) sin cambios; call sites en `_shared_widgets.dart` y vistas de pago sin modificar.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): la decisión de resultado se expone como función estática pura para tests unitarios sin WebView.
- RNF-5 (alcance): no se toca `onReceivedError` ni se añade manejo de errores de red (diferido).

---

### 6. Flujos principales

#### Flujo 1: Pago exitoso
1. El gateway redirige a la URL final con `?status=success`.
2. `onLoadStart` dispara `_handlePaymentComplete`.
3. Guard `_paymentHandled == false` → `resolvePaymentResult` retorna `Either.success`.
4. Se setea `_paymentHandled = true` y se invoca `onPayment(success)`.
5. `handleOnlinePayment` recibe success → dispara `PaymentsEvent.modified` (si no es suscripción) y retorna `true`.
6. Se muestra `PaymentStatusView` de éxito.

#### Flujo 2: Pago fallido
1. Redirect final con `?status=failed&message=...` (o sin `message`).
2. `resolvePaymentResult` retorna `Either.failure(message ?? default)`.
3. Una sola invocación de `onPayment(failure)`; la vista se cierra una vez.
4. `handleOnlinePayment` muestra `PaymentStatusView` de fallo con opción de reintento.

#### Flujo 3: Cargas intermedias
1. El gateway carga/redirige URLs sin `status` (o null/vacías).
2. `resolvePaymentResult` retorna `null` → no-op; la vista permanece abierta.

---

### 7. Flujos alternativos / casos de error

- Si el usuario cierra la vista manualmente (back) sin resultado, `handleOnlinePayment` recibe `null` y retorna `false` (comportamiento existente, sin cambios).
- Si `onLoadStart` se dispara más de una vez con `status` (p. ej. re-navegación), el guard `_paymentHandled` evita el segundo disparo.
- Si `url` es `null` o path vacío en una carga intermedia → no-op (no se dispara `failure`).

---

### 8. Modelo de datos / contratos

#### 8.1 Archivo modificado
- `lib/app/pages/common/pages/online_payment/_online_payment_view.dart`

#### 8.2 Cambios en la clase
- Campo nuevo: `bool _paymentHandled = false;` en `_OnlinePaymentViewState`.
- Método nuevo: `static Either<String, String>? resolvePaymentResult(Uri? url)`.
- Método modificado: `void _handlePaymentComplete(WebUri? url)` (guard + delegación).
- Método nuevo: `@override void dispose()`.

#### 8.3 Sin cambios en
- `_shared_widgets.dart` (`handleOnlinePayment`), vistas de pago (rent/deposit/subscription), modelos, repositorios, backend, i18n, navegación.

#### 8.4 Archivo nuevo de test
- `test/online_payment_p3_2_test.dart`

---

### 9. Criterios de aceptación

- [x] CA-1: `_handlePaymentComplete` no invoca `onPayment` cuando la URL no contiene `status` (incluidos null/vacío).
- [x] CA-2: `_handlePaymentComplete` invoca `onPayment` exactamente una vez cuando `status=success`/`failed` (guard verificado por inspección).
- [x] CA-3: `resolvePaymentResult` retorna `Either.success('Payment completed successfully.')` para `?status=success`.
- [x] CA-4: `resolvePaymentResult` retorna `Either.failure(message)` para `?status=failed&message=...` y `Either.failure('Payment failed successfully.')` si no hay `message`.
- [x] CA-5: `resolvePaymentResult` retorna `null` para URL sin `status`, `null`, URL vacía y `status` desconocido.
- [x] CA-6: `OnlinePaymentView` dispone `pullToRefreshController` en `dispose()`.
- [x] CA-7: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-8: `fvm flutter test` en verde (existentes + 7 casos nuevos).

---

### 10. Fuera de alcance

- Manejo de errores de red del WebView (`onReceivedError`) — diferido.
- Cambios en `_shared_widgets.handleOnlinePayment` o en los call sites de pago.
- Migración a otro paquete de WebView.
- Tests de widget del WebView (no hay infraestructura; se cubre la lógica pura).

---

### 11. Riesgos y dependencias

- **Riesgo:** Si el gateway retorna la URL final sin `status` (p. ej. cancelación), el callback no se dispara y el usuario debe cerrar manualmente → `handleOnlinePayment` retorna `false`. Mitigación: comportamiento ya existente; fuera de alcance de P3-2.
- **Riesgo:** `WebUri` implementa `Uri`, por lo que `resolvePaymentResult(Uri? url)` acepta `WebUri?` sin conversión. Verificado en el paquete (`class WebUri implements Uri`).
- **Dependencia:** Ninguna bloqueante.

---

### 12. Plan de implementación (alto nivel)

- Fase 1: Añadir campo `_paymentHandled` y `dispose()` en `_OnlinePaymentViewState`.
- Fase 2: Extraer `resolvePaymentResult(Uri? url)` estático.
- Fase 3: Reescribir `_handlePaymentComplete` con guard + delegación; eliminar rama "Invalid payment URL".
- Fase 4: Añadir `test/online_payment_p3_2_test.dart` con los 7 casos.
- Fase 5: `fvm flutter analyze` + `fvm flutter test`.

---

### 13. Verificación manual (pendiente — CA opcional)

**Pasos:**
1. Ejecutar un pago online real (renta o depósito) en emulador/dispositivo.
2. Observar que la vista de pago se cierra una sola vez al finalizar.
3. Verificar que durante los redirects del gateway no se cierra ni aparece `PaymentStatusView` prematuro.
4. Verificar que un pago fallido muestra el mensaje correcto y permite reintento.

**Evidencia a registrar:** captura de la secuencia (opcional).

---

### 14. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: trigger `onLoadStart` con filtro por `status`; no-op en null/vacío; guard `_paymentHandled`; dispose de `pullToRefreshController`; extracción de `resolvePaymentResult(Uri?)` estático; 7 tests unitarios; `onReceivedError` fuera de alcance).
