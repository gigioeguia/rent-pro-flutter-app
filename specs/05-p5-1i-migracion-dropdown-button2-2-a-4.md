# SPEC 05 (P5-1i) — Migración `dropdown_button2` 2 → 4

> **Status:** Implementado
> **Depends on:** SPEC 00 (Fase 0), SPEC 01 (P1-1…P1-7), SPEC 02 (P2-1…P2-10), SPEC 03 (P3-1…P3-9), SPEC 04 (P4-1…P4-9), SPEC 05 (P5-1 plan de upgrades), SPEC 05 (P5-1b bump SDK 3.50.1 / `material_ui`)
> **Date:** 2026-11-30
> **Objective:** Migrar `dropdown_button2` de `^2.3.9` a `^4.0.0`, adaptando el código a la API basada en `valueListenable` y `DropdownItem`, sin romper `fvm flutter analyze --fatal-infos` ni `fvm flutter test`.

## 0. Evaluación de pila (grill-me)

Regla aplicada: no se migra solo porque exista una versión más nueva. Se verificó contra el árbol actual de dependencias, breaking changes reales (2.3.9 → 3.0.0 → 4.0.0), beneficio (alineación con `material_ui` y herencia de `InputDecorationTheme`), riesgo de regresión y costo real de la adaptación.

### 0.1 Hechos verificados en el entorno (2026-11-30)

| Hecho | Resultado |
|---|---|
| `dropdown_button2` instalado | `2.3.9` (pubspec `^2.3.9`, sin override) |
| `dropdown_button2` latest estable | `4.0.0` (2026-11-18, min Dart SDK 3.13 / Flutter 3.47) |
| Línea 3.x disponible | `3.1.0` (2026-04-29, min Dart SDK 3.8) |
| Archivos en `lib` que importan el paquete | 2 (`custom_dropdown/_custom_dropdown.dart`, `acnoo_date_filter_dropdown/_acnoo_date_filter_dropdown.dart`) |
| Usos directos de `DropdownButton2`/`DropdownButtonFormField2` | 4 archivos (`custom_dropdown`, `acnoo_date_filter_dropdown`, `mortgage_calculator`, `_common_dropdowns`) |
| Archivos que consumen `CustomDropdown` | ~20 (landlord property steps, rent invitation, etc.) |
| Tests que tocan dropdowns | Ninguno |
| `material_ui` instalado | `1.11.1` (directo) |
| Requisito de `dropdown_button2` 4.0.0 | `material_ui ^1.11.1` + `cupertino_ui ^1.1.7` (satisfechos) |
| Flutter/Dart del proyecto | `3.50.1` / `3.14.0` (`.fvmrc`, `pubspec` `sdk: ^3.14.0`) |
| `fvm flutter analyze --fatal-infos` baseline | 0 issues |
| `fvm flutter test` baseline | 517 (verde) |
| Spike de compatibilidad (rama `spike/dd2-4`) | Bump a `^4.0.0` + `fvm flutter pub get` → resuelve 4.0.0; API breaking confirmada (ver 0.3) |

### 0.2 Clasificación de la migración

| Componente | Actual | Target | Clasificación | Riesgo | Impacto | Esfuerzo | Plan |
|---|---|---|---|---|---|---|---|
| `dropdown_button2` (runtime) | `^2.3.9` | `^4.0.0` | Obligatoria (este spec) | Medio | Medio | 1-2 d | Bump + adaptación API |
| `material_ui` (dependencia) | `1.11.1` | sin cambio | Sin cambio | — | — | — | Ya satisface `^1.11.1` |
| `cupertino_ui` (transitiva de 4.0.0) | no declarada | transitiva | Sin cambio en código | Bajo | Bajo | — | Se resuelve automáticamente |
| API `value` → `valueListenable` | v2 | v4 | Breaking (adaptar) | Medio | Medio | — | Wrapper `CustomDropdown` absorbe el cambio |
| `DropdownMenuItem` → `DropdownItem` | v2 | v4 | Breaking (adaptar) | Medio | Medio | — | Cambiar base de `CustomDropdownMenuItem` y usos directos |
| `menuItemStyleData.customHeights` | v2 | eliminado en v4 | Breaking (adaptar) | Bajo | Bajo | — | Altura por `DropdownItem.height` |
| Línea 3.x (`3.1.0`) | — | descartada | No recomendada | Medio | Medio | — | 4.0.0 es la primera que migra a `material_ui`/`cupertino_ui` y hereda `InputDecorationTheme`; 3.x no aporta esa alineación y queda una versión intermedia |
| Mantener 2.3.9 | — | descartada | No recomendada | Medio | Bajo | — | Acumula deuda y queda desalineada con el stack `material_ui` |

### 0.3 Breaking changes relevantes (2.3.9 → 4.0.0)

1. **`value` → `valueListenable`**: `DropdownButton2`/`DropdownButtonFormField2` reciben un `ValueListenable<T?>` en lugar de un valor directo; el padre ya no necesita `setState` para que el botón se actualice (la actualización se dispara desde el listenable).
2. **`DropdownMenuItem` → `DropdownItem`**: los items ya no son `fm.DropdownMenuItem`; se usa `DropdownItem<T>` con `height` por item.
3. **Alturas por item**: `menuItemStyleData.customHeights` se elimina; la altura se define en cada `DropdownItem.height`.
4. **Herencia de `InputDecorationTheme`**: la 4.0.0 hereda `contentPadding`, `border` y `visualDensity` del tema local, lo que mejora la consistencia con nuestros inputs `material_ui`.

### 0.4 Decisión registrada del grill-me

| Pregunta | Respuesta |
|---|---|
| Resultado de P5-1i | Migrar a `dropdown_button2` 4.0.0 |
| API pública de `CustomDropdown` | Se mantiene estable (`value` + `onChanged`); adaptación interna con `StatefulWidget` + `ValueNotifier` |
| Estado en usos directos | `ValueNotifier` propio sincronizado (`AcnooDateFilterDropdown`, `FrequencySelectorField`) |
| Alturas personalizadas | Preservadas vía `height` por `DropdownItem` |
| Tests nuevos | Fuera de alcance (P5-2); solo `analyze --fatal-infos` + smoke manual |
| Actualización de docs de seguimiento | Sí; actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md` |

## 1. Contexto y problema

- **Problema:** El proyecto está anclado a `dropdown_button2 2.3.9`, cuya API usa `value` y `DropdownMenuItem` (del SDK de Flutter). Tras P5-1b el proyecto ya usa `material_ui` 1.11.1 para `ThemeData`/inputs, y la 4.0.0 de `dropdown_button2` es la primera línea que migra a `material_ui`/`cupertino_ui` y hereda `InputDecorationTheme`. Mantener 2.3.9 acumula deuda y deja la app en una línea no alineada.
- **Motivación:** Cumplir P5-1i del plan de acción: migrar el paquete y adaptar el código (wrapper `CustomDropdown`, `AcnooDateFilterDropdown`, `MortgageInputModal`, `FrequencySelectorField`) a la API basada en `valueListenable`/`DropdownItem`, sin romper analyze ni tests.
- **Alcance (IN):**
  1. Bump de `pubspec.yaml`: `dropdown_button2: ^2.3.9` → `dropdown_button2: ^4.0.0`.
  2. Regeneración de `pubspec.lock` (`fvm flutter pub get`).
  3. Adaptación de `lib/app/widgets/custom_dropdown/_custom_dropdown.dart` (wrapper estable + `ValueNotifier` interno; `CustomDropdownMenuItem` pasa a extender `DropdownItem`; alturas por item).
  4. Adaptación de `lib/app/widgets/acnoo_date_filter_dropdown/_acnoo_date_filter_dropdown.dart` (notifier propio + items `DropdownItem`).
  5. Adaptación de `lib/app/pages/common/pages/property_details/components/mortgage_calculator/_mortgage_calculator.dart` (`valueListenable` + `DropdownItem`).
  6. Adaptación de `lib/app/pages/landlord/landlord_property/landlord_manage_property/components/_common_dropdowns.dart` (`FrequencySelectorField`).
  7. Verificación de `fvm flutter analyze --fatal-infos` (0 issues) y `fvm flutter test` (verde).
  8. Actualización de `docs/dependency-overrides.md` y `.analisis/plan_accion.md` (marcar P5-1i implementado).
- **Alcance (OUT):** adopción de `valueListenable` en los consumidores de `CustomDropdown` (siguen usando `value`/`onChanged`); widget/provider tests nuevos (P5-2); migración de otras dependencias (P5-1j…P5-1q); cambios de backend; cambios de UX.

## 2. Objetivos

- Objetivo 1: `pubspec.yaml` con `dropdown_button2: ^4.0.0`.
- Objetivo 2: `pubspec.lock` resuelve `dropdown_button2 4.0.0` (o compatible 4.x); `fvm flutter pub get --enforce-lockfile` exitoso.
- Objetivo 3: `CustomDropdown` mantiene su API pública (`value`, `onChanged`, `items: List<CustomDropdownMenuItem<T>>?`) y compila contra 4.0.0.
- Objetivo 4: Usos directos (`AcnooDateFilterDropdown`, `MortgageInputModal`, `FrequencySelectorField`) compilan y funcionan con `valueListenable`.
- Objetivo 5: `fvm flutter analyze --fatal-infos` → 0 issues.
- Objetivo 6: `fvm flutter test` → todos en verde (517 baseline).
- Objetivo 7: Sin cambios en contratos con el backend ni en UX.

## 3. Actores y casos de uso

| Actor | Acción | Resultado |
|---|---|---|
| Desarrollador | Bump de dependencia y adaptación de código | `dropdown_button2` 4.0.0 resuelto y compilando |
| CI | `pub get --enforce-lockfile` + `analyze --fatal-infos` + `test` | Gate verde |
| QA | Smoke manual de dropdowns (propiedad, renta, mortgage, filtros de fecha) | Renderizado y selección idénticos al baseline |

## 4. Requisitos funcionales

### 4.1 Bump de dependencia

- RF-1: Cambiar en `pubspec.yaml` la línea `dropdown_button2: ^2.3.9` por `dropdown_button2: ^4.0.0`.
- RF-2: No modificar constraints de `material_ui` ni de otras dependencias.
- RF-3: Regenerar `pubspec.lock` con `fvm flutter pub get` (sin `--enforce-lockfile` en local) y commitearlo.

### 4.2 Adaptación de `CustomDropdown` (wrapper estable)

- RF-4: Convertir `CustomDropdown` de `StatelessWidget` a `StatefulWidget` que posea un `ValueNotifier<T?>` inicializado con `value` en `initState` y sincronizado en `didUpdateWidget` cuando `widget.value != _notifier.value`.
- RF-5: En `build`, pasar `_notifier` como `valueListenable` a `DropdownButtonFormField2`, manteniendo `onChanged` que actualiza `_notifier.value` y llama a `widget.onChanged`.
- RF-6: Cambiar la base de `CustomDropdownMenuItem` de `fm.DropdownMenuItem<T>` a `DropdownItem<T>`, preservando `label`, `padding`, `_type` y el factory `navigator`.
- RF-7: Eliminar el uso de `menuItemStyleData.customHeights`; asignar `height` en cada `CustomDropdownMenuItem` según su tipo (navigator: 38, resto: `kMinInteractiveDimension`).
- RF-8: Actualizar el cast `items?.cast<fm.DropdownMenuItem<T>>()` a `items?.cast<DropdownItem<T>>()`.
- RF-9: Mantener `export 'package:dropdown_button2/dropdown_button2.dart'` para que los consumidores sigan accediendo a `DropdownItem`, `DropdownStyleData`, etc.

### 4.3 Adaptación de `AcnooDateFilterDropdown`

- RF-10: Poseer un `ValueNotifier<DateFilterDropdownItem?>` en el `State`, inicializado con `_selectedValue` en `initState` y actualizado en `_updateDropdownItems`, `_updateSelection` y `_setCustomDateRange`.
- RF-11: Pasar el notifier como `valueListenable` a `DropdownButtonFormField2` y `DropdownButton2`.
- RF-12: Convertir los items a `DropdownItem<DateFilterDropdownItem>` (en lugar de `fm.DropdownMenuItem`).

### 4.4 Adaptación de `MortgageInputModal`

- RF-13: Pasar `selectedDownPaymentTypeNotifier` (ya existente) como `valueListenable` a `DropdownButton2<DownPaymentType>`.
- RF-14: Convertir los items a `DropdownItem<DownPaymentType>`.

### 4.5 Adaptación de `FrequencySelectorField`

- RF-15: Crear un `ValueNotifier<String?>(selectedFrequency)` y pasarlo como `valueListenable` a `DropdownButton2<String?>`.
- RF-16: Convertir los items a `DropdownItem<String?>`.
- RF-17: En `onChanged`, actualizar el notifier y llamar a `onFrequencyChanged`.

### 4.6 Documentación

- RF-18: Actualizar `docs/dependency-overrides.md` con la nueva versión resuelta y la justificación (alineación con `material_ui`).
- RF-19: Marcar P5-1i como implementado en `.analisis/plan_accion.md` (tabla de majors diferidos y sección de estado).

## 5. Requisitos no funcionales

- RNF-1: `fvm flutter analyze --fatal-infos` → 0 issues.
- RNF-2: `fvm flutter test` → todos en verde (517 baseline).
- RNF-3: `fvm flutter pub get --enforce-lockfile` → exitoso tras el commit del lockfile.
- RNF-4: Sin cambios en el tamaño de bundle perceptibles.
- RNF-5: Sin cambios en contratos con el backend ni en UX.
- RNF-6: El wrapper `CustomDropdown` mantiene su API pública para no forzar cambios en ~20 consumidores.

## 6. Diseño técnico

- **Archivos a modificar:**
  - `pubspec.yaml` (1 línea).
  - `pubspec.lock` (regenerado por `pub get`).
  - `lib/app/widgets/custom_dropdown/_custom_dropdown.dart` (wrapper + items + alturas).
  - `lib/app/widgets/acnoo_date_filter_dropdown/_acnoo_date_filter_dropdown.dart` (notifier + items).
  - `lib/app/pages/common/pages/property_details/components/mortgage_calculator/_mortgage_calculator.dart` (valueListenable + items).
  - `lib/app/pages/landlord/landlord_property/landlord_manage_property/components/_common_dropdowns.dart` (FrequencySelectorField).
  - `docs/dependency-overrides.md` (sección de dropdown_button2).
  - `.analisis/plan_accion.md` (marcar P5-1i implementado).
- **Archivos que NO se modifican:**
  - Los ~20 consumidores de `CustomDropdown` (API estable).
  - `android/`, `ios/` (sin cambios nativos).
- **Dependencias transitivas nuevas:** `cupertino_ui` (requerida por `dropdown_button2` 4.0.0). No requiere configuración.
- **Riesgo de resolución:** `dropdown_button2` 4.0.0 requiere `material_ui ^1.11.1`; el proyecto tiene `1.11.1`, por lo que no hay conflicto. El spike lo confirmó.

## 7. Plan de implementación

1. Editar `pubspec.yaml`: `dropdown_button2: ^2.3.9` → `dropdown_button2: ^4.0.0`.
2. Ejecutar `fvm flutter pub get`.
3. Adaptar `lib/app/widgets/custom_dropdown/_custom_dropdown.dart`:
   - Convertir `CustomDropdown` a `StatefulWidget` con `ValueNotifier` interno.
   - Cambiar `CustomDropdownMenuItem` para extender `DropdownItem<T>`.
   - Asignar `height` por tipo y eliminar `customHeights`.
   - Actualizar cast a `DropdownItem<T>`.
4. Adaptar `lib/app/widgets/acnoo_date_filter_dropdown/_acnoo_date_filter_dropdown.dart` (notifier + items `DropdownItem`).
5. Adaptar `lib/app/pages/.../mortgage_calculator/_mortgage_calculator.dart` (`valueListenable` + items `DropdownItem`).
6. Adaptar `lib/app/pages/.../_common_dropdowns.dart` (`FrequencySelectorField`).
7. Ejecutar `fvm flutter analyze --fatal-infos` (esperado: 0 issues).
8. Ejecutar `fvm flutter test` (esperado: 517/517 verde).
9. Ejecutar `fvm flutter pub get --enforce-lockfile` (verificar reproducibilidad).
10. Actualizar `docs/dependency-overrides.md` y `.analisis/plan_accion.md`.
11. Commit en rama `spec-05-p5-1i-migracion-dropdown-button2-2-a-4` y abrir PR.

## 8. Criterios de aceptación

- CA-1: `pubspec.yaml` contiene `dropdown_button2: ^4.0.0`. ✅ (pendiente)
- CA-2: `pubspec.lock` resuelve `dropdown_button2` a `4.0.0` (o compatible 4.x). ✅ (pendiente)
- CA-3: `fvm flutter pub get --enforce-lockfile` exitoso. ⏳
- CA-4: `fvm flutter analyze --fatal-infos` → 0 issues. ⏳
- CA-5: `fvm flutter test` → todos en verde (517 baseline). ⏳
- CA-6: `CustomDropdown` mantiene su API pública (diff de consumidores vacío). ⏳
- CA-7: Smoke manual: dropdowns de propiedad, renta, mortgage y filtro de fecha funcionan (selección, clear, validación). ⏳ (pendiente manual)
- CA-8: `docs/dependency-overrides.md` y `.analisis/plan_accion.md` reflejan P5-1i implementado. ⏳

## 9. Riesgos y mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|
| Breaking de `value` → `valueListenable` en wrapper | Media | Alto | Wrapper `StatefulWidget` con `ValueNotifier` interno; API pública estable |
| Breaking de `DropdownMenuItem` → `DropdownItem` en usos directos | Media | Medio | Adaptación mecánica en 4 archivos; `analyze` valida |
| Pérdida de alturas personalizadas (38 vs 48) | Baja | Bajo | `height` por `DropdownItem` según tipo |
| Herencia de `InputDecorationTheme` altera padding/bordes | Media | Bajo | Smoke manual CA-7; revertir si hay regresión visual |
| Regresión en formularios (`DropdownButtonFormField2`) | Media | Medio | `FormField` sigue gestionando `state.value`; `onChanged` llama `state.didChange` |
| `cupertino_ui` transitivo introduce conflictos futuros | Baja | Bajo | Documentado; se puede declarar explícitamente si se necesita |

## 10. Fuera de alcance

- Adopción de `valueListenable` en los ~20 consumidores de `CustomDropdown`.
- Widget/provider tests nuevos (P5-2).
- Migración de otras dependencias (P5-1j…P5-1q).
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

**Decisión final de la evaluación:** la migración a `dropdown_button2` 4.0.0 es recomendable y de riesgo medio porque (a) el proyecto ya está en `material_ui` 1.11.1, (b) la 4.0.0 es la primera línea que migra a `material_ui`/`cupertino_ui` y hereda `InputDecorationTheme`, (c) el wrapper `CustomDropdown` puede absorber el breaking de `value` → `valueListenable` manteniendo la API pública, y (d) el costo es acotado a 4 archivos de uso directo más el wrapper. La línea 3.x se descarta por ser intermedia y no aportar la alineación con `material_ui`.