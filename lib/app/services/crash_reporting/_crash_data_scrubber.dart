// ignore_for_file: deprecated_member_use
import 'package:sentry_flutter/sentry_flutter.dart';

/// Sanea payloads de crash reporting eliminando datos sensibles (deny-list).
class CrashDataScrubber {
  const CrashDataScrubber();

  static const Set<String> sensitiveKeys = <String>{
    'email',
    'phone',
    'telephone',
    'mobile',
    'token',
    'access_token',
    'refresh_token',
    'auth',
    'authorization',
    'password',
    'passwd',
    'secret',
    'api_key',
    'apikey',
    'key',
    'bearer',
    'cookie',
    'set-cookie',
    'body',
    'payload',
    'request',
    'response',
    'query',
    'query_params',
    'headers',
    'name',
    'first_name',
    'last_name',
    'full_name',
    'address',
    'street',
    'city',
    'zip',
    'postal_code',
    'file',
    'file_path',
    'path',
    'filename',
    'receipt',
    'note',
    'payment_note',
    'card',
    'cvv',
    'iban',
    'account',
  };

  static final RegExp _emailRegex =
      RegExp(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}');

  static final RegExp _tokenRegex = RegExp(r'[A-Za-z0-9_\-]{32,}');

  bool isSensitiveKey(String key) {
    final lower = key.toLowerCase();
    if (sensitiveKeys.contains(lower)) return true;
    for (final sensitive in sensitiveKeys) {
      if (lower.contains(sensitive)) return true;
    }
    return false;
  }

  Object? scrubValue(Object? value, {int depth = 0}) {
    if (depth > 6) return '[truncated]';
    if (value == null) return null;
    if (value is bool || value is num) return value;
    if (value is Map) {
      final result = <String, Object?>{};
      value.forEach((k, v) {
        final key = k.toString();
        if (isSensitiveKey(key)) {
          result[key] = '[redacted]';
        } else {
          result[key] = scrubValue(v, depth: depth + 1);
        }
      });
      return result;
    }
    if (value is List) {
      return value
          .map((e) => scrubValue(e, depth: depth + 1))
          .toList(growable: false);
    }
    if (value is String) {
      if (value.length > 500) {
        return '${value.substring(0, 500)}…[truncated]';
      }
      if (_emailRegex.hasMatch(value) || _tokenRegex.hasMatch(value)) {
        return '[redacted]';
      }
      return value;
    }
    return '[unsupported]';
  }

  Map<String, Object?> scrubMap(Map<String, Object?>? input) {
    if (input == null) return <String, Object?>{};
    final scrubbed = scrubValue(input);
    if (scrubbed is Map<String, Object?>) return scrubbed;
    if (scrubbed is Map) {
      return scrubbed.map((k, v) => MapEntry(k.toString(), v));
    }
    return <String, Object?>{};
  }

  SentryEvent? scrubEvent(SentryEvent event) {
    // Usuario: solo id opaco.
    if (event.user != null) {
      event.user = SentryUser(id: event.user!.id);
    }

    // Request: método + path sin query, sin headers/body/cookies.
    if (event.request != null) {
      final uri = event.request!.url;
      String? pathOnly;
      if (uri != null) {
        try {
          final parsed = Uri.parse(uri);
          pathOnly = parsed.path;
          if (pathOnly.isEmpty) pathOnly = '/';
        } catch (_) {
          pathOnly = uri.split('?').first;
        }
      }
      event.request = SentryRequest(
        method: event.request!.method,
        url: pathOnly,
        headers: null,
        data: null,
        cookies: null,
      );
    }

    // Contexts: scrub recursivo.
    if (event.contexts.isNotEmpty) {
      final newContexts = Contexts();
      event.contexts.forEach((key, value) {
        if (value is Map) {
          newContexts[key] = scrubValue(value);
        } else {
          newContexts[key] = value;
        }
      });
      // Reemplazar contexts iterando (Contexts extiende Map).
      event.contexts.clear();
      newContexts.forEach((k, v) => event.contexts[k] = v);
    }

    // Extra.
    if (event.extra != null && event.extra!.isNotEmpty) {
      event.extra = scrubMap(
        event.extra!.map((k, v) => MapEntry(k.toString(), v)),
      );
    }

    // Tags: eliminar sensibles, scrub valores string.
    if (event.tags != null && event.tags!.isNotEmpty) {
      final newTags = <String, String>{};
      event.tags!.forEach((k, v) {
        if (isSensitiveKey(k)) return;
        newTags[k] = v.toString();
      });
      event.tags = newTags;
    }

    // Breadcrumbs.
    if (event.breadcrumbs != null && event.breadcrumbs!.isNotEmpty) {
      final scrubbed = <Breadcrumb>[];
      for (final b in event.breadcrumbs!) {
        final s = scrubBreadcrumb(b);
        if (s != null) scrubbed.add(s);
      }
      event.breadcrumbs = scrubbed;
    }

    return event;
  }

  Breadcrumb? scrubBreadcrumb(Breadcrumb? breadcrumb) {
    if (breadcrumb == null) return null;
    if (breadcrumb.data != null && breadcrumb.data!.isNotEmpty) {
      breadcrumb.data = scrubMap(
        breadcrumb.data!.map((k, v) => MapEntry(k.toString(), v)),
      );
    }
    final message = breadcrumb.message;
    if (message != null &&
        (_emailRegex.hasMatch(message) || _tokenRegex.hasMatch(message))) {
      breadcrumb.message = '[redacted]';
    }
    return breadcrumb;
  }
}