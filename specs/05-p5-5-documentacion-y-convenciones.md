# SPEC 05 (P5-5) — Documentación y convenciones (guía de arquitectura)

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1, P5-2, P5-3, P5-4)
> **Date:** 2026-12-01
> **Objective:** Crear una guía de arquitectura única (`docs/architecture.md`) con diagramas y ejemplos que documente la estructura, capas, patrones y convenciones del proyecto, dirigida a desarrolladores nuevos y agentes de codificación, y mantener `AGENTS.md` y `README.md` alineados con ella.

## 0. Evaluación de pila (grill-me)

| Componente | Versión actual | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|
| Markdown (GitHub-flavored) | incluido | Obligatoria | Bajo | Alto (formato base) | — | Sin cambios |
| Mermaid (render en GitHub) | incluido | Recomendada | Bajo | Alto (diagramas) | — | Usar bloques ` ```mermaid ` en `docs/architecture.md` |
| `docs/` (directorio existente) | actual | Obligatoria | Bajo | Alto (ubicación) | — | Añadir `architecture.md` |
| `AGENTS.md` | actual | Obligatoria | Bajo | Alto (contexto para agentes) | 0.25 d | Añadir referencia a la guía; mantener convenciones |
| `README.md` (raíz) | actual | Obligatoria | Bajo | Medio (onboarding) | 0.25 d | Añadir enlace a `docs/architecture.md` |
| Generadores de docs (dartdoc) | no instalado | Opcional | Medio | Bajo | — | **Fuera de alcance** (no se genera API doc) |
| Storybook/widgetbook | no instalado | Opcional | Medio | Bajo | — | **Fuera de alcance** |
| ADRs (archivos separados) | no instalado | Opcional | Bajo | Medio | — | **Fuera de alcance**: decisiones clave inline en la guía |

## 1. Contexto y problema

- **Problema:** La arquitectura y las convenciones del proyecto están dispersas entre `AGENTS.md`, `.analisis/*`, specs individuales y comentarios en código. No existe un único punto de entrada que explique la estructura de capas, los patrones canónicos (Riverpod, auto_route, repositorios, paginación, manejo de errores, seguridad) ni las convenciones de contribución. Un desarrollador nuevo o un agente de codificación debe recorrer múltiples documentos para entender cómo construir una feature de forma consistente, lo que genera desviaciones (ej. singletons, paginación manual, error parsing frágil) que las fases P4/P3 ya intentaron corregir.
- **Motivación:** Cumplir P5-5 del plan de acción: "Documentación y convenciones — Guía de arquitectura", y consolidar el conocimiento adquirido en Fases 0–4 (interfaces de repositorio, DI, paginación unificada, crash reporting) para que las futuras features y los agentes sigan los patrones establecidos.
- **Alcance (IN):**
  1. Crear `docs/architecture.md` con la estructura definida en §8 (contenidos, diagramas Mermaid y snippets canónicos).
  2. Actualizar `AGENTS.md` para referenciar la guía y evitar duplicación (mantener convenciones canónicas en `AGENTS.md`, detalle en la guía).
  3. Actualizar `README.md` (raíz) para enlazar la guía en la sección "Project docs".
  4. Actualizar `docs/README.md`? No: es la guía de personalización CodeCanyon; solo añadir un enlace cruzado opcional al final. (Decisión: no modificar el contenido de la guía de personalización.)
  5. Verificar que `fvm flutter analyze --fatal-infos` y `fvm flutter test` siguen en verde (la tarea no toca código de producción).
- **Alcance (OUT):** Generación automática de API docs (dartdoc), Storybook/Widgetbook, ADRs como archivos independientes, documentación de backend/Laravel, internacionalización de la guía, cambios de código de producción, nuevos tests (no se añaden; la guía no introduce lógica).

## 2. Objetivos

- Objetivo 1: existir un único documento `docs/architecture.md` que sirva como punto de entrada de arquitectura y convenciones.
- Objetivo 2: el documento cubra estructura de directorios, capas y responsabilidades, contratos de repositorio, estado (Riverpod), navegación (auto_route), manejo de errores, paginación, seguridad, tests/cobertura y convenciones de código/git.
- Objetivo 3: incluir al menos un diagrama Mermaid de capas y uno de flujo de request, más snippets canónicos para patrones clave (repositorio, provider, paginación, error parsing).
- Objetivo 4: `AGENTS.md` y `README.md` referencien la guía; sin duplicación de contenido sustancial.
- Objetivo 5: `fvm flutter analyze --fatal-infos` 0 issues y `fvm flutter test` en verde (sin cambios de código).

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador nuevo | Lee `docs/architecture.md` | Entiende la estructura y puede implementar una feature siguiendo los patrones |
| Agente de codificación | Carga `AGENTS.md` + guía | Genera código consistente con las convenciones |
| Revisor de PR | Consulta la guía | Valida que el PR sigue arquitectura y convenciones |
| Mantenedor | Actualiza la guía tras cambios estructurales | Documentación se mantiene viva |
| CI | (opcional) verifica existencia del archivo | Gate informativo (no bloqueante) |

## 4. Requisitos funcionales

### 4.1 Entregable principal

- RF-1: Crear `docs/architecture.md` con las secciones listadas en §8, en español (consistente con el resto de la documentación del repo), con código en inglés en los snippets.
- RF-2: El documento debe incluir un bloque de metadatos al inicio (título, fecha, versión de Flutter/Dart, estado).
- RF-3: Incluir diagramas Mermaid: (a) diagrama de capas (UI → providers → repositorios → servicios → core), (b) diagrama de flujo de una request HTTP, (c) diagrama de estructura de directorios (opcional, simplificado).

### 4.2 Contenido de arquitectura

- RF-4: **Stack tecnológico**: tabla con Flutter 3.50.1 / Dart 3.14.0, Riverpod 3, auto_route 11, Dio, slang, mocktail, sentry (P5-4), versiones relevantes tomadas de `pubspec.yaml`.
- RF-5: **Estructura de directorios**: árbol de `lib/` y `test/` con descripción de cada carpeta, basado en el estado actual del repo (no el árbol heredado de la guía CodeCanyon).
- RF-6: **Capas y responsabilidades**: UI/pages, providers/notifiers, repositorios (interfaces + impl), modelos, servicios, core (helpers, types, theme). Regla de dependencia: UI no llama a repositorios directamente; pasa por providers.
- RF-7: **Contratos de repositorio**: patrón de P4-1/P4-2 (interface en `lib/app/data/repositories/<modulo>/..._repository.dart` o equivalente), inyección vía Riverpod, mocks en tests. Incluir snippet de interface + provider.
- RF-8: **Estado (Riverpod)**: cuándo usar `AsyncNotifier` vs `FutureProvider` vs `ChangeNotifier`; scoping con `ProviderContainer` en tests (`makeContainer`); evitar singletons globales (P4-3).
- RF-9: **Navegación (auto_route)**: rutas declarativas, guards/middleware de auth, `push` vs `replace`, deep links si aplica.
- RF-10: **Manejo de errores**: parsing null-safe (P1-7), no `Bearer null` (P1-4), error mapping centralizado, uso de `CrashReporter` para excepciones inesperadas (P5-4); diferenciar errores de negocio vs. inesperados.
- RF-11: **Paginación**: uso obligatorio de `PaginatedControllerMixin`/`PagingController` unificado (P4-4); no implementar paginación manual; `pageDispose` en dispose.
- RF-12: **Seguridad**: secure storage para tokens/credenciales (P1-3), sin secretos hardcoded (P1-1), minify/shrink en release (P1-5), permisos mínimos (P1-6), crash reporting sin PII (P5-4), HTTPS en producción.
- RF-13: **Tests y cobertura**: estructura `test/` (core, providers, widgets, helpers), harness P4-6/P5-2, mocks con mocktail, grupos `P5-x <flujo>`, umbrales (P5-3), comandos `make coverage`/`make coverage-check`.
- RF-14: **Convenciones de código**: código en inglés, comentarios en español solo si aportan valor, funciones pequeñas, DRY/SOLID, nomenclatura de archivos (`_prefijo` para privados), `fvm flutter analyze --fatal-infos` sin issues, excepciones documentadas en `docs/analysis-exceptions.md`.
- RF-15: **Git y PRs**: sin push directo a `main`, una rama por spec/tarea, branch naming `spec-XX-...`/`feat/...`, quality gate `quality-gate` requerido, no force-push a `main`.
- RF-16: **Decisiones clave**: tabla de decisiones arquitectónicas con razón (ej. Sentry vs Firebase Crashlytics, Riverpod 3, auto_route 11, paginación unificada, secure storage, no ADRs separados).

### 4.3 Integración con documentos existentes

- RF-17: Actualizar `AGENTS.md`: añadir una sección "Arquitectura" (o "Documentación de referencia") que enlace a `docs/architecture.md` y aclare la división de responsabilidades (AGENTS.md = convenciones para agentes; architecture.md = guía completa). No duplicar el contenido de la guía.
- RF-18: Actualizar `README.md` (raíz): añadir `- [docs/architecture.md] — guía de arquitectura y convenciones.` en "Project docs".
- RF-19: (Opcional) Añadir enlace cruzado al final de `docs/README.md` (guía CodeCanyon) hacia `docs/architecture.md`, sin modificar su contenido.

### 4.4 Verificación

- RF-20: Ejecutar `fvm flutter analyze --fatal-infos` (debe seguir 0 issues; no hay cambios de código).
- RF-21: Ejecutar `fvm flutter test` (debe seguir en verde; no hay cambios de código).
- RF-22: Revisar manualmente que los enlaces Markdown de `README.md` y `AGENTS.md` a `docs/architecture.md` resuelvan correctamente (ruta relativa).

## 5. Requisitos no funcionales

- RNF-1 (idioma): guía en español; identificadores y snippets en inglés.
- RNF-2 (formato): Markdown compatible con GitHub (Mermaid soportado en GitHub); evitar HTML no estándar.
- RNF-3 (tamaño): la guía debe ser autocontenida pero legible; preferir secciones con anclas y tabla de contenidos.
- RNF-4 (mantenibilidad): incluir una sección "Cómo mantener esta guía" con la regla de actualizarla cuando cambie la estructura o un patrón canónico.
- RNF-5 (consistencia): las versiones y rutas citadas deben corresponder al estado real del repo (verificar contra `pubspec.yaml`, `AGENTS.md`, `.analisis/plan_accion.md`).
- RNF-6 (no regresión): ningún cambio en `lib/` ni `test/`; solo archivos de documentación.

## 6. Flujos principales

### Flujo 1: Onboarding de un desarrollador nuevo
1. El desarrollador clona el repo y lee `README.md`.
2. Sigue el enlace a `docs/architecture.md`.
3. Revisa stack, estructura de directorios y capas.
4. Consulta los snippets canónicos antes de implementar.
5. Ejecuta `fvm flutter pub get`, `fvm flutter analyze`, `fvm flutter test`.

### Flujo 2: Implementación de una feature por un agente
1. El agente carga `AGENTS.md` (convenciones) y `docs/architecture.md` (patrones).
2. Identifica la capa correspondiente (UI, provider, repositorio, modelo).
3. Sigue el snippet canónico del patrón aplicable.
4. Añade tests según §tests de la guía.
5. Ejecuta analyze + test antes de abrir PR.

### Flujo 3: Revisión de PR
1. El revisor consulta la guía para validar arquitectura y convenciones.
2. Verifica que no se introduzcan singletons, paginación manual ni error parsing frágil.
3. Confirma que analyze y test están en verde.

## 7. Flujos alternativos / casos de error

- Si la guía se desactualiza respecto al código, el revisor/PR que introduce el cambio debe actualizarla (regla documentada en §"Cómo mantener").
- Si un patrón canónico cambia (ej. nueva versión de Riverpod), actualizar la sección correspondiente y la tabla de decisiones.
- Si `docs/architecture.md` no existe al abrir un PR de feature, CI no bloquea (gate informativo); el mantenedor lo añade en el siguiente ciclo.

## 8. Estructura de `docs/architecture.md` (contrato de contenido)

Tabla de contenidos sugerida (las secciones son obligatorias salvo marcadas como opcionales):

1. **Metadatos y propósito**
2. **Tabla de contenidos**
3. **1. Visión general** (qué es la app, actores landlord/tenant)
4. **2. Stack tecnológico** (tabla de versiones)
5. **3. Estructura de directorios** (árbol `lib/` y `test/`)
6. **4. Capas y responsabilidades** (diagrama Mermaid de capas + reglas de dependencia)
7. **5. Contratos de repositorio** (interface + impl + provider; snippet)
8. **6. Estado con Riverpod** (AsyncNotifier/FutureProvider/ChangeNotifier; scoping; snippet)
9. **7. Navegación con auto_route** (rutas, guards, push vs replace)
10. **8. Manejo de errores** (parsing null-safe, CrashReporter; snippet)
11. **9. Paginación** (patrón unificado; snippet; pageDispose)
12. **10. Seguridad** (secure storage, secretos, minify, permisos, crash reporting PII)
13. **11. Tests y cobertura** (estructura, harness, mocks, umbrales, comandos)
14. **12. Convenciones de código** (idioma, nomenclatura, analyze, excepciones)
15. **13. Git y Pull Requests** (ramas, quality gate, no push a main)
16. **14. Decisiones clave** (tabla decisión/razón)
17. **15. Glosario** (términos del dominio: landlord, tenant, unit, rent invitation, refund, etc.)
18. **16. Cómo mantener esta guía** (reglas de actualización)
19. **17. Referencias** (AGENTS.md, plan_accion.md, specs, docs/*)

Diagramas obligatorios:
- D1: capas (Mermaid `graph TD` o `flowchart`).
- D2: flujo de request HTTP (Mermaid `sequenceDiagram`).
- D3 (opcional): estructura de directorios (Mermaid o árbol de texto).

Snippets obligatorios (canónicos, en Dart):
- S1: interface de repositorio + provider.
- S2: AsyncNotifier mínimo.
- S3: parsing null-safe de error.
- S4: paginación con `PaginatedControllerMixin`.
- S5: uso de `CrashReporter`.

## 9. Criterios de aceptación

- [ ] CA-1: Existe `docs/architecture.md` con todas las secciones de §8 (1–19).
- [ ] CA-2: Incluye al menos 2 diagramas Mermaid (capas y flujo de request) que rendericen en GitHub.
- [ ] CA-3: Incluye los 5 snippets canónicos (repositorio, AsyncNotifier, error parsing, paginación, CrashReporter).
- [ ] CA-4: Las versiones citadas (Flutter/Dart, dependencias) coinciden con `pubspec.yaml` y `.fvmrc`.
- [ ] CA-5: Las rutas de archivos citadas existen en el repo (verificación manual o por grep).
- [ ] CA-6: `AGENTS.md` incluye enlace a `docs/architecture.md` y aclara la división de responsabilidades.
- [ ] CA-7: `README.md` (raíz) lista `docs/architecture.md` en "Project docs".
- [ ] CA-8: `fvm flutter analyze --fatal-infos` reporta 0 issues (sin cambios de código).
- [ ] CA-9: `fvm flutter test` pasa (sin cambios de código).
- [ ] CA-10: No se modificó ningún archivo bajo `lib/` ni `test/`.

## 10. Fuera de alcance

- Generación automática de documentación de API (dartdoc).
- Storybook/Widgetbook para widgets.
- ADRs como archivos independientes en `docs/adr/`.
- Documentación del backend Laravel o de la API REST.
- Internacionalización de la guía (solo español).
- Cambios de código de producción o tests.
- Actualización de la guía CodeCanyon (`docs/README.md`) más allá de un enlace cruzado opcional.

## 11. Riesgos y dependencias

- **Riesgo 1:** La guía se desactualiza si no se mantiene con los cambios. Mitigación: sección "Cómo mantener esta guía" + revisión en PRs que toquen estructura.
- **Riesgo 2:** Duplicación/conflicto con `AGENTS.md`. Mitigación: AGENTS.md mantiene convenciones canónicas para agentes; la guía contiene el detalle y los diagramas; referencias cruzadas.
- **Riesgo 3:** Versiones citadas quedan obsoletas tras futuros bumps. Mitigación: citar versiones desde `pubspec.yaml`/`.fvmrc` y actualizar en el mismo PR del bump.
- **Dependencia 1:** P4 (interfaces de repositorio, paginación unificada) y P5-4 (crash reporting) deben estar implementados para documentarlos (✅ cerrados).
- **Dependencia 2:** P5-1 (upgrades) cerrado para que las versiones citadas sean las finales (✅ cerrado).

## 12. Plan de implementación (alto nivel)

- **Fase 1 (0.5 d):** Redactar `docs/architecture.md` con todas las secciones y diagramas/snippets.
- **Fase 2 (0.25 d):** Verificar rutas y versiones contra el repo (grep/pubspec).
- **Fase 3 (0.25 d):** Actualizar `AGENTS.md` y `README.md` con enlaces.
- **Fase 4 (0.25 d):** Ejecutar `fvm flutter analyze --fatal-infos` y `fvm flutter test`; revisión final.

## 13. Preguntas abiertas

- ¿Se desea además un `docs/contributing.md` separado, o basta con `CONTRIBUTING.md` existente + la guía? (Propuesta: reutilizar `CONTRIBUTING.md` y enlazar desde la guía.)
- ¿Se incluye una sección de "anti-patrones" (qué NO hacer) basada en la deuda técnica documentada? (Propuesta: sí, breve, en §12 convenciones.)
- ¿Se requiere revisión por un segundo mantenedor antes de marcar como `Approved`? (Propuesta: sí, revisión manual.)

---
**Nota:** Esta spec no introduce cambios de código. Toda la implementación es documentación. Al aprobarse, crear la rama `spec-05-p5-5-documentacion-y-convenciones` y ejecutar el plan de §12.