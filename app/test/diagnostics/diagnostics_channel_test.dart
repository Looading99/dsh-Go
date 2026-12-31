import 'package:dsh_app/diagnostics/diagnostics_channel.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const native = MethodChannel('dsh/diagnostics');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(native, null));

  test('app process memory keeps only non-negative integer samples', () async {
    messenger.setMockMethodCallHandler(native, (call) async {
      expect(call.method, 'appProcessMemory');
      return {
        'pssKb': 32768,
        'rssKb': 40960,
        'javaHeapKb': 2048,
        'nativeHeapKb': 1024,
        'graphicsKb': 0,
        'codeKb': 32000,
        'other': 1,
        'engineRssKb': -3,
      };
    });
    expect(await const DiagnosticsChannel(native).appProcessMemory(), {
      'pssKb': 32768,
      'rssKb': 40960,
      'javaHeapKb': 2048,
      'nativeHeapKb': 1024,
      'graphicsKb': 0,
      'codeKb': 32000,
    });
  });

  test('missing plugin and platform failures report no memory measurements', () async {
    messenger.setMockMethodCallHandler(native, (call) async => throw MissingPluginException());
    expect(await const DiagnosticsChannel(native).appProcessMemory(), isEmpty);
    messenger.setMockMethodCallHandler(native, (call) async => throw PlatformException(code: 'unavailable'));
    expect(await const DiagnosticsChannel(native).appProcessMemory(), isEmpty);
  });

  test('app storage keeps cache out of the total and drops a zero deleted estimate', () async {
    var held = 128 << 20;
    messenger.setMockMethodCallHandler(native, (call) async {
      expect(call.method, 'appStorage');
      return {'appBytes': 512 << 20, 'dataBytes': 1 << 30, 'cacheBytes': 4096, 'openDeletedBytes': held};
    });
    final storage = await const DiagnosticsChannel(native).appStorage();
    expect(storage, (appBytes: 512 << 20, dataBytes: 1 << 30, cacheBytes: 4096, openDeletedBytes: 128 << 20));
    held = 0;
    final cleared = await const DiagnosticsChannel(native).appStorage();
    expect(cleared?.openDeletedBytes, isNull);
  });

  test('app storage malformed or unavailable answers are empty', () async {
    messenger.setMockMethodCallHandler(native, (call) async => {'appBytes': 1});
    expect(await const DiagnosticsChannel(native).appStorage(), isNull);
    messenger.setMockMethodCallHandler(native, (call) async => throw PlatformException(code: 'unavailable'));
    expect(await const DiagnosticsChannel(native).appStorage(), isNull);
    messenger.setMockMethodCallHandler(native, (call) async => throw MissingPluginException());
    expect(await const DiagnosticsChannel(native).appStorage(), isNull);
  });

  test('process exits gain a reason name, main-process flag and chronological order', () {
    final facts = diagnosticEvidenceFacts({
      'processExits': [
        {'at': 20, 'reason': 4, 'status': 1, 'importance': 100, 'pssKb': 10, 'rssKb': 20, 'mainProcess': true},
        {'at': 10, 'reason': 99, 'status': 0, 'mainProcess': false},
      ],
      'availability': {'processExits': 'available'},
    });
    final exits = facts['processExits'] as List;
    expect(exits, hasLength(2));
    expect(exits.first['at'], 10);
    expect(exits.first['reason'], 99);
    expect(exits.first.containsKey('reasonName'), isFalse);
    expect(exits.first['mainProcess'], isFalse);
    expect(exits.last['reasonName'], 'CRASH');
    expect(exits.last['mainProcess'], isTrue);
  });

  test('aot offsets and column-less release frames survive evidence sanitizing', () {
    final facts = diagnosticEvidenceFacts({
      'appErrors': [
        {
          'at': 1,
          'source': 'flutter',
          'errorType': 'TypeError',
          'stack': 'aot:0x000000000006992d\npackage:dsh_app/ui/settings.dart:42\n'
              'package:flutter/widgets.dart:12:3\npackage:flutter/bad.dart:2:',
        },
      ],
    });
    expect(
      (facts['appErrors'] as List).single['stack'],
      'aot:0x000000000006992d\npackage:dsh_app/ui/settings.dart:42\npackage:flutter/widgets.dart:12:3',
    );
  });
}
