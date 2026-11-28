# SPEC 03-P3-3 — Notificaciones navegables (P3-3)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01-P1-7 (normalización de error parsing)
> **Date:** 2026-11-28
> **Objective:** Hacer navegables las notificaciones de la lista: al tocar una notificación se abre una pantalla de detalle que muestra el mensaje completo y la fecha de creación, reemplazando el placeholder actual. Se extrae la resolución del mensaje por rol como función pura y testeable.

---

### 0. Evaluación de pila (grill-me)

| Componente | Estado actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| `auto_route` (^10.2.4) + codegen | Generación de rutas con args tipados | Recomendada (sin cambio) | Bajo | Medio | 0.25 día | Añadir argumento `UserNotification notification` a `NotificationDetailsRoute`; regenerar con `make build` |
| `fdevs_fitkit` (Either/formatDate) | Sin cambio | No recomendada (actualizar) | Bajo | Bajo | — | Reutilizar `formatDate` y patrones existentes |
| `flutter_riverpod` | `userRepositoryProvider` para rol | Sin cambio | Bajo | Bajo | — | La vista de detalle lee el rol desde el provider (como la lista) |

---

### 1. Contexto y problema

- **Problema:** En `notification_list_view.dart` (`_buildNotificationTile`, líneas 123-167) los tiles no tienen `onTap`: las notificaciones no son navegables. `notification_details_view.dart` (líneas 17-59) es un placeholder con texto fijo ("Your rent is due…") y no recibe datos. El criterio de la Fase 3 es "Detalle real".
- **Motivación:** `.analisis/revision_funcional.md` (notificaciones sin navegación; detalle placeholder) y `.analisis/deuda_tecnologica.md` (UX/estado).
- **Alcance:** `lib/app/pages/common/notifications/notification_list_view.dart`, `lib/app/pages/common/notifications/notification_details_view.dart`, la ruta `NotificationDetailsRoute` (codegen) y un test unitario + widget test. No se tocan repositorios, backend, i18n ni el endpoint `markAllNotificationsAsRead`.

---

### 2. Objetivos

- Objetivo 1: Tocar una notificación abre `NotificationDetailsView` mediante `push` (la lista queda en el back stack).
- Objetivo 2: `NotificationDetailsView` muestra el mensaje completo resuelto por rol y la fecha de creación formateada, en lugar del placeholder.
- Objetivo 3: La resolución del mensaje por rol se extrae como función pura y testeable (`resolveMessage`).
- Objetivo 4: `NotificationDetailsView` deja de ser `StatelessWidget` placeholder y pasa a `ConsumerWidget` que recibe `UserNotification` por argumento de ruta.
- Objetivo 5: `fvm flutter analyze` 0 issues y `fvm flutter test` en verde (existentes + casos nuevos).

---

### 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Landlord/Tenant | Toca una notificación en la lista | Se abre el detalle con el mensaje completo y la fecha |
| Landlord/Tenant | Pulsa back desde el detalle | Vuelve a la lista (push, no replace) |
| CI | `fvm flutter analyze` + `fvm flutter test` | 0 issues; tests en verde |
| QA | Revisión manual del flujo | Detalle real, sin placeholder |

---

### 4. Requisitos funcionales

#### Grupo A — Navegación desde la lista

- RF-A1: En `_buildNotificationTile`, envolver el `ListTile` (o su `Column`) en un `InkWell`/`GestureDetector` o usar `ListTile.onTap` que invoque `context.router.push(NotificationDetailsRoute(notification: data))`.
- RF-A2: Pasar la instancia `UserNotification data` recibida por el builder (no re-consultar el provider).
- RF-A3: Mantener el layout, estilos y skeleton loading actuales; solo se añade el `onTap`.

#### Grupo B — Vista de detalle

- RF-B1: Cambiar la firma a `const NotificationDetailsView({super.key, required this.notification})` con campo `final UserNotification notification;`.
- RF-B2: Convertir la clase de `StatelessWidget` a `ConsumerWidget` para leer `userRepositoryProvider` y resolver el rol.
- RF-B3: AppBar con título = mensaje resuelto (o "N/A" si null) y subtítulo = fecha formateada con el patrón `'dd MMM, yyyy - hh:mm a'` (igual que la lista).
- RF-B4: Body con `SingleChildScrollView` + `Padding` que muestre el mensaje completo (`Text` con `bodyLarge`, como el placeholder actual pero con el texto real).
- RF-B5: Si el mensaje es null, mostrar "N/A" (consistente con la lista).

#### Grupo C — Lógica pura

- RF-C1: Añadir método estático puro en `NotificationDetailsView`:
  ```dart
  static String? resolveMessage(UserNotification notification, bool isTenant) {
    return isTenant ? notification.data?.tenantMsg : notification.data?.landlordMsg;
  }
  ```
- RF-C2: El método no tiene efectos secundarios ni depende de `BuildContext`/estado.
- RF-C3: La vista usa `resolveMessage(notification, isTenant)` para el título y el cuerpo.

#### Grupo D — Ruta (codegen)

- RF-D1: Modificar `NotificationDetailsView` para que acepte `required UserNotification notification`; auto_route regenerará `NotificationDetailsRoute` con el argumento.
- RF-D2: Ejecutar `make build` para regenerar `app_routes.gr.dart`.
- RF-D3: No cambiar las dos registraciones de la ruta en `app_routes.dart` (landlord y tenant shells); siguen apuntando a `NotificationDetailsRoute.page`.

---

### 5. Requisitos no funcionales

- RNF-1 (compatibilidad): firma de `UserNotification` y de los repositorios sin cambios; solo se añade un argumento a la vista/ruta.
- RNF-2 (calidad): `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` en verde.
- RNF-3 (estilo): nombres en inglés; comentarios en español solo si aportan valor.
- RNF-4 (testabilidad): la resolución del mensaje se expone como método estático puro para tests unitarios sin BuildContext; la vista se cubre con un widget test.
- RNF-5 (alcance): no se añade marcado por item ni estado leído/no leído (ver P3-8).

---

### 6. Flujos principales

#### Flujo 1: Apertura de detalle
1. El usuario toca una notificación en la lista.
2. Se invoca `context.router.push(NotificationDetailsRoute(notification: data))`.
3. Se abre `NotificationDetailsView` con mensaje completo + fecha.
4. El usuario pulsa back y vuelve a la lista (push).

#### Flujo 2: Mensaje null
1. La notificación no tiene `data` o el mensaje del rol es null.
2. `resolveMessage` retorna null → la vista muestra "N/A" (título y cuerpo).

---

### 7. Flujos alternativos / casos de error

- Si `userRepositoryProvider` aún carga, `user?.role` es null → `isTenant` false → se muestra `landlordMsg` (mismo comportamiento que la lista).
- Si `createdAt` es null → se muestra "N/A" en el subtítulo (como la lista).
- Si auto_route no regenera correctamente, el build falla en compile-time (detección temprana).

---

### 8. Modelo de datos / contratos

#### 8.1 Archivos modificados
- `lib/app/pages/common/notifications/notification_list_view.dart` — añadir `onTap` en `_buildNotificationTile`.
- `lib/app/pages/common/notifications/notification_details_view.dart` — reemplazar placeholder por vista real; convertir a `ConsumerWidget`; añadir `resolveMessage`.

#### 8.2 Archivos generados
- `lib/app/routes/app_routes.gr.dart` — regenerado por `make build` (argumento `notification` en `NotificationDetailsRoute`).

#### 8.3 Sin cambios en
- `_notification_model.dart`, repositorios, backend, i18n, `app_routes.dart` (registraciones), `markAllNotificationsAsRead`.

#### 8.4 Archivo nuevo de test
- `test/notification_p3_3_test.dart`

---

### 9. Criterios de aceptación

- [x] CA-1: Tocar un tile invoca `push(NotificationDetailsRoute(notification: data))` (verificado por inspección / widget test).
- [x] CA-2: `NotificationDetailsView` es `ConsumerWidget` y recibe `required UserNotification notification`.
- [x] CA-3: `resolveMessage` retorna `tenantMsg` cuando `isTenant == true` y `landlordMsg` cuando `false`.
- [x] CA-4: `resolveMessage` retorna `null` cuando `data` es null o el mensaje del rol es null.
- [x] CA-5: La vista muestra el mensaje completo y la fecha formateada (widget test).
- [x] CA-6: No queda texto placeholder ("Your rent is due…", "Hi [Tenant's Name]…") en `notification_details_view.dart`.
- [x] CA-7: `fvm flutter analyze --fatal-infos` reporta 0 issues.
- [x] CA-8: `fvm flutter test` en verde (existentes + casos nuevos).

---

### 10. Fuera de alcance

- Estado leído/no leído y marcado por item → **P3-8** (tarea separada de Fase 3; requiere endpoint por notificación o reutilización de `markAllNotificationsAsRead`).
- Deep-link a entidades relacionadas (renta/propiedad/mantenimiento) mediante el campo `url` → fase futura.
- Acción "Clear all" / marcar todo como leído en la vista de detalle → no se duplica (vive en la lista).
- Tests de integración de navegación (go_router/auto_route) → no hay infraestructura; se cubre la lógica pura + widget test de la vista.

---

### 11. Riesgos y dependencias

- **Riesgo:** El codegen de auto_route con un argumento de tipo `UserNotification` (no primitivo) puede requerir que la clase sea importable desde `app_routes.gr.dart`; mitigación: `UserNotification` ya está exportado vía `models.dart` y usado en la vista. Verificar compilación tras `make build`.
- **Riesgo:** `formatDate` depende de locale; en widget test se sobreescribe `appLocaleProvider` como en `tenant_profile_vehicles_widget_p2_10_test.dart`.
- **Dependencia:** Ninguna bloqueante.

---

### 12. Plan de implementación (alto nivel)

- Fase 1: Modificar `_buildNotificationTile` para añadir `onTap` con `push(NotificationDetailsRoute(notification: data))`.
- Fase 2: Reescribir `notification_details_view.dart`: convertir a `ConsumerWidget`, añadir campo `notification`, implementar `resolveMessage`, body con mensaje completo + fecha.
- Fase 3: Ejecutar `make build` para regenerar `app_routes.gr.dart`.
- Fase 4: Añadir `test/notification_p3_3_test.dart` (unitario de `resolveMessage` + widget test de la vista).
- Fase 5: `fvm flutter analyze` + `fvm flutter test`.

---

### 13. Verificación manual (pendiente — CA opcional)

**Pasos:**
1. Abrir la app → Notifications.
2. Tocar una notificación → verificar que se abre el detalle con el mensaje completo y la fecha.
3. Pulsar back → volver a la lista.
4. Verificar que no aparece texto placeholder.

**Evidencia a registrar:** captura de la secuencia (opcional).

---

### 14. Preguntas abiertas

- Ninguna pendiente tras el grill-me (decisiones cerradas: detalle solo mensaje+fecha; paso del objeto `UserNotification` por ruta; rol desde provider; push; sin estado leído/no leído en P3-3 (P3-8); sin deep-link; tests unitario + widget).
