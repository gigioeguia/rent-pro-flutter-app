// tool/coverage_report.dart
//
// Lee un archivo lcov.info, filtra los registros de archivos generados,
// calcula el porcentaje de cobertura de lineas sobre lib/ y falla si no
// alcanza el umbral indicado.
//
// En modo por modulos (si existe tool/coverage_modules.json o se pasa
// --modules-config=<path>), asigna cada archivo fuente al primer modulo cuyo
// glob coincida, calcula LF/LH por modulo, imprime una tabla por modulo,
// escribe coverage/modules.json y falla si algun modulo con umbral no lo
// alcanza o si el global es menor al umbral global.
//
// Uso:
//   dart run tool/coverage_report.dart [--input=coverage/lcov.info]
//                                    [--output=coverage/lcov.info]
//                                    [--threshold=20.0]
//                                    [--modules-config=tool/coverage_modules.json]
//
// Codigos de salida:
//   0 -> cobertura >= umbral
//   1 -> cobertura < umbral
//   2 -> error de uso o de archivo

import 'dart:convert';
import 'dart:io';

const List<String> _generatedSuffixes = <String>[
  '.g.dart',
  '.freezed.dart',
  '.gr.dart',
];

bool _isGenerated(String sourceFile) {
  final normalized = sourceFile.replaceAll('\\', '/');
  final basename = normalized.split('/').last;

  if (basename == 'strings.g.dart') return true;
  for (final suffix in _generatedSuffixes) {
    if (basename.endsWith(suffix)) return true;
  }
  if (normalized.startsWith('lib/generated/')) return true;
  if (normalized.contains('/generated/')) return true;
  if (normalized.startsWith('lib/dev_tool/')) return true;
  return false;
}

bool _isLib(String sourceFile) {
  final normalized = sourceFile.replaceAll('\\', '/');
  return normalized == 'lib' ||
      normalized.startsWith('lib/') ||
      normalized.startsWith('lib\\');
}

// --- Glob matching (soporte *, **) ---

String _globToRegex(String glob) {
  final buffer = StringBuffer('^');
  int i = 0;
  while (i < glob.length) {
    final c = glob[i];
    if (c == '*') {
      if (i + 1 < glob.length && glob[i + 1] == '*') {
        buffer.write('.*');
        i += 2;
        // Consumir separador opcional tras **
        if (i < glob.length && (glob[i] == '/' || glob[i] == '\\')) {
          // mantener el separador literal ya cubierto por .*? no, lo incluimos
        }
      } else {
        buffer.write('[^/\\\\]*');
        i += 1;
      }
    } else if (c == '?') {
      buffer.write('[^/\\\\]');
      i += 1;
    } else {
      buffer.write(RegExp.escape(c));
      i += 1;
    }
  }
  buffer.write('\$');
  return buffer.toString();
}

bool _matchGlob(String path, String glob) {
  final normalizedPath = path.replaceAll('\\', '/');
  final normalizedGlob = glob.replaceAll('\\', '/');
  try {
    return RegExp(_globToRegex(normalizedGlob)).hasMatch(normalizedPath);
  } catch (_) {
    return false;
  }
}

// --- Config de modulos ---

class _ModuleConfig {
  _ModuleConfig({required this.name, required this.globs, this.threshold});

  final String name;
  final List<String> globs;
  final double? threshold;
}

class _ModulesConfig {
  _ModulesConfig({
    required this.globalThreshold,
    required this.modules,
    required this.fallbackModule,
  });

  final double globalThreshold;
  final List<_ModuleConfig> modules;
  final String fallbackModule;
}

_ModulesConfig? _loadModulesConfig(String path) {
  final file = File(path);
  if (!file.existsSync()) return null;
  try {
    final decoded = jsonDecode(file.readAsStringSync());
    if (decoded is! Map<String, dynamic>) return null;
    final modulesRaw = decoded['modules'];
    if (modulesRaw is! List) return null;
    final modules = <_ModuleConfig>[];
    for (final m in modulesRaw) {
      if (m is! Map<String, dynamic>) continue;
      final name = m['name'];
      final globs = m['globs'];
      if (name is! String || globs is! List) continue;
      modules.add(_ModuleConfig(
        name: name,
        globs: globs.whereType<String>().toList(),
        threshold: (m['threshold'] is num) ? (m['threshold'] as num).toDouble() : null,
      ));
    }
    final globalThreshold = (decoded['globalThreshold'] is num)
        ? (decoded['globalThreshold'] as num).toDouble()
        : 20.0;
    final fallback = (decoded['fallbackModule'] is String)
        ? decoded['fallbackModule'] as String
        : 'other';
    return _ModulesConfig(
      globalThreshold: globalThreshold,
      modules: modules,
      fallbackModule: fallback,
    );
  } catch (_) {
    return null;
  }
}

String _assignModule(String path, _ModulesConfig config) {
  for (final module in config.modules) {
    for (final glob in module.globs) {
      if (_matchGlob(path, glob)) {
        return module.name;
      }
    }
  }
  return config.fallbackModule;
}

// --- Main ---

Future<void> main(List<String> args) async {
  String inputPath = 'coverage/lcov.info';
  String outputPath = 'coverage/lcov.info';
  double threshold = 2.0;
  String modulesConfigPath = '';

  bool modulesConfigExplicit = false;

  for (final arg in args) {
    if (arg.startsWith('--input=')) {
      inputPath = arg.substring('--input='.length);
    } else if (arg.startsWith('--input')) {
      final parts = arg.split(RegExp(r'\s+'));
      if (parts.length == 2) inputPath = parts[1];
    } else if (arg.startsWith('--output=')) {
      outputPath = arg.substring('--output='.length);
    } else if (arg.startsWith('--threshold=')) {
      final parsed = double.tryParse(arg.substring('--threshold='.length));
      if (parsed == null) {
        stderr.writeln('Invalid --threshold value: ${arg.substring('--threshold='.length)}');
        exit(2);
      }
      threshold = parsed;
    } else if (arg.startsWith('--modules-config=')) {
      modulesConfigPath = arg.substring('--modules-config='.length);
      modulesConfigExplicit = true;
    } else if (arg == '--help' || arg == '-h') {
      stdout.writeln(
        'Usage: dart run tool/coverage_report.dart '
        '[--input=coverage/lcov.info] [--output=coverage/lcov.info] '
        '[--threshold=20.0] [--modules-config=tool/coverage_modules.json]',
      );
      exit(0);
    } else {
      stderr.writeln('Unknown argument: $arg');
      exit(2);
    }
  }

  // Resolver config de modulos.
  _ModulesConfig? modulesConfig;
  if (modulesConfigExplicit) {
    if (modulesConfigPath.isNotEmpty) {
      modulesConfig = _loadModulesConfig(modulesConfigPath);
      if (modulesConfig == null) {
        stderr.writeln('Modules config not found or invalid: $modulesConfigPath');
        exit(2);
      }
    }
  } else {
    const defaultPath = 'tool/coverage_modules.json';
    if (File(defaultPath).existsSync()) {
      modulesConfig = _loadModulesConfig(defaultPath);
    }
  }

  final inputFile = File(inputPath);
  if (!inputFile.existsSync()) {
    stderr.writeln('Coverage file not found: $inputPath');
    stderr.writeln('Run "flutter test --coverage" first.');
    exit(2);
  }

  final content = inputFile.readAsStringSync();
  final records = <String>[];
  final buffer = StringBuffer();
  for (final line in content.split('\n')) {
    buffer.writeln(line);
    if (line.trim() == 'end_of_record') {
      records.add(buffer.toString());
      buffer.clear();
    }
  }

  final keptRecords = <String>[];
  int totalLf = 0;
  int totalLh = 0;
  int filesConsidered = 0;

  // Estado por modulo.
  final moduleFiles = <String, int>{};
  final moduleLf = <String, int>{};
  final moduleLh = <String, int>{};
  final moduleFileList = <String, List<String>>{};

  if (modulesConfig != null) {
    moduleFiles[modulesConfig.fallbackModule] = 0;
    moduleLf[modulesConfig.fallbackModule] = 0;
    moduleLh[modulesConfig.fallbackModule] = 0;
    moduleFileList[modulesConfig.fallbackModule] = <String>[];
    for (final m in modulesConfig.modules) {
      moduleFiles[m.name] = 0;
      moduleLf[m.name] = 0;
      moduleLh[m.name] = 0;
      moduleFileList[m.name] = <String>[];
    }
  }

  final globalThreshold = (modulesConfig != null)
      ? (threshold == 2.0 ? modulesConfig.globalThreshold : threshold)
      : threshold;

  for (final record in records) {
    String? sourceFile;
    int lf = 0;
    int lh = 0;
    for (final line in record.split('\n')) {
      if (line.startsWith('SF:')) {
        sourceFile = line.substring(3).trim();
      } else if (line.startsWith('LF:')) {
        lf = int.tryParse(line.substring(3).trim()) ?? 0;
      } else if (line.startsWith('LH:')) {
        lh = int.tryParse(line.substring(3).trim()) ?? 0;
      }
    }

    if (sourceFile == null) continue;

    if (_isGenerated(sourceFile)) continue;

    keptRecords.add(record);

    if (_isLib(sourceFile)) {
      totalLf += lf;
      totalLh += lh;
      filesConsidered++;

      if (modulesConfig != null) {
        final moduleName = _assignModule(sourceFile, modulesConfig);
        moduleFiles[moduleName] = (moduleFiles[moduleName] ?? 0) + 1;
        moduleLf[moduleName] = (moduleLf[moduleName] ?? 0) + lf;
        moduleLh[moduleName] = (moduleLh[moduleName] ?? 0) + lh;
        (moduleFileList[moduleName] ??= <String>[]).add(sourceFile);
      }
    }
  }

  final outputFile = File(outputPath);
  outputFile.parent.createSync(recursive: true);
  outputFile.writeAsStringSync(keptRecords.join(''));

  final percentage = totalLf == 0 ? 0.0 : (totalLh / totalLf) * 100.0;

  // --- Modo por modulos ---
  if (modulesConfig != null) {
    stdout.writeln('Coverage report (per module)');
    stdout.writeln('  Files considered: $filesConsidered');
    stdout.writeln('  Lines total (LF): $totalLf');
    stdout.writeln('  Lines covered (LH): $totalLh');
    stdout.writeln('  Coverage (global): ${percentage.toStringAsFixed(2)}%');
    stdout.writeln('  Global threshold: ${globalThreshold.toStringAsFixed(2)}%');
    stdout.writeln('');
    stdout.writeln('  ${'Module'.padRight(16)} ${'Files'.padLeft(6)} ${'LF'.padLeft(8)} ${'LH'.padLeft(8)} ${'Cover'.padLeft(8)} ${'Threshold'.padLeft(10)} Status');
    stdout.writeln('  ${'-' * 16} ${'-' * 6} ${'-' * 8} ${'-' * 8} ${'-' * 8} ${'-' * 10} ${'-' * 8}');

    final moduleNames = <String>[
      ...modulesConfig.modules.map((m) => m.name),
      modulesConfig.fallbackModule,
    ];

    var hasFailure = false;

    final modulesJson = <Map<String, dynamic>>[];

    for (final name in moduleNames) {
      final files = moduleFiles[name] ?? 0;
      if (files == 0 && name == modulesConfig.fallbackModule) {
        // No listar fallback vacio.
      }
      if (files == 0 && !(modulesConfig.modules.any((m) => m.name == name))) {
        continue;
      }
      final lf = moduleLf[name] ?? 0;
      final lh = moduleLh[name] ?? 0;
      final pct = lf == 0 ? 0.0 : (lh / lf) * 100.0;
      final moduleConfig = modulesConfig.modules.firstWhere(
        (m) => m.name == name,
        orElse: () => _ModuleConfig(name: name, globs: const <String>[], threshold: null),
      );
      final thr = moduleConfig.threshold;
      String status;
      if (thr == null) {
        status = 'info';
      } else if (pct + 1e-9 >= thr) {
        status = 'OK';
      } else {
        status = 'FAIL';
        hasFailure = true;
      }
      stdout.writeln(
        '  ${name.padRight(16)} ${files.toString().padLeft(6)} ${lf.toString().padLeft(8)} ${lh.toString().padLeft(8)} ${pct.toStringAsFixed(2).padLeft(7)}% ${(thr == null ? '-' : thr.toStringAsFixed(2)).padLeft(10)} $status',
      );

      modulesJson.add(<String, dynamic>{
        'module': name,
        'files': files,
        'LF': lf,
        'LH': lh,
        'percent': double.parse(pct.toStringAsFixed(2)),
        'threshold': thr,
        'status': status,
        'fileList': moduleFileList[name] ?? <String>[],
      });
    }

    // Global.
    String globalStatus;
    if (percentage + 1e-9 >= globalThreshold) {
      globalStatus = 'OK';
    } else {
      globalStatus = 'FAIL';
      hasFailure = true;
    }
    stdout.writeln('');
    stdout.writeln('  Global: ${percentage.toStringAsFixed(2)}% (threshold ${globalThreshold.toStringAsFixed(2)}%) -> $globalStatus');

    // Escribir modules.json.
    try {
      final modulesOutput = File('coverage/modules.json');
      modulesOutput.parent.createSync(recursive: true);
      final jsonContent = const JsonEncoder.withIndent('  ').convert(<String, dynamic>{
        'global': <String, dynamic>{
          'files': filesConsidered,
          'LF': totalLf,
          'LH': totalLh,
          'percent': double.parse(percentage.toStringAsFixed(2)),
          'threshold': globalThreshold,
          'status': globalStatus,
        },
        'modules': modulesJson,
      });
      modulesOutput.writeAsStringSync(jsonContent);
      stdout.writeln('  Modules report written: coverage/modules.json');
    } catch (e) {
      stderr.writeln('Warning: could not write coverage/modules.json: $e');
    }

    if (hasFailure) {
      stdout.writeln('  Status: FAIL (below threshold)');
      exit(1);
    } else {
      stdout.writeln('  Status: OK');
      exit(0);
    }
  }

  // --- Modo global (retrocompatible) ---
  stdout.writeln('Coverage report');
  stdout.writeln('  Files considered: $filesConsidered');
  stdout.writeln('  Lines total (LF): $totalLf');
  stdout.writeln('  Lines covered (LH): $totalLh');
  stdout.writeln('  Coverage: ${percentage.toStringAsFixed(2)}%');
  stdout.writeln('  Threshold: ${threshold.toStringAsFixed(2)}%');

  if (percentage + 1e-9 >= threshold) {
    stdout.writeln('  Status: OK');
    exit(0);
  } else {
    stdout.writeln('  Status: FAIL (below threshold)');
    exit(1);
  }
}