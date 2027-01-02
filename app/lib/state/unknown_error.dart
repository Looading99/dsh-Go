import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/services.dart' show PlatformException;

import '../l10n/l10n.dart';

final _safeCode = RegExp(r'^[a-zA-Z0-9][a-zA-Z0-9_./-]{0,63}$');
final _httpCode = RegExp(r'^HTTP \d{3}$');

/// Validates a machine error code for user-visible diagnostic display.
/// Rejects spaces, paths, or free-form server messages.
String? sanitizeErrorCode(String? raw) {
  if (raw == null) return null;
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return null;
  if (_httpCode.hasMatch(trimmed)) return trimmed;
  return _safeCode.hasMatch(trimmed) ? trimmed : null;
}

/// Extracts a safe machine error code from common exception types.
String? safeErrorCode(Object error, {String? fallbackCode}) {
  final raw = switch (error) {
    PlatformException(:final code) => code,
    DshRemoteException(:final code) => code,
    DshHttpException(:final statusCode) => 'HTTP $statusCode',
    _ => fallbackCode,
  };
  return sanitizeErrorCode(raw);
}

/// Explicit unknown-error copy with a safe machine code when available.
String unknownErrorText(Object error, {String? code}) =>
    unknownErrorTextFromCode(code != null ? sanitizeErrorCode(code) : safeErrorCode(error));

/// Formats [rawCode] into an explicit unknown-error message if it is a safe
/// machine code, otherwise falls back to [L10n.stateUnknownError].
String unknownErrorTextFromCode(String? rawCode) => switch (sanitizeErrorCode(rawCode)) {
  final code? => appL10n.stateUnknownErrorWithCode(code),
  null => appL10n.stateUnknownError,
};
