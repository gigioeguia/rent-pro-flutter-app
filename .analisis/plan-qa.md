# Plan de QA – Rent Pro (Flutter)

> **Fuente:** `.analisis/plan_accion.md` + todos los specs en `specs/`.
> **Alcance:** pruebas manuales (CAs pendientes `[ ]`) + regresión end-to-end de flujos críticos + smoke de release.
> **Entorno mínimo:** emulador Android API 24 + emulador Android API 33 + dispositivo físico Android 13 + backend staging + build release con minify.
> **Roles:** QA ejecuta y registra evidencia; Dev revisa fallos; Maintainer aprueba cierre de CA (`[x]`).
> **Criterio de cierre:** solo los bloqueantes de publicación deben pasar para release; los diferibles se registran para post-release.

---

## 1. Propósito y alcance

- Cubrir los **27 CAs manuales pendientes** en `specs/` + pendientes de `plan_accion.md` (branch protection, smokes P5-1, verificación opcional P3-2…P3-5).
- Añadir suite de **regresión end-to-end** de flujos críticos landlord/tenant aunque no tengan CA específico.
- Anotar candidatos a automatización (widget/provider tests, P5-2).

**No cubre:** tests automatizados ya en verde (unit/widget), análisis estático (`flutter analyze`), CI.

---

## 2. Entorno y roles

| Rol | Responsabilidad |
|---|---|
| QA | Ejecutar casos, registrar evidencia en `docs/qa/evidence/<spec-id>/`, marcar resultado real |
| Dev | Revisar fallos, proponer fix, re-ejecutar caso afectado |
| Maintainer | Aprobar cierre de CA (marcar `[x]` en spec + fecha), firmar release gate |

**Entorno mínimo de ejecución:**
- Emulador Android API 24 (Android 7)
- Emulador Android API 33 (Android 13)
- Dispositivo físico Android 13 (descargas/permisos reales)
- Backend staging (no producción)
- Build release con minify (`flutter build apk --release --obfuscate --split-debug-info=build/symbols`)
- DevTools (para casos de memory leak)

---

## 3. Criterio de cierre / release gate

- **Bloqueantes de release (P0):** deben pasar al 100% para publicar.
- **Altos (P1):** deben pasar o tener fix + re-test antes de release; si no, registrar riesgo aceptado.
- **Diferibles (P2):** pueden diferirse a post-release con registro en este plan y en el spec.

**Release gate = todos los P0 en verde + evidencia archivada + branch protection configurada.**

---

## 4. Matriz de trazabilidad (CA → test case)

| CA (spec) | Test case ID | Prioridad |
|---|---|---|
| 01-p1-5 / CA-6 | QA-P1-5-CA6 | P0 |
| 01-p1-5 / CA-7 | QA-P1-5-CA7 | P0 |
| 01-p1-6 / CA-3 | QA-P1-6-CA3 | P0 |
| 01-p1-6 / CA-8 | QA-P1-6-CA8 | P0 |
| 02-p2-5 / CA-6 | QA-P2-5-CA6 | P0 |
| 02-p2-6 / CA-5 | QA-P2-6-CA5 | P1 |
| 02-p2-7 / CA-5 | QA-P2-7-CA5 | P1 |
| 02-p2-8 / CA-8 | QA-P2-8-CA8 | P0 |
| 03-p3-1 / CA-8 | QA-P3-1-CA8 | P2 (opcional) |
| 03-p3-6 / CA-6 | QA-P3-6-CA6 | P1 |
| 03-p3-6 / CA-7 | QA-P3-6-CA7 | P1 |
| 03-p3-7 / CA-5 | QA-P3-7-CA5 | P1 |
| 03-p3-9 / CA-10 | QA-P3-9-CA10 | P1 |
| 03-p3-9 / CA-11 | QA-P3-9-CA11 | P1 |
| 04-p4-4a / CA-9 | QA-P4-4A-CA9 | P1 |
| 04-p4-4b / CA-10 | QA-P4-4B-CA10 | P1 |
| 05-p5-1b / CA-15 | QA-P5-1B-CA15 | P2 |
| 05-p5-1b / CA-16 | QA-P5-1B-CA16 | P2 |
| 05-p5-1c / CA-10 | QA-P5-1C-CA10 | P2 |
| 05-p5-1c / CA-11 | QA-P5-1C-CA11 | P2 |
| 05-p5-1d / CA-10 | QA-P5-1D-CA10 | P2 |
| 05-p5-1d / CA-11 | QA-P5-1D-CA11 | P2 |
| 05-p5-1e / CA-10 | QA-P5-1E-CA10 | P2 |
| 05-p5-1e / CA-11 | QA-P5-1E-CA11 | P2 |
| 05-p5-1f / CA-7 | QA-P5-1F-CA7 | P2 |
| 05-p5-1f / CA-8 | QA-P5-1F-CA8 | P2 |
| 05-p5-4 / CA-16 | QA-P5-4-CA16 | P2 (opcional pre-release) |
| — (plan_accion) | QA-BRANCH-PROTECTION | P0 |
| — (P3 opcionales) | QA-P3-OPT | P2 |
| — (E2E) | QA-E2E-LANDLORD / QA-E2E-TENANT | P0 |
| — (Smoke release) | QA-SMOKE-RELEASE | P0 |

---

## 5. Test cases

### 5.1 Bloqueantes de release (P0)

#### QA-P1-5-CA6 — APK release más pequeño que baseline
- **Spec/CA:** 01-p1-5 / CA-6
- **Precondiciones:** build release sin minify (baseline) y con minify (actual) disponibles.
- **Pasos:**
  1. Compilar `flutter build apk --release` sin minify (baseline) y registrar tamaño.
  2. Compilar `flutter build apk --release --obfuscate --split-debug-info=build/symbols` (actual) y registrar tamaño.
  3. Comparar tamaños en PR.
- **Esperado:** tamaño actual < baseline.
- **Evidencia:** captura de `ls -lh build/app/outputs/flutter-apk/` para ambos builds.
- **Automatizable:** parcial (tamaño en CI).

#### QA-P1-5-CA7 — Smoke test manual de app release sin crash
- **Spec/CA:** 01-p1-5 / CA-7
- **Precondiciones:** APK release con minify instalado en dispositivo/emulador.
- **Pasos:** login → navegación principal → un flujo de pago o archivo (subir/descargar) → logout.
- **Esperado:** sin crash; funcionalidad igual que debug.
- **Evidencia:** capturas de pantallas clave + logcat sin excepciones fatales.
- **Automatizable:** no (smoke manual).

#### QA-P1-6-CA3 — Descarga en Android 7/10/11+/13+ guarda en app-specific dir y abre correctamente
- **Spec/CA:** 01-p1-6 / CA-3
- **Precondiciones:** build release instalado en emulador API 24, 30, 31, 33 y dispositivo físico Android 13.
- **Pasos:** disparar descarga de un archivo (PDF/imagen) desde la app en cada OS; verificar que se guarda en app-specific dir y se abre con visor.
- **Esperado:** descarga exitosa y apertura correcta en todos los OS; sin permisos legacy.
- **Evidencia:** capturas por OS + ruta del archivo.
- **Automatizable:** no.

#### QA-P1-6-CA8 — Smoke test manual en API 24 y API 33+
- **Spec/CA:** 01-p1-6 / CA-8
- **Precondiciones:** build release en emulador API 24 y API 33+.
- **Pasos:** flujo completo landlord o tenant (login → navegación → acción con archivo/permiso).
- **Esperado:** sin crash por permisos/storage.
- **Evidencia:** capturas + logcat.
- **Automatizable:** no.

#### QA-P2-5-CA6 — WhatsApp/Email contactan al landlord (no al tenant)
- **Spec/CA:** 02-p2-5 / CA-6
- **Precondiciones:** tenant con rent en estado `processing` y sin acuerdo subido (`tenantAgreement?.remote == null`); backend real.
- **Pasos:** (según §14 del spec) abrir "My Rent details"; verificar teléfono/email del landlord en sección "Landlord Details"; tocar WhatsApp → debe abrir con número del landlord; tocar Email → cliente de correo con email del landlord; caso negativo sin contacto → snackbar "Landlord contact is unavailable."
- **Esperado:** contacto del landlord en ambos canales; sin crash si falta contacto.
- **Evidencia:** capturas de URL lanzada / snackbar.
- **Automatizable:** parcial (helper `TenantMyRentContact` ya cubierto por tests T1–T5).

#### QA-P2-8-CA8 — Aprobación de renta requiere acuerdo firmado
- **Spec/CA:** 02-p2-8 / CA-8
- **Precondiciones:** rent con depósito pagado pero sin acuerdo subido; landlord autenticado.
- **Pasos:** (§13 del spec) verificar que no aparece botón "Approve"; tenant sube acuerdo; landlord refresca → aparece "Approve"; aprobar → rent pasa a `active`.
- **Esperado:** aprobación bloqueada sin acuerdo; habilitada tras subida; transición a `active`.
- **Evidencia:** capturas por estado.
- **Automatizable:** no (depende de backend/flujo).

#### QA-E2E-LANDLORD — Regresión end-to-end landlord
- **Precondiciones:** backend staging, cuenta landlord nueva.
- **Pasos:** registro → OTP → login → crear propiedad (unit y no-unit) → invitar renta → tenant firma acuerdo → aprobar renta → pago offline/online → refund.
- **Esperado:** flujo completo sin errores ni crashes.
- **Evidencia:** capturas por etapa + logs.
- **Automatizable:** parcial (smoke manual).

#### QA-E2E-TENANT — Regresión end-to-end tenant
- **Precondiciones:** backend staging, cuenta tenant nueva.
- **Pasos:** búsqueda → aplicación → firma de acuerdo → pago offline/online → refund request.
- **Esperado:** flujo completo sin errores.
- **Evidencia:** capturas por etapa.
- **Automatizable:** parcial.

#### QA-SMOKE-RELEASE — Smoke de release (login → navegación → pago/archivo)
- **Precondiciones:** APK release minificado instalado.
- **Pasos:** login → navegación tabs → un flujo de pago y uno de archivo (subir/descargar) → logout.
- **Esperado:** sin crash; comportamiento igual a debug.
- **Evidencia:** capturas + logcat.
- **Automatizable:** no.

#### QA-BRANCH-PROTECTION — Configurar branch protection en GitHub
- **Precondiciones:** acceso admin al repo.
- **Pasos:** marcar `quality-gate` como required check en `main`; bloquear force-push y bypass.
- **Esperado:** PR no mergeable si `quality-gate` falla.
- **Evidencia:** captura de settings de branch protection.
- **Automatizable:** no (configuración manual).

---

### 5.2 Altos (P1)

#### QA-P2-6-CA5 — Total amount en pagos tenant
- **Spec/CA:** 02-p2-6 / CA-5
- **Precondiciones:** rent con `subtotal_amount != total_amount`.
- **Pasos:** abrir lista de pagos del tenant; comparar "rentAmount" y "Total Amount".
- **Esperado:** valores distintos cuando subtotal ≠ total; captura antes/después.
- **Evidencia:** capturas.
- **Automatizable:** parcial (widget test candidato).

#### QA-P2-7-CA5 — Validación de formularios de perfil
- **Spec/CA:** 02-p2-7 / CA-5
- **Precondiciones:** emulador/dispositivo.
- **Pasos:** submit con campos inválidos → debe bloquear y mostrar errores; submit válido → éxito.
- **Esperado:** bloqueo con errores de campo; éxito con datos válidos.
- **Evidencia:** capturas de ambos casos.
- **Automatizable:** sí (candidato P5-2).

#### QA-P3-6-CA6 — Edit Maintenance Request popula campos
- **Spec/CA:** 03-p3-6 / CA-6
- **Precondiciones:** emulador.
- **Pasos:** (§13) abrir "Edit Maintenance Request"; verificar propiedad, título, descripción e imágenes poblados; guardar sin regresión.
- **Esperado:** campos poblados; guardado exitoso.
- **Evidencia:** capturas.
- **Automatizable:** no (requiere backend).

#### QA-P3-6-CA7 — Edit Tenant popula campos de perfil
- **Spec/CA:** 03-p3-6 / CA-7
- **Precondiciones:** emulador.
- **Pasos:** abrir "Edit Tenant"; verificar campos del formulario de perfil poblados; guardar.
- **Esperado:** campos poblados; guardado exitoso.
- **Evidencia:** capturas.
- **Automatizable:** no.

#### QA-P3-7-CA5 — OTP validator a 6 dígitos
- **Spec/CA:** 03-p3-7 / CA-5
- **Precondiciones:** emulador, pantalla OTP.
- **Pasos:** (§13) ingresar 4 dígitos → no envía y muestra error; ingresar 6 dígitos → envía y completa flujo.
- **Esperado:** 4 dígitos bloqueado; 6 dígitos exitoso.
- **Evidencia:** capturas.
- **Automatizable:** parcial (widget test candidato).

#### QA-P3-9-CA10 — Edit Property popula 5 steps
- **Spec/CA:** 03-p3-9 / CA-10
- **Precondiciones:** emulador.
- **Pasos:** abrir "Edit Property"; recorrer los 5 steps verificando campos poblados; guardar.
- **Esperado:** todos los steps poblados; guardado sin regresión.
- **Evidencia:** capturas por step.
- **Automatizable:** no.

#### QA-P3-9-CA11 — Edit Amenity/Labor/Facility popula campos
- **Spec/CA:** 03-p3-9 / CA-11
- **Precondiciones:** emulador.
- **Pasos:** abrir "Edit Amenity", "Edit Labor", "Edit Facility"; verificar campos poblados; guardar.
- **Esperado:** campos poblados; guardado sin regresión.
- **Evidencia:** capturas.
- **Automatizable:** no.

#### QA-P4-4A-CA9 — Paginación en 3 pantallas standalone
- **Spec/CA:** 04-p4-4a / CA-9
- **Precondiciones:** dispositivo/emulador.
- **Pasos:** (fase 6) en las 3 pantallas paginadas: cargar más (scroll), pull-to-refresh, retry tras error, lista vacía.
- **Esperado:** paginación, refresh y retry funcionan como antes.
- **Evidencia:** capturas/video.
- **Automatizable:** parcial.

#### QA-P4-4B-CA10 — Paginación en pantallas con ChangeNotifier
- **Spec/CA:** 04-p4-4b / CA-10
- **Precondiciones:** dispositivo/emulador.
- **Pasos:** en pantallas asociadas: paginar, filtrar, refresh, retry.
- **Esperado:** funcionan como antes.
- **Evidencia:** capturas/video.
- **Automatizable:** parcial.

---

### 5.3 Diferibles (P2)

#### QA-P3-1-CA8 — Memory profiler sin leaks (opcional)
- **Spec/CA:** 03-p3-1 / CA-8
- **Precondiciones:** DevTools, emulador.
- **Pasos:** (§13) navegar lista con tabs, cambiar tab 5 veces, salir; verificar sin listeners acumulados ni instancias retenidas.
- **Esperado:** sin leaks evidentes.
- **Evidencia:** captura de DevTools Memory.
- **Automatizable:** no.

#### QA-P5-1B-CA15 — CI verde con nuevo SDK/lockfile
- **Spec/CA:** 05-p5-1b / CA-15
- **Precondiciones:** push a GitHub.
- **Pasos:** ejecutar workflow `ci.yml` con nuevo SDK/lockfile.
- **Esperado:** CI verde.
- **Evidencia:** link a run de GitHub Actions.
- **Automatizable:** sí (CI).

#### QA-P5-1B-CA16 — Smoke manual flujos críticos sin regresión visual
- **Spec/CA:** 05-p5-1b / CA-16
- **Precondiciones:** build con SDK 3.50.1/material_ui.
- **Pasos:** flujos críticos en dispositivo/emulador.
- **Esperado:** sin regresión visual.
- **Evidencia:** capturas.
- **Automatizable:** no.

#### QA-P5-1C-CA10 — Smoke manual flujos críticos (Riverpod 3)
- **Spec/CA:** 05-p5-1c / CA-10
- **Precondiciones:** build con Riverpod 3.
- **Pasos:** flujos críticos incluyendo pausa/reintento.
- **Esperado:** sin regresión.
- **Evidencia:** capturas.
- **Automatizable:** no.

#### QA-P5-1C-CA11 — CI verde con nuevo SDK/lockfile
- **Spec/CA:** 05-p5-1c / CA-11
- **Precondiciones:** push a GitHub.
- **Pasos:** ejecutar CI.
- **Esperado:** CI verde.
- **Evidencia:** link a run.
- **Automatizable:** sí.

#### QA-P5-1D-CA10 — CI verde con nuevo lockfile (auto_route 11)
- **Spec/CA:** 05-p5-1d / CA-10
- **Precondiciones:** push a GitHub.
- **Pasos:** ejecutar CI.
- **Esperado:** CI verde.
- **Evidencia:** link a run.
- **Automatizable:** sí.

#### QA-P5-1D-CA11 — Smoke manual sin regresión de navegación
- **Spec/CA:** 05-p5-1d / CA-11
- **Precondiciones:** build con auto_route 11.
- **Pasos:** flujos críticos de navegación.
- **Esperado:** sin regresión de navegación.
- **Evidencia:** capturas.
- **Automatizable:** no.

#### QA-P5-1E-CA10 — Build release exitoso (infinite_scroll 6)
- **Spec/CA:** 05-p5-1e / CA-10
- **Precondiciones:** entorno de build.
- **Pasos:** `fvm flutter build apk --release`.
- **Esperado:** build exitoso.
- **Evidencia:** log de build.
- **Automatizable:** sí (CI).

#### QA-P5-1E-CA11 — Smoke manual scroll infinito/pull-to-refresh/retry/lista vacía
- **Spec/CA:** 05-p5-1e / CA-11
- **Precondiciones:** build con infinite_scroll 6.
- **Pasos:** en ≥3 pantallas representativas: scroll infinito, pull-to-refresh, retry tras error, lista vacía.
- **Esperado:** funcionan correctamente.
- **Evidencia:** capturas/video.
- **Automatizable:** parcial.

#### QA-P5-1F-CA7 — Build apk debug/release exitoso (secure_storage 10)
- **Spec/CA:** 05-p5-1f / CA-7
- **Precondiciones:** entorno Gradle ≥9.3.1 (bloqueado actualmente por Gradle 8.10.2).
- **Pasos:** `fvm flutter build apk --debug/--release`.
- **Esperado:** build exitoso (pendiente resolución de Gradle).
- **Evidencia:** log de build.
- **Automatizable:** sí.

#### QA-P5-1F-CA8 — Smoke manual login/logout y persistencia de token
- **Spec/CA:** 05-p5-1f / CA-8
- **Precondiciones:** build con secure_storage 10.
- **Pasos:** login → cerrar app → reabrir → sesión persiste; logout → token limpio.
- **Esperado:** persistencia y limpieza correctas.
- **Evidencia:** capturas.
- **Automatizable:** parcial.

#### QA-P5-4-CA16 — Smoke crash reporting (opcional pre-release)
- **Spec/CA:** 05-p5-4 / CA-16
- **Precondiciones:** build release con DSN de Sentry configurado.
- **Pasos:** crash controlado → evento en Sentry sin PII; toggle off → sin envío.
- **Esperado:** evento registrado sin datos sensibles; toggle desactiva envío.
- **Evidencia:** captura de evento en Sentry + log.
- **Automatizable:** no.

#### QA-P3-OPT — Verificación opcional P3-2/P3-3/P3-4/P3-5
- **Precondiciones:** emulador/dispositivo.
- **Pasos:**
  - P3-2 (online payment): pago real online; la vista se cierra una sola vez al finalizar; sin cierre prematuro en redirects; fallo muestra mensaje y reintento.
  - P3-3 (notificaciones): tocar notificación → detalle con mensaje completo y fecha; back → lista; sin placeholder.
  - P3-4 (offline payment note): nota en "Payment Note" llega `payment_note` trimmed; vacía → no se envía nota/null.
  - P3-5 (contact us): historial alternando remitentes; timestamp al cambiar de remitente; consecutivos del mismo no repiten timestamp <60s.
- **Esperado:** comportamiento correcto en los 4 flujos.
- **Evidencia:** capturas por flujo.
- **Automatizable:** parcial.

---

## 6. Plantilla de evidencia

Carpeta por spec: `docs/qa/evidence/<spec-id>/`

Archivo por caso: `<test-case-id>.md` con:
```
# <Test Case ID>
- Fecha: YYYY-MM-DD
- Ejecutor: <nombre>
- Entorno: API XX / dispositivo / backend
- Build: <commit hash> / <apk>
- Resultado: PASS | FAIL | BLOCKED
- Evidencia: capturas/, logs/
- Notas: ...
```
Capturas en `docs/qa/evidence/<spec-id>/screenshots/`, logs en `.../logs/`.

---

## 7. Candidatos a automatización (P5-2)

| Test case | Candidato | Tipo sugerido |
|---|---|---|
| QA-P2-7-CA5 | Sí | Widget test (validación de formulario) |
| QA-P3-7-CA5 | Sí | Widget test (OTP 4 vs 6 dígitos) |
| QA-P2-6-CA5 | Sí | Widget test (render de montos) |
| QA-P1-5-CA6 | PASS (2026-12-02) | Evidencia manual: `docs/qa/evidence/01-p1-5/logs/qa-p1-5-ca6-size.txt` (baseline 198M > actual 98M) |
| QA-P5-1*-CA10/11 | Sí | CI workflow (ya cubierto por CI) |
| QA-P4-4A/B | Parcial | Integration test de paginación |

---

## 8. Orden de ejecución recomendado

1. Configurar entorno + branch protection (QA-BRANCH-PROTECTION).
2. P0 bloqueantes: P1-5 CA-6/CA-7, P1-6 CA-3/CA-8, P2-5 CA-6, P2-8 CA-8, E2E landlord/tenant, smoke release.
3. P1 altos: P2-6, P2-7, P3-6, P3-7, P3-9, P4-4a, P4-4b.
4. P2 diferibles: P3-1 (opcional), P5-1 smokes/CI, P3 opcionales, P5-4.
5. Cierre: marcar CAs `[x]` en specs con fecha + enlace a evidencia; firmar release gate.

---

## 9. Notas

- Los casos P5-1F-CA7 están bloqueados por Gradle 8.10.2 < 9.3.1; resolver antes de ejecutar.
- CAs opcionales (P3-1 CA-8, P5-4 CA-16) no bloquean release.
- Actualizar este plan cuando se añadan nuevos CAs o specs.
