# SPEC 03-P3-8 — Estado leído/no leído en notificaciones (P3-8)

> **Status:** Implemented
> **Depends on:** SPEC 03-P3-3 (notificaciones navegables), SPEC 01-P1-7 (normalización de error parsing)
> **Date:** 2026-11-28
> **Objective:** Distinguir visualmente las notificaciones leídas y no leídas en la lista y marcar una notificación como leída al abrir su detalle, persistiendo el estado en backend mediante un endpoint por item (reutilizando el servicio `markAsRead` ya existente).

---

### 0. Evaluación de pila (grill-me)

| Componente | Estado actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Backend Laravel (`NotificationService::markAsRead`) | Existe pero no expuesto en `Api\NotificationController` | Recomendada (sin cambio mayor) | Bajo | Medio | 0.25 día | Exponer `GET read-notification/{id}` reutilizando el servicio |
| `flutter_riverpod` (`notificationList`, `commonRepoProvider`) | Ya usados en lista/detalle | Sin cambio | Bajo | Medio | — | Invalidar `notificationList` tras marcar como leída |
| `auto_route` | `NotificationDetailsRoute(notification:)` | Sin cambio | Bajo | Bajo | — | Detalle pasa de `ConsumerWidget` a `ConsumerStatefulWidget` |

---

### 1. Contexto y problema

- **Problema:** La lista no distingue leídas/no leídas. El detalle no marca como leída. El backend solo ofrece `markAllNotificationsAsRead` (`/read-notifications`), no por item, y Flutter llama a la URI con typo (`/read-nitifications`), que el backend ya no atiende (404).
- **Motivación:** `.analisis/plan_accion.md` P3-8; `.analisis/revision_funcional.md` (notificaciones sin estado leído/no leído).
- **Alcance:** Backend: `Super-Admin/app/Http/Controllers/Api/NotificationController.php`, `Super-Admin/routes/api.php`. Flutter: `_api_config.dart`, `_common_repository.dart`, `_notification_model.dart`, `notification_list_view.dart`, `notification_details_view.dart`, test unitario/widget. No se añade badge en home (fuera de alcance).

---

### 2. Objetivos

- Objetivo 1: Mostrar visualmente en la lista las notificaciones no leídas (título en negrita + indicador primario) y las leídas (título normal + texto atenuado).
- Objetivo 2: Al abrir el detalle de una notificación no leída, marcarla como leída en backend y refrescar la lista.
- Objetivo 3: Corregir el typo del endpoint “mark all” (`/read-nitifications` → `/read-notifications`).
- Objetivo 4: Exponer `markAsRead` por item en el backend (`GET /read-notification/{id}`).
- Objetivo 5: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde (existentes + casos nuevos).

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Landlord/Tenant | Abre la lista de notificaciones | Ve no leídas con estilo destacado y leídas atenuadas |
| Landlord/Tenant | Abre el detalle de una no leída | Se marca como leída en backend y la lista se actualiza al volver |
| Landlord/Tenant | Abre el detalle de una ya leída | No se realiza llamada de marcado |
| Backend | `GET /read-notification/{id}` | Marca la notificación del usuario autenticado como leída |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |

---

### 4. Requisitos funcionales

#### Grupo A — Modelo de datos
- RF-A1: Añadir a `UserNotification` un getter puro `bool get isUnread => id != null && readAt == null;`.
- RF-A2: No modificar el parsing JSON existente; `readAt` ya se parsea.

#### Grupo B — Backend (exponer markAsRead por item)
- RF-B1: En `NotificationController` añadir método `read(string $id)` que obtenga la notificación del usuario autenticado (`auth()->user()->notifications()->findOrFail($id)`), invoque `NotificationService::markAsRead($notification)` y responda `200` con `{"message": "Marked as read successfully"}` (o equivalente).
- RF-B2: Registrar ruta `Route::get('read-notification/{id}', [Api\NotificationController::class, 'read'])->name('read-notification');` dentro del grupo autenticado (junto a `read-notifications`).
- RF-B3: No cambiar `markAllRead` ni su ruta.

#### Grupo C — Corrección del typo “mark all”
- RF-C1: Cambiar `DAPIEndpoints.markAllNotificationAsRead` de `/read-nitifications` a `/read-notifications`.

#### Grupo D — Endpoint y repositorio Flutter por item
- RF-D1: Añadir a `DAPIEndpoints` `static String markNotificationAsRead(String id) => '/read-notification/$id';`.
- RF-D2: Añadir a `CommonRepository` método:
  ```dart
  Future<Either<String, String>> markNotificationAsRead(String id) async { ... }
  ```
  con el mismo patrón null-safe que `markAllNotificationsAsRead` (GET, auth header, `Either.success`/`Either.failure`).

#### Grupo E — Distinción visual en la lista
- RF-E1: En `_buildNotificationTile`, calcular `final isUnread = data.isUnread;` (con guardia para skeleton: `data.id != null`).
- RF-E2: Si `isUnread`: título con `fontWeight: FontWeight.w700` y un indicador primario (punto o badge) a la izquierda; subtítulo con color por defecto.
- RF-E3: Si leída: título con `fontWeight: FontWeight.w400` (o normal) y color atenuado (`colorScheme.onSurfaceVariant` o `secondary`); sin indicador.
- RF-E4: Mantener layout, estilos base, skeleton loading y `onTap` existentes; solo se añade el estilo condicional.

#### Grupo F — Marcado como leída en el detalle
- RF-F1: Convertir `NotificationDetailsView` de `ConsumerWidget` a `ConsumerStatefulWidget` (o equivalente con `initState`).
- RF-F2: En `initState`, si `widget.notification.isUnread` y `widget.notification.id != null`, invocar `commonRepoProvider.markNotificationAsRead(id)` de forma asíncrona.
- RF-F3: Si la llamada es exitosa, invalidar `notificationList` (`ref.invalidate(notificationList)` / `ref.refresh`).
- RF-F4: Si falla, no bloquear la lectura ni mostrar error (silencioso); el estado se sincroniza en el siguiente refresh.
- RF-F5: Si ya está leída, no realizar la llamada.

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firma de `UserNotification`, repositorios y rutas existentes sin cambios breaking; solo se añaden miembros.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): el estado leído/no leído se expone como getter puro en el modelo para tests sin BuildContext.
- RNF-5 (alcance): no se añade badge de no leídas en home ni deep-link (fuera de alcance; posible P3-9).

---

### 6. Flujos principales

#### Flujo 1: Distinción visual
1. La lista carga notificaciones.
2. Para cada item se evalúa `isUnread` (`id != null && readAt == null`).
3. Los no leídos se renderizan destacados; los leídos, atenuados.

#### Flujo 2: Marcar como leída al abrir detalle
1. El usuario toca una notificación no leída.
2. Se navega al detalle (`push`).
3. En `initState` del detalle, si es no leída, se llama `markNotificationAsRead(id)`.
4. Si éxito, se invalida `notificationList`.
5. Al volver, la lista refleja el estado leído.

#### Flujo 3: Notificación ya leída
1. El usuario abre una notificación con `readAt != null`.
2. No se realiza llamada de marcado.
3. El detalle se muestra normalmente.

---

### 7. Flujos alternativos / casos de error

- Si `userRepositoryProvider` aún carga en el detalle, el rol se resuelve como en P3-3 (sin cambios).
- Si la llamada de marcado falla (red/404), no se muestra error; el item seguirá “no leído” hasta el siguiente refresh.
- Skeleton tiles (`id == null`) no se consideran no leídos (evita estilos erróneos durante carga).
- Si el id no pertenece al usuario, el backend responde 404 y la app lo trata como fallo silencioso.

---

### 8. Modelo de datos / contratos

#### 8.1 Backend
- `Super-Admin/app/Http/Controllers/Api/NotificationController.php`: añadir método `read(string $id)`.
- `Super-Admin/routes/api.php`: añadir `Route::get('read-notification/{id}', [Api\NotificationController::class, 'read'])->name('read-notification');`.

#### 8.2 Flutter — archivos modificados
- `lib/app/core/static/api_config/_api_config.dart`: corregir `markAllNotificationAsRead` → `/read-notifications`; añadir `markNotificationAsRead(String id)`.
- `lib/app/data/models/common/_notification_model.dart`: añadir getter `isUnread`.
- `lib/app/data/repositories/common/_common_repository.dart`: añadir `markNotificationAsRead(String id)`.
- `lib/app/pages/common/notifications/notification_list_view.dart`: estilo condicional por `isUnread`.
- `lib/app/pages/common/notifications/notification_details_view.dart`: convertir a `ConsumerStatefulWidget`; marcar como leída en `initState`.

#### 8.3 Archivo nuevo de test
- `test/notification_p3_8_test.dart` (getter `isUnread` + widget test del tile leído/no leído si viable).

---

### 9. Criterios de aceptación

- [x] CA-1: `UserNotification.isUnread` retorna `true` solo si `id != null && readAt == null`.
- [x] CA-2: `UserNotification.isUnread` retorna `false` si `readAt != null` o `id == null`.
- [x] CA-3: La lista aplica estilo destacado a no leídas y atenuado a leídas (verificado por widget test o inspección).
- [x] CA-4: Skeleton tiles no se marcan como no leídos.
- [x] CA-5: `NotificationDetailsView` es `ConsumerStatefulWidget` y marca como leída solo si `isUnread && id != null`.
- [x] CA-6: Tras marcar con éxito, se invalida `notificationList`.
- [x] CA-7: Si ya está leída, no se llama a `markNotificationAsRead`.
- [x] CA-8: Si la llamada falla, no se muestra error y la lectura no se bloquea.
- [x] CA-9: `DAPIEndpoints.markAllNotificationAsRead` == `/read-notifications` (typo corregido).
- [x] CA-10: `DAPIEndpoints.markNotificationAsRead(id)` == `/read-notification/$id`.
- [x] CA-11: Backend expone `GET /read-notification/{id}` y marca la notificación del usuario autenticado.
- [x] CA-12: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-13: `fvm flutter test` en verde (existentes + casos nuevos).

---

### 10. Fuera de alcance

- Badge/contador de no leídas en el icono de notificaciones del home → posible P3-9.
- Deep-link a entidades relacionadas mediante `url` → fase futura.
- Marcado por item desde la propia lista (sin abrir detalle) → no se requiere.
- Tests PHPUnit del nuevo endpoint → fuera del alcance de esta spec (solo Flutter).

---

### 11. Riesgos y dependencias

- **Riesgo:** El codegen/ruta backend con id UUID; mitigación: usar `string $id` y `findOrFail` dentro de las notificaciones del usuario (evita binding implícito).
- **Riesgo:** Invalidar `notificationList` mientras el detalle está montado no afecta al detalle (no lo observa).
- **Dependencia:** Requiere desplegar el cambio backend para que el marcado persista; sin backend, la llamada falla silenciosamente y el estado no persiste.

---

### 12. Plan de implementación (alto nivel)

- Fase 1 (Backend): Añadir método `read` en `NotificationController` y ruta `read-notification/{id}`.
- Fase 2 (Flutter config): Corregir typo de `markAllNotificationAsRead`; añadir `markNotificationAsRead`.
- Fase 3 (Modelo): Añadir getter `isUnread` en `UserNotification`.
- Fase 4 (Repositorio): Añadir `markNotificationAsRead` en `CommonRepository`.
- Fase 5 (Lista): Aplicar estilo condicional por `isUnread`.
- Fase 6 (Detalle): Convertir a `ConsumerStatefulWidget`; marcar como leída en `initState` e invalidar lista.
- Fase 7 (Tests): Añadir `test/notification_p3_8_test.dart`.
- Fase 8: `fvm flutter analyze` + `fvm flutter test`.

---

### 13. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: backend expone markAsRead por item; typo corregido; disparador en detalle; estilo A; sin badge en home; tests Flutter A).