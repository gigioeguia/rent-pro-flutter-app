# SPEC 03-P3-5 — Corregir contacto previo en Contact Us (P3-5)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01-P1-7 (normalización de error parsing)
> **Date:** 2026-11-28
> **Objective:** En `ContactUsView`, el `ChatBubbleData` del `previousMessage` debe usar el remitente real del mensaje anterior en lugar del remitente del mensaje actual, para que el agrupamiento temporal (`showTimeGroup`) detecte correctamente los cambios de remitente.

---

### 0. Evaluación de pila (grill-me)

| Componente | Estado actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `sender` de `previousMessage` reutiliza `sender` del mensaje actual | `contact_us_view.dart:110` | Obligatoria | Bajo | Medio (agrupamiento temporal incorrecto) | 0.25 día | Calcular remitente del mensaje anterior de forma independiente |
| Lógica de resolución de remitente inline (`user?.id == senderId ? 'user' : 'admin'`) | sin función pura | Recomendada | Bajo | Medio (testabilidad) | 0.25 día | Extraer `resolveSender({userId, senderId})` estático en `ContactUsView` |
| `showTimeGroup` en `_chat_bubble.dart` | sin cambios | Sin cambio | Bajo | — | — | Reutilizar predicado existente; solo corregir el dato de entrada |

---

### 1. Contexto y problema

- **Problema:** En `ContactUsView` (líneas 108-140), al construir cada `ChatMessageItem`, se calcula `sender` para el mensaje actual (`user?.id == chatData.senderId ? 'user' : 'admin'`) y se reutiliza ese mismo valor para el `previousMessage` (línea 139: `sender: sender`). Como consecuencia, el `ChatBubbleData` del mensaje anterior siempre reporta el remitente del mensaje actual. En `_chat_bubble.dart`, `showTimeGroup` compara `previousMessage!.sender != chatData.sender`; al ser siempre iguales, la comparación de cambio de remitente nunca se cumple y el agrupamiento temporal (mostrar timestamp al cambiar de remitente) no funciona.
- **Motivación:** `.analisis/revision_funcional.md` (`contact_us_view.dart:108-140`: remitente anterior mal asignado) y `.analisis/deuda_tecnologica.md` (UX/estado).
- **Alcance:** `lib/app/pages/common/contact_us/contact_us_view.dart` (vista) y `test/contact_us_p3_5_test.dart` (nuevo). No se tocan `_chat_bubble.dart`, modelos, repositorios, backend ni i18n.

---

### 2. Objetivos

- Objetivo 1: El `ChatBubbleData` del `previousMessage` reporta el remitente real del mensaje anterior (`user` si `userId == previousSenderId`, `admin` en caso contrario).
- Objetivo 2: El `ChatBubbleData` del mensaje actual sigue reportando su remitente (sin regresión).
- Objetivo 3: La lógica de resolución de remitente se expone como función estática pura y testeable.
- Objetivo 4: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde.

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Usuario (tenant/landlord) | Abre Contact Us y revisa el historial de chat | Los timestamps se muestran al cambiar de remitente (agrupamiento correcto) |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |

---

### 4. Requisitos funcionales

#### Grupo A — Lógica pura

- RF-A1: Añadir método estático puro en `ContactUsView`:
  ```dart
  static String resolveSender({int? userId, int? senderId}) {
    return userId == senderId ? 'user' : 'admin';
  }
  ```
- RF-A2: El método no tiene efectos secundarios ni depende de `BuildContext`/estado.
- RF-A3: La semántica coincide exactamente con el código original (`user?.id == chatData.senderId ? 'user' : 'admin'`), incluyendo el caso `null == null` → `'user'`.

#### Grupo B — Vista

- RF-B1: En el `itemBuilder`, calcular `sender` para el mensaje actual mediante `ContactUsView.resolveSender(userId: user?.id, senderId: chatData.senderId)`.
- RF-B2: Calcular `previousSender` para el mensaje anterior (si existe) mediante `ContactUsView.resolveSender(userId: user?.id, senderId: previousMessage.senderId)`; si no existe mensaje anterior, `previousMessage` es `null`.
- RF-B3: El `ChatBubbleData` del mensaje actual usa `sender: sender`.
- RF-B4: El `ChatBubbleData` del mensaje anterior usa `sender: previousSender` (corrección del bug).
- RF-B5: No modificar `showTimeGroup`, `_chat_bubble.dart`, la lista reversed, el `ListView.reverse`, ni los callbacks de descarga.

#### Grupo C — Tests

- RF-C1: Añadir `test/contact_us_p3_5_test.dart` con casos para `resolveSender`:
  - userId == senderId (no null) → `'user'`
  - userId != senderId → `'admin'`
  - userId null, senderId no null → `'admin'`
  - userId no null, senderId null → `'admin'`
  - userId null, senderId null → `'user'` (semántica original)

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firma de `ContactUsView` y call sites sin cambios; `ChatMessageItem` y `ChatBubbleData` sin cambios.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): la resolución de remitente se expone como función estática pura para tests unitarios sin provider ni IO.
- RNF-5 (alcance): no se tocan modelos, repositorios, backend, i18n ni `_chat_bubble.dart`.

---

### 6. Flujos principales

#### Flujo 1: Historial con cambio de remitente

1. El backend retorna la lista de mensajes (chronological).
2. La vista la invierte (`reversed`) y el `ListView` es `reverse: true`.
3. Para cada mensaje se calcula `sender` (actual) y `previousSender` (mensaje anterior en la lista invertida).
4. `ChatMessageItem` recibe `previousMessage` con el remitente correcto.
5. `showTimeGroup` compara remitentes reales y muestra el timestamp al cambiar de remitente.

#### Flujo 2: Mensaje sin anterior

1. Si `index == 0` (primer elemento de la lista invertida), `previousMessage` es `null`.
2. `ChatMessageItem.previousMessage` es `null` y `showTimeGroup` es `true` (muestra timestamp).

---

### 7. Flujos alternativos / casos de error

- Si el usuario no está autenticado (`user == null`), todos los mensajes se clasifican como `'admin'` (semántica original, sin cambios).
- Si `senderId` es `null` en algún mensaje, la comparación `userId == null` puede dar `'user'` solo si `userId` también es `null`; caso límite documentado (RF-A3).

---

### 8. Modelo de datos / contratos

#### 8.1 Archivo modificado

- `lib/app/pages/common/contact_us/contact_us_view.dart`

#### 8.2 Cambios en la clase

- Método nuevo: `static String resolveSender({int? userId, int? senderId})` en `ContactUsView`.
- En el `itemBuilder`: reemplazar `final sender = user?.id == chatData.senderId ? 'user' : 'admin';` por:
  ```dart
  final sender = ContactUsView.resolveSender(
    userId: user?.id,
    senderId: chatData.senderId,
  );
  final previousSender = previousMessage == null
      ? null
      : ContactUsView.resolveSender(
          userId: user?.id,
          senderId: previousMessage.senderId,
        );
  ```
- En el `ChatBubbleData` del mensaje anterior, cambiar `sender: sender` por `sender: previousSender!` (previousSender no es null en esa rama).

#### 8.3 Sin cambios en

- `_chat_bubble.dart` (`showTimeGroup`, `ChatMessageItem`, `ChatBubbleData`), modelos, repositorios, backend, i18n, navegación, call sites.

#### 8.4 Archivo nuevo de test

- `test/contact_us_p3_5_test.dart`

---

### 9. Criterios de aceptación

- [x] CA-1: `resolveSender(userId: 1, senderId: 1)` retorna `'user'`.
- [x] CA-2: `resolveSender(userId: 1, senderId: 2)` retorna `'admin'`.
- [x] CA-3: `resolveSender(userId: null, senderId: 5)` retorna `'admin'`.
- [x] CA-4: `resolveSender(userId: 1, senderId: null)` retorna `'admin'`.
- [x] CA-5: `resolveSender(userId: null, senderId: null)` retorna `'user'` (semántica original).
- [x] CA-6: En la vista, el `ChatBubbleData` del `previousMessage` usa el remitente del mensaje anterior (verificado por inspección del código).
- [x] CA-7: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-8: `fvm flutter test` en verde (existentes + casos nuevos).

---

### 10. Fuera de alcance

- Cambios en `_chat_bubble.dart` o en `showTimeGroup`.
- Cambios en modelos, repositorios, backend o i18n.
- Tests de widget del agrupamiento (solo lógica pura).
- Ajuste de la dirección de comparación (lista reversed + ListView reverse) — comportamiento existente, fuera de alcance.

---

### 11. Riesgos y dependencias

- **Riesgo:** Si `resolveSender` se define con firma distinta a la usada en la vista, el analyze falla. Mitigación: firma exacta `{int? userId, int? senderId}`.
- **Riesgo:** El método debe ser `static` para ser invocable desde el test sin instanciar la vista (que requiere `ConsumerState`). Mitigación: declarar `static`.
- **Dependencia:** Ninguna bloqueante.

---

### 12. Plan de implementación (alto nivel)

- Fase 1: Añadir `resolveSender` estático en `ContactUsView`.
- Fase 2: En el `itemBuilder`, calcular `sender` y `previousSender` con `resolveSender`.
- Fase 3: Corregir `sender: sender` → `sender: previousSender!` en el `ChatBubbleData` del mensaje anterior.
- Fase 4: Añadir `test/contact_us_p3_5_test.dart` con los 5 casos.
- Fase 5: `fvm flutter analyze` + `fvm flutter test`.

---

### 13. Verificación manual (pendiente — CA opcional)

**Pasos:**
1. Abrir Contact Us en emulador con historial de chat que alterne remitentes (usuario/admin).
2. Verificar que el timestamp se muestra al cambiar de remitente.
3. Verificar que mensajes consecutivos del mismo remitente no repiten el timestamp dentro de 60s.

**Evidencia a registrar:** captura de la conversación (opcional).

---

### 14. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: alcance mínimo (solo sender de previousMessage); función pura `resolveSender({userId, senderId})` estática en `ContactUsView`; semántica original preservada (null==null → 'user'); 5 tests unitarios; `_chat_bubble.dart`, modelos, repositorios, backend e i18n fuera de alcance).