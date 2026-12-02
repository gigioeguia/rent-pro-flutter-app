# Toolchain Android y builds — Rent Pro

Referencia reproducible para builds Android (debug/release). Mantener estas versiones sincronizadas con `.fvmrc` y los archivos de Gradle.

## Versiones fijadas

| Componente | Versión | Archivo |
|---|---|---|
| Flutter (FVM) | 3.50.1 | `.fvmrc` |
| Dart | 3.14.0 | (provisto por Flutter) |
| Gradle (wrapper) | 9.5.0 | `android/gradle/wrapper/gradle-wrapper.properties` |
| Android Gradle Plugin (AGP) | 9.3.1 | `android/settings.gradle` (`com.android.application`) |
| Kotlin Gradle Plugin | 2.4.20 | `android/settings.gradle` (`org.jetbrains.kotlin.android`) |
| NDK | 28.2.13676358 | `android/app/build.gradle` (`ndkVersion`) |
| compileSdk | 37 | `android/app/build.gradle` |
| targetSdk | 35 | `android/app/build.gradle` |
| Java/JVM | 17 | `android/app/build.gradle` (`compileOptions`/`kotlinOptions`) |

## Reglas para no romper el build

1. **Usar siempre `fvm flutter`**, no el `flutter` del sistema (puede ser una versión distinta). El `local.properties` apunta a `/home/ppeguia/fvm/versions/3.50.1`.
2. **Nombre de la distribución de Gradle**: debe ser `gradle-9.5.0-bin.zip` (no `gradle-9.5.0.0` ni con sufijo `-all` inventado). Gradle publica la release 9.5.0 como `gradle-9.5.0-bin.zip`/`-all.zip`; usar sufijos inexistentes produce 404 en `services.gradle.org`.
3. **`flutter_inappwebview`**: se fija a `6.2.0-beta.3` en `pubspec.yaml` porque la versión estable `6.1.5` usa `proguard-android.txt`, que AGP 9 ya no soporta. La beta usa `proguard-android-optimize.txt`. No bajar a la estable mientras se use AGP 9.
4. **NDK**: AGP 9 exige NDK `28.2.13676358` para los plugins nativos. Mantener `ndkVersion` actualizado si se agrega un plugin que requiera una versión mayor.
5. **No commitear** keystore, `key.properties` ni secretos. Ver `docs/README.md` §6.3.5.

## Comandos de build

```bash
# Dependencias
fvm flutter pub get

# Análisis y tests (quality gate)
fvm flutter analyze --fatal-infos
fvm flutter test

# Debug
fvm flutter build apk --debug

# Release (requiere credenciales de firma, ver docs/README.md §6.3.5)
fvm flutter build apk --release \
  --dart-define=ENVATO_TOKEN=YOUR_ENVATO_AUTHOR_TOKEN \
  --dart-define=PURCHASE_CODE=YOUR_PURCHASE_CODE
```

## Solución de problemas frecuentes

- **404 al descargar Gradle** (`services.gradle.org` → `github.com/.../vX.Y.Z/gradle-X.Y.Z-all.zip`): el `distributionUrl` del wrapper tiene una versión inexistente. Corregir a una versión publicada (ver lista en `https://services.gradle.org/distributions/`).
- **"Gradle version lower than Flutter's minimum (9.3.1)"**: subir `distributionUrl` a `>= 9.3.1` (recomendado `9.5.0`).
- **"AGP version lower than Flutter's minimum (9.1.1)"**: subir `com.android.application` en `android/settings.gradle` a `>= 9.1.1` (recomendado `9.3.1`) y ajustar Kotlin a `2.4.20`.
- **`getDefaultProguardFile('proguard-android.txt')` no soportado**: usar `flutter_inappwebview: 6.2.0-beta.3` o patchear el plugin a `proguard-android-optimize.txt`.
- **Aviso de NDK**: fijar `ndkVersion = "28.2.13676358"` en `android/app/build.gradle`.
- **Licencia Envato/purchase code**: sin `--dart-define` el arranque falla en modo cerrado (en release). En debug, si no se proporcionan credenciales, se omite la validación (bypass en `splash_view.dart` guardado con `kDebugMode`).

## Actualización futura del toolchain

Al subir Flutter/AGP/Gradle, revisar:
1. `flutter doctor` y el mensaje de "minimum supported version" de `flutter build`.
2. Compatibilidad AGP↔Gradle en la tabla de Flutter (`gradle_utils.dart` del SDK).
3. Plugins con código nativo (NDK) y proguard.
4. Ejecutar `fvm flutter analyze --fatal-infos` y `fvm flutter test` antes de mergear.