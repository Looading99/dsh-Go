import 'dart:convert';

import 'package:dsh_app/diagnostics/app_error_log.dart';
import 'package:dsh_app/diagnostics/diagnostics_bundle.dart';
import 'package:dsh_app/diagnostics/diagnostics_channel.dart';
import 'package:dsh_app/state/settings_state.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, String> _jsonEntries(DiagnosticsSnapshot snapshot) => {
  for (final entry in DiagnosticsBundle.entries(snapshot))
    entry.name: utf8.decode(entry.bytes),
};

void main() {
  final at = DateTime(2026, 10, 24, 15, 30, 12);

  test('manual summary carries app process memory and copied window facts', () {
    final snapshot = DiagnosticsSnapshot(
      at: at,
      settings: const AppSettings(),
      native: const NativeDiagnostics(
        device: {
          'android': '16',
          'display': {'reportedHz': 120.0, 'refreshMode': 'auto', 'maxHz': 120.0},
        },
      ),
      appProcessMemory: {'pssKb': 32768, 'rssKb': 40960},
      flutterWindow: {
        'widthPx': 1080.0,
        'viewPaddingPx': {'left': 0.0, 'top': 24.0, 'right': 0.0, 'bottom': 0.0},
      },
    );
    final files = _jsonEntries(snapshot);
    expect(files.keys, ['summary.json', 'settings.json']);
    final summary = jsonDecode(files['summary.json']!) as Map<String, Object?>;
    expect(summary['appProcessMemory'], {'pssKb': 32768, 'rssKb': 40960});
    expect(summary['flutterWindow'], snapshot.flutterWindow);
    final device = summary['device']! as Map<String, Object?>;
    expect(device['android'], '16');
    expect((device['display']! as Map)['reportedHz'], 120.0);
  });

  test('empty memory and a missing window add nothing to the summary', () {
    final snapshot = DiagnosticsSnapshot(at: at, settings: const AppSettings());
    final summary = jsonDecode(_jsonEntries(snapshot)['summary.json']!) as Map<String, Object?>;
    expect(summary.containsKey('appProcessMemory'), isFalse);
    expect(summary.containsKey('flutterWindow'), isFalse);
  });

  test('app errors stay in their own file and still omit the raw message boundary', () {
    final snapshot = DiagnosticsSnapshot(
      at: at,
      settings: const AppSettings(),
      native: const NativeDiagnostics(evidence: {'availability': {'appErrors': 'available'}}),
      appErrors: [
        AppErrorRecord(
          at: at,
          source: AppErrorSource.platform,
          message: 'SYNTHETIC error token=synthetic-token-123',
          stack: 'aot:0x000000000006992d',
          errorType: 'TypeError',
        ),
      ],
    );
    final files = _jsonEntries(snapshot);
    expect(files.keys, ['summary.json', 'settings.json', 'app-evidence.json', 'app-errors.json']);
    final body = files['app-errors.json']!;
    final records = jsonDecode(body) as List;
    expect(records, hasLength(1));
    expect(body, contains('aot:0x000000000006992d'));
    expect(body, isNot(contains('synthetic-token-123')));
  });

  test('without app errors the bundle has no app-errors.json', () {
    final snapshot = DiagnosticsSnapshot(at: at, settings: const AppSettings());
    expect(_jsonEntries(snapshot).keys, isNot(contains('app-errors.json')));
  });
}
