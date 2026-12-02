import 'dart:io';

import 'package:yaml/yaml.dart';

const _configPath = 'customization.yaml';
const _appConfigPath = 'lib/app/core/static/app_config/_app_config.dart';
const _androidBuildGradle = 'android/app/build.gradle';
const _androidManifest = 'android/app/src/main/AndroidManifest.xml';
const _iosInfoPlist = 'ios/Runner/Info.plist';
const _iosPbxproj = 'ios/Runner.xcodeproj/project.pbxproj';
const _androidMainKtBase = 'android/app/src/main/kotlin';

class Customization {
  Customization({
    required this.appName,
    required this.packageName,
    required this.baseUrl,
    required this.applyPackageName,
  });

  final String appName;
  final String packageName;
  final String baseUrl;
  final bool applyPackageName;
}

class ChangeRecord {
  ChangeRecord(this.file, this.description);
  final String file;
  final String description;
}

Future<void> main(List<String> args) async {
  final cliApplyPackageName = args.contains('--apply-package-name');
  final changes = <ChangeRecord>[];
  final checks = <String>[];

  final config = _loadConfig();
  final applyPackageName = config.applyPackageName || cliApplyPackageName;

  _validateConfig(config);

  final current = _readCurrentState();

  // Package name is the risky operation: explicit opt-in required.
  if (current.packageName != config.packageName && !applyPackageName) {
    stderr.writeln(
      '[customize] ABORT: package_name difiere '
      '("${current.packageName}" -> "${config.packageName}").\n'
      'Esta operación es riesgosa (applicationId/bundleId, Firebase, firmas, store).\n'
      'Para aplicarla explícitamente:\n'
      '  - Establece apply_package_name: true en customization.yaml, o\n'
      '  - Ejecuta: dart run tool/customize.dart --apply-package-name',
    );
    exit(2);
  }

  // 1) AppConfig
  _syncAppConfig(config, changes);

  // 2) Platform labels + base-related app name labels
  _syncAndroidLabel(config.appName, changes);
  _syncIosLabels(config.appName, changes);

  // 3) Package name (opt-in)
  if (current.packageName != config.packageName && applyPackageName) {
    _syncAndroidPackage(current.packageName, config.packageName, changes);
    _syncIosPackage(current.packageName, config.packageName, changes);
    _syncMainActivityPackage(current.packageName, config.packageName, changes);
  }

  // 4) Consistency checks
  _runChecks(config, applyPackageName, checks);

  // 5) Summary
  stdout.writeln('\n[customize] Resumen');
  stdout.writeln('  Fuente: $_configPath');
  stdout.writeln('  apply_package_name: $applyPackageName');
  if (changes.isEmpty) {
    stdout.writeln('  Cambios: ninguno (ya estaba sincronizado).');
  } else {
    stdout.writeln('  Cambios:');
    for (final c in changes) {
      stdout.writeln('    - ${c.file}: ${c.description}');
    }
  }
  stdout.writeln('  Verificaciones:');
  for (final check in checks) {
    stdout.writeln('    - $check');
  }
  stdout.writeln('[customize] OK');
}

Customization _loadConfig() {
  final file = File(_configPath);
  if (!file.existsSync()) {
    stderr.writeln('[customize] ERROR: No se encontró $_configPath');
    exit(1);
  }
  final raw = file.readAsStringSync();
  final yaml = loadYaml(raw);
  if (yaml is! YamlMap) {
    stderr.writeln('[customize] ERROR: $_configPath debe ser un mapa YAML.');
    exit(1);
  }
  String readString(String key) {
    final value = yaml[key];
    if (value is! String || value.trim().isEmpty) {
      stderr.writeln('[customize] ERROR: "$key" debe ser un string no vacío.');
      exit(1);
    }
    return value.trim();
  }

  final apply = yaml['apply_package_name'];
  if (apply != null && apply is! bool) {
    stderr.writeln('[customize] ERROR: "apply_package_name" debe ser bool.');
    exit(1);
  }

  return Customization(
    appName: readString('app_name'),
    packageName: readString('package_name'),
    baseUrl: readString('base_url'),
    applyPackageName: apply as bool? ?? false,
  );
}

void _validateConfig(Customization config) {
  final packageRegex = RegExp(r'^[a-zA-Z][a-zA-Z0-9_]*(\.[a-zA-Z][a-zA-Z0-9_]*)+$');
  if (!packageRegex.hasMatch(config.packageName)) {
    stderr.writeln(
      '[customize] ERROR: package_name inválido "${config.packageName}". '
      'Usa formato tipo com.example.app',
    );
    exit(1);
  }
  final uri = Uri.tryParse(config.baseUrl);
  if (uri == null || !(uri.isScheme('http') || uri.isScheme('https')) || uri.host.isEmpty) {
    stderr.writeln('[customize] ERROR: base_url inválida "${config.baseUrl}".');
    exit(1);
  }
}

({String packageName, String appName, String baseUrl}) _readCurrentState() {
  final appConfig = File(_appConfigPath).readAsStringSync();
  String extract(String pattern, String label) {
    final m = RegExp(pattern).firstMatch(appConfig);
    if (m == null) {
      stderr.writeln('[customize] ERROR: No pude leer $label desde $_appConfigPath');
      exit(1);
    }
    return m.group(1)!;
  }

  return (
    packageName: extract("static const String orgDomain = '([^']*)';", 'orgDomain'),
    appName: extract("static const String appName = '([^']*)';", 'appName'),
    baseUrl: extract("static const String baseUrl = '([^']*)';", 'baseUrl'),
  );
}

void _syncAppConfig(Customization config, List<ChangeRecord> changes) {
  final file = File(_appConfigPath);
  final generated = '''
// GENERATED FILE - NO editar manualmente.
// Fuente de verdad: customization.yaml
// Para actualizar estos valores, edita customization.yaml y ejecuta:
//   fvm dart run tool/customize.dart
abstract class AppConfig {
  static const String appName = '${_escapeDart(config.appName)}';
  static const String orgDomain = '${_escapeDart(config.packageName)}';
  static const String baseUrl = '${_escapeDart(config.baseUrl)}';

  // Credenciales de licencia (Envato). Se inyectan en tiempo de build mediante
  // --dart-define para no commitear secretos. Si faltan, la validación falla
  // (fail-closed) y la app no arranca.
  static const String purchaseCode = String.fromEnvironment(
    'PURCHASE_CODE',
    defaultValue: '',
  );
  static const String envatoToken = String.fromEnvironment(
    'ENVATO_TOKEN',
    defaultValue: '',
  );
}
''';
  if (!file.existsSync() || file.readAsStringSync() != generated) {
    file.writeAsStringSync(generated);
    changes.add(ChangeRecord(_appConfigPath, 'generado desde customization.yaml'));
  }
}

void _syncAndroidLabel(String appName, List<ChangeRecord> changes) {
  final file = File(_androidManifest);
  final content = file.readAsStringSync();
  final updated = content.replaceFirstMapped(
    RegExp(r'android:label="([^"]*)"'),
    (m) => 'android:label="${_escapeXml(appName)}"',
  );
  if (updated != content) {
    file.writeAsStringSync(updated);
    changes.add(ChangeRecord(_androidManifest, 'android:label actualizado'));
  }
}

void _syncIosLabels(String appName, List<ChangeRecord> changes) {
  final file = File(_iosInfoPlist);
  var content = file.readAsStringSync();
  final escaped = _escapeXml(appName);
  final displayPattern = RegExp(
    r'(<key>CFBundleDisplayName</key>\s*<string>)([^<]*)(</string>)',
  );
  final namePattern = RegExp(
    r'(<key>CFBundleName</key>\s*<string>)([^<]*)(</string>)',
  );
  final updatedDisplay = content.replaceFirstMapped(displayPattern, (m) => '${m[1]}$escaped${m[3]}');
  final updated = updatedDisplay.replaceFirstMapped(namePattern, (m) => '${m[1]}$escaped${m[3]}');
  if (updated != content) {
    file.writeAsStringSync(updated);
    changes.add(ChangeRecord(_iosInfoPlist, 'CFBundleDisplayName/CFBundleName actualizados'));
  }
}

void _syncAndroidPackage(String oldPkg, String newPkg, List<ChangeRecord> changes) {
  final file = File(_androidBuildGradle);
  var content = file.readAsStringSync();
  final updated = content
      .replaceAll('namespace = "$oldPkg"', 'namespace = "$newPkg"')
      .replaceAll('applicationId = "$oldPkg"', 'applicationId = "$newPkg"');
  if (updated != content) {
    file.writeAsStringSync(updated);
    changes.add(ChangeRecord(_androidBuildGradle, 'namespace/applicationId actualizados'));
  }
}

void _syncIosPackage(String oldPkg, String newPkg, List<ChangeRecord> changes) {
  final file = File(_iosPbxproj);
  var content = file.readAsStringSync();
  final updated = content
      .replaceAll('PRODUCT_BUNDLE_IDENTIFIER = $oldPkg.RunnerTests;', 'PRODUCT_BUNDLE_IDENTIFIER = $newPkg.RunnerTests;')
      .replaceAll('PRODUCT_BUNDLE_IDENTIFIER = $oldPkg;', 'PRODUCT_BUNDLE_IDENTIFIER = $newPkg;');
  if (updated != content) {
    file.writeAsStringSync(updated);
    changes.add(ChangeRecord(_iosPbxproj, 'PRODUCT_BUNDLE_IDENTIFIER actualizado'));
  }
}

void _syncMainActivityPackage(String oldPkg, String newPkg, List<ChangeRecord> changes) {
  final oldPath = '$_androidMainKtBase/${oldPkg.replaceAll('.', '/')}';
  final newPath = '$_androidMainKtBase/${newPkg.replaceAll('.', '/')}';
  final oldDir = Directory(oldPath);
  if (!oldDir.existsSync()) {
    stderr.writeln('[customize] ERROR: No se encontró $oldPath para mover MainActivity.');
    exit(1);
  }
  final newDir = Directory(newPath);
  if (!newDir.existsSync()) {
    newDir.createSync(recursive: true);
  }

  for (final entity in oldDir.listSync().whereType<File>()) {
    final name = entity.uri.pathSegments.last;
    final target = File('$newPath/$name');
    var content = entity.readAsStringSync();
    content = content.replaceAll('package $oldPkg', 'package $newPkg');
    target.writeAsStringSync(content);
    entity.deleteSync();
    changes.add(ChangeRecord(target.path, 'movido desde $oldPath'));
  }

  _deleteEmptyParents(oldDir, Directory(_androidMainKtBase));
}

void _deleteEmptyParents(Directory dir, Directory stopAt) {
  var current = dir;
  while (current.path != stopAt.path) {
    if (!current.existsSync()) return;
    final children = current.listSync();
    if (children.isNotEmpty) return;
    current.deleteSync();
    current = current.parent;
  }
}

void _runChecks(Customization config, bool applyPackageName, List<String> checks) {
  final appConfig = File(_appConfigPath).readAsStringSync();
  _require(appConfig.contains("static const String appName = '${_escapeDart(config.appName)}';"),
      'AppConfig.appName', checks);
  _require(appConfig.contains("static const String baseUrl = '${_escapeDart(config.baseUrl)}';"),
      'AppConfig.baseUrl', checks);
  _require(appConfig.contains("static const String orgDomain = '${_escapeDart(config.packageName)}';"),
      'AppConfig.orgDomain', checks);

  final manifest = File(_androidManifest).readAsStringSync();
  _require(manifest.contains('android:label="${_escapeXml(config.appName)}"'),
      'AndroidManifest android:label', checks);

  final plist = File(_iosInfoPlist).readAsStringSync();
  _require(plist.contains('<key>CFBundleDisplayName</key>\n    <string>${_escapeXml(config.appName)}</string>') ||
      RegExp(r'<key>CFBundleDisplayName</key>\s*<string>' + RegExp.escape(_escapeXml(config.appName)) + r'</string>').hasMatch(plist),
      'iOS CFBundleDisplayName', checks);
  _require(RegExp(r'<key>CFBundleName</key>\s*<string>' + RegExp.escape(_escapeXml(config.appName)) + r'</string>').hasMatch(plist),
      'iOS CFBundleName', checks);

  final gradle = File(_androidBuildGradle).readAsStringSync();
  final pbx = File(_iosPbxproj).readAsStringSync();
  final hasGradlePkg = gradle.contains('namespace = "${config.packageName}"') && gradle.contains('applicationId = "${config.packageName}"');
  final hasIosPkg = pbx.contains('PRODUCT_BUNDLE_IDENTIFIER = ${config.packageName};');

  if (applyPackageName) {
    _require(hasGradlePkg, 'Android namespace/applicationId', checks);
    _require(hasIosPkg, 'iOS PRODUCT_BUNDLE_IDENTIFIER', checks);
    final mainKt = File('$_androidMainKtBase/${config.packageName.replaceAll('.', '/')}/MainActivity.kt');
    _require(mainKt.existsSync(), 'MainActivity en nuevo paquete', checks);
  } else {
    // Safe mode: if identifiers don't match config, we should have aborted earlier.
    _require(hasGradlePkg, 'Android namespace/applicationId (consistente)', checks);
    _require(hasIosPkg, 'iOS PRODUCT_BUNDLE_IDENTIFIER (consistente)', checks);
  }
}

void _require(bool condition, String label, List<String> checks) {
  if (!condition) {
    stderr.writeln('[customize] ERROR: verificación fallida: $label');
    exit(1);
  }
  checks.add('OK $label');
}

String _escapeDart(String s) => s.replaceAll('\\', '\\\\').replaceAll("'", "\\'");
String _escapeXml(String s) => s
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&apos;');
