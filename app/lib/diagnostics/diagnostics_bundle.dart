// The diagnostics bundle, one ZIP a user can attach to a
// bug report. Gathered into a [DiagnosticsSnapshot] first, so the archive
// itself is built by pure functions (and tested as such).
//
//   dsh-go-diagnostics-20261024-153012.zip
//   ├── summary.json       app and DSH versions, device, connection kind
//   ├── settings.json      app settings, secrets reduced to "set or not"
//   ├── app-evidence.json  bounded failure evidence the native side kept
//   └── app-errors.json    the app's own error log (when there are errors)
//
// Every string goes through `redactDiagnostics` on the way in.
// The on-device engine (its status, logs and crash records) is gone: this app
// reaches remote hosts only, so the bundle has no engine section.

import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' show ViewPadding;

import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../performance/performance_state.dart';
import '../state/android_features.dart';
import '../state/app_info.dart';
import '../state/connection_state.dart';
import '../state/settings_state.dart';
import 'diagnostics_channel.dart';
import 'app_error_log.dart';
import 'redact.dart';
import 'zip_writer.dart';

/// Everything a bundle is made of, read from the app and Android.
class DiagnosticsSnapshot {
  const DiagnosticsSnapshot({
    required this.at,
    required this.settings,
    this.native = const NativeDiagnostics(),
    this.appProcessMemory = const {},
    this.flutterWindow,
    this.connection = const {},
    this.performance = const {},
    this.appErrors = const [],
  });

  final DateTime at;
  final AppSettings settings;
  final NativeDiagnostics native;
  final Map<String, int> appProcessMemory;
  final Map<String, Object>? flutterWindow;

  /// Last observed connection state and remote link stage; may be stale.
  /// `not_observed` means no active observation is currently retained.
  final Map<String, Object?> connection;
  final Map<String, Object?> performance;
  final List<AppErrorRecord> appErrors;

}

abstract final class DiagnosticsBundle {
  static const mime = 'application/zip';

  /// `dsh-go-diagnostics-20261024-153012.zip` (ASCII: it travels through
  /// share targets and mail clients).
  static String fileName(DateTime at) {
    String two(int n) => n.toString().padLeft(2, '0');
    return 'dsh-go-diagnostics-${at.year}${two(at.month)}${two(at.day)}-'
        '${two(at.hour)}${two(at.minute)}${two(at.second)}.zip';
  }

  static Map<String, Object?> summary(DiagnosticsSnapshot s) {
    return {
      'generatedAt': s.at.toUtc().toIso8601String(),
      'timeZoneOffsetMinutes': s.at.timeZoneOffset.inMinutes,
      'app': {'version': AppInfo.version, ...s.native.app},
      'device': s.native.device,
      'manifest': s.native.manifest,
      'connection': s.connection,
      'performance': s.performance,
      'voice': voiceDiagnosticsFacts(s.native.voice),
      'evidence': diagnosticEvidenceFacts(s.native.evidence),
    };
  }

  /// The app's settings; the API key only as whether one is set.
  static Map<String, Object?> settingsSummary(AppSettings s) => {
    'hasApiKey': s.hasApiKey,
    'customProviders': s.customProviderIds.length,
    'themeMode': s.themeMode.name,
    'chatTextScale': s.chatTextScale,
    'autoApproveCommands': s.autoApproveCommands,
    'webPhoneLayout': s.webPhoneLayout,
    'foldCompletedTurns': s.foldCompletedTurns,
    'visualReplies': s.visualReplies,
  };

  /// The archive's files, every string redacted.
  static List<ZipEntry> entries(DiagnosticsSnapshot s) {
    const json = JsonEncoder.withIndent('  ');
    ZipEntry text(String name, String body) => ZipEntry(name, utf8.encode(body));
    ZipEntry jsonFile(String name, Object? value) => text(name, '${json.convert(redactJson(value))}\n');
    return [
      // Manual ZIP only. The shared summary also goes to the diagnostics tool.
      jsonFile('summary.json', {
        ...summary(s),
        if (s.appProcessMemory.isNotEmpty) 'appProcessMemory': s.appProcessMemory,
        'flutterWindow': ?s.flutterWindow,
      }),
      jsonFile('settings.json', settingsSummary(s.settings)),
      if (s.native.evidence.isNotEmpty) jsonFile('app-evidence.json', diagnosticEvidenceFacts(s.native.evidence)),
      if (s.appErrors.isNotEmpty) jsonFile('app-errors.json', s.appErrors.map((error) => error.toJson()).toList()),
    ];
  }

  static Uint8List build(DiagnosticsSnapshot s) => buildZip(entries(s), modified: s.at);
}

// Android display metrics alone cannot show whether the app still has the
// previous floating window's geometry. Copy values now, before export yields.
Map<String, Object>? _flutterWindow() {
  final view = WidgetsBinding.instance.platformDispatcher.implicitView;
  if (view == null) return null;
  Map<String, double> edges(ViewPadding padding) => {
    'left': padding.left,
    'top': padding.top,
    'right': padding.right,
    'bottom': padding.bottom,
  };
  return {
    'widthPx': view.physicalSize.width,
    'heightPx': view.physicalSize.height,
    'devicePixelRatio': view.devicePixelRatio,
    'viewPaddingPx': edges(view.viewPadding),
    'viewInsetsPx': edges(view.viewInsets),
  };
}

/// Reads a [DiagnosticsSnapshot] from the app's state and Android. Every
/// source is optional: a part that can't be read is left out.
Future<DiagnosticsSnapshot> collectDiagnostics(
  Ref ref,
  DateTime at, {
  bool includeAndroidDetails = false,
}) async {
  final settings = ref.read(settingsProvider);
  final channel = ref.read(diagnosticsChannelProvider);
  const wait = Duration(seconds: 5);

  Future<T> attempt<T>(Future<T> Function() read, T fallback) async {
    try {
      return await read().timeout(wait);
    } catch (_) {
      return fallback;
    }
  }

  final androidExport = includeAndroidDetails && ref.read(operatingSystemProvider) == 'android';
  final window = androidExport ? _flutterWindow() : null;
  final memory = androidExport ? await attempt(channel.appProcessMemory, const <String, int>{}) : const <String, int>{};
  final native = await attempt(channel.info, const NativeDiagnostics());
  return DiagnosticsSnapshot(
    at: at,
    settings: settings,
    native: native,
    appProcessMemory: memory,
    flutterWindow: window,
    connection: ref.read(connectionDiagnosticsProvider).snapshot,
    performance: performanceDiagnostics(ref),
    appErrors: appErrorLog.snapshot(),
  );
}
