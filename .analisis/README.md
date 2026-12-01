# Base de conocimiento local – .analisis

Documentos de análisis del proyecto Rent Pro:

- `revision_funcional.md`: revisión funcional (hallazgos por módulo, severidad, plan de acción).
- `deuda_tecnologica.md`: deuda tecnológica (seguridad, arquitectura, pruebas, dependencias, roadmap).
- `seguridad_vulnerabilidades.md`: análisis de seguridad y vulnerabilidades (OWASP Mobile, secretos, storage, firma, permisos).
- `plan_accion.md`: plan de acción consolidado (fases P0-P4, tareas, dependencias, métricas).
- `pila_tecnologica.md`: análisis de pila tecnológica actual vs. alcanzable hoy (Flutter + Laravel), incluyendo URL del backend en producción.
- `resumen-ejecutivo.md`: resumen ejecutivo para dirección/stakeholders (situación actual, riesgos, recomendaciones).
- Skill `grill-me` (`.agents/skills/grill-me`): arquitecto de pila Flutter que evalúa actualizaciones (Obligatoria/Recomendada/Opcional/No recomendada) con riesgo, impacto, esfuerzo y plan de migración.
- Skill `grilling` (`.agents/skills/grilling`): entrevista implacable para stress-test de planes/decisiones hasta alcanzar entendimiento compartido.
- Skill `grill-with-docs` (`.agents/skills/grill-with-docs`): variante de grilling que además genera ADRs y glosario; depende de `grilling` y `domain-modeling`.
- Skill `domain-modeling` (`.agents/skills/domain-modeling`): modelado de dominio (glosario, ADRs) usado por `grill-with-docs`.
- Skill `intellisense` (`.agents/skills/intellisense`): diagnóstico y corrección de sugerencias/warnings de Dart/Flutter analyzer.
- Skill `spec` (`.agents/skills/spec`): diseña specs siguiendo el método spec-driven; pregunta antes de estructurar y construye sección por sección. Incluye `template.md`.
- Skill `spec-impl` (`.agents/skills/spec-impl`): implementa una spec aprobada (rama + pasos).
## Estado actual (2026-11-27)

- **Fase 0 cerrada:** CI activo, `flutter analyze` 0 issues, `flutter test` 26/26 verde, cobertura 2.4% (umbral 2%).
- **Fase 1 cerrada:** seguridad crítica (P1-1…P1-7) implementada; `flutter analyze` 0 issues; `flutter test` 44/44 verde; build release OK (109.8 MB). Pendientes manuales: smoke de release en dispositivo y descargas en Android 7/10/11+/13+ (P1-5 CA-6/CA-7, P1-6 CA-3/CA-8).
- **Fase 2 cerrada:** flujos funcionales críticos (P2-1…P2-10) implementados; `flutter analyze` 0 issues; `flutter test` 81/81 verde. Pendientes manuales: P2-5 CA-6 (contacto landlord), P2-6 CA-5 (captura total vs subtotal), P2-7 CA-5 (captura validación perfil), P2-8 CA-8 (aprobación con acuerdo).
- **Fase 3 cerrada:** estado y UX (P3-1…P3-9) implementados; `fvm flutter analyze` 0 issues; `fvm flutter test` 125+ verde. Pendientes manuales: P3-1 CA-8, P3-6 CA-6/CA-7, P3-7 CA-5, P3-9 CA-10/CA-11 (y verificación opcional de P3-2/P3-3/P3-4/P3-5). No bloquean el cierre de la fase.
- **Fase 4 cerrada** (2026-11-29): arquitectura y testabilidad (P4-1…P4-9) implementados; `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 454 verde. Pendientes manuales: P4-4a CA-9, P4-4b CA-10 (verificación de paginación en dispositivo). No bloquean el cierre de la fase.
- **Fase 5 — P5-1 cerrada** (2026-11-30): majors diferidos (P5-1b…P5-1q) implementados; `fvm flutter analyze --fatal-infos` 0 issues; `fvm flutter test` 517 verde. Pendientes manuales: smokes de release/dispositivo y validaciones manuales P2/P3/P4/P5-1. No bloquean el cierre de la fase.
- Pendiente manual: configurar branch protection en GitHub (`quality-gate` required) — ver `docs/quality-gates.md`.

## Artefactos de implementación

- `specs/00-p0-*.md`: specs de las tareas P0-1 a P0-11 (todas implementadas, acceptance criteria marcados).
- `docs/`: coverage, quality-gates, analysis-exceptions, dependency-overrides, README de personalización.
- `AGENTS.md` (raíz): contexto y convenciones para agentes de codificación.
- `.github/workflows/`: `ci.yml`, `build.yml`, `ios-build.yml`.

Usar estos documentos como contexto antes de proponer cambios o implementar correcciones.
