import 'package:dsh_app/phone/android_shell_channel.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = AndroidShellChannel();

  test('status is standalone, typed and read-only', () async {
    final native = ShellNative(
      status: {
        ...shellStatus(enabled: true, backend: 'root', ready: true, uid: 0, reasonCode: null),
        'root': {'available': true, 'connected': true, 'starting': false},
      },
    )..install();
    final status = await channel.status();
    expect(native.calls.map((call) => call.method), ['androidShellStatus']);
    expect(status.supported, isTrue);
    expect(status.enabled, isTrue);
    expect(status.backend, AndroidShellBackend.root);
    expect(status.ready, isTrue);
    expect(status.uid, 0);
    expect(status.reasonCode, isNull);
    expect(status.shizuku.installed, isTrue);
    expect(status.shizuku.running, isTrue);
    expect(status.shizuku.granted, isFalse);
    expect(status.root.available, isTrue);
    expect(status.root.connected, isTrue);
    expect(status.root.starting, isFalse);
    expect(status.limits['maxCommandBytes'], 2048);
  });

  test('root backend parses; Root is unavailable unless the native side reports it', () {
    final legacy = AndroidShellStatus.fromMap({...shellStatus(), 'backend': 'root'});
    expect(legacy.supported, isTrue);
    expect(legacy.backend, AndroidShellBackend.root);
    expect(legacy.root.available, isFalse);
    final available = AndroidShellStatus.fromMap({
      ...shellStatus(backend: 'root'),
      'root': {'available': true, 'connected': true, 'starting': false},
    });
    expect(available.root.available, isTrue);
    expect(available.root.connected, isTrue);
    expect(available.root.starting, isFalse);
  });

  test('removed ADB backend is rejected instead of falling back', () {
    final status = AndroidShellStatus.fromMap({...shellStatus(), 'backend': 'adb'});
    expect(status.supported, isFalse);
    expect(status.reasonCode, 'invalidResponse');
  });

  test('absent, malformed or unknown protocols fail closed without fallback', () {
    for (final value in <Map<Object?, Object?>>[
      {},
      {...shellStatus(), 'v': 2},
      {...shellStatus(), 'v': 1.0},
      {...shellStatus(), 'backend': 'unknown'},
      {...shellStatus(), 'enabled': 1},
      {...shellStatus(), 'ready': 'yes'},
    ]) {
      final status = AndroidShellStatus.fromMap(value);
      expect(status.supported, isFalse);
      expect(status.enabled, isFalse);
      expect(status.ready, isFalse);
      expect(status.uid, isNull);
      expect(status.reasonCode, isNotNull);
    }
  });

  test('UID and limits are reported, never inferred or coerced', () {
    for (final uid in <Object?>[null, -1, 2000.0, '2000', true]) {
      expect(AndroidShellStatus.fromMap({...shellStatus(ready: true), 'uid': uid}).uid, isNull);
    }
    expect(AndroidShellStatus.fromMap(shellStatus(uid: 0)).uid, 0);
    final status = AndroidShellStatus.fromMap({
      ...shellStatus(),
      'limits': {'maxTimeoutMs': '30000', 'maxOutputBytes': -1, 'maxCommandBytes': 2048, 'unknown': 1},
    });
    expect(status.limits, {'maxCommandBytes': 2048});
    expect(AndroidShellStatus.fromMap({...shellStatus(), 'reasonCode': 'private input 123456'}).reasonCode, isNull);
  });

  test('explicit setup methods use their own native contract', () async {
    final native = ShellNative()..install();
    expect((await channel.configure(enabled: true, backend: AndroidShellBackend.root)).ok, isTrue);
    expect(await channel.requestPermission(), isTrue);
    expect((await channel.connect()).ok, isTrue);
    expect(await channel.stop(), isTrue);
    expect(native.calls.map((call) => call.method), [
      'configureAndroidShell',
      'androidShellRequestPermission',
      'androidShellConnect',
      'androidShellStop',
    ]);
    expect(native.calls[0].arguments, {'enabled': true, 'backend': 'root'});
    expect(native.calls[1].arguments, isNull);
    expect(native.calls[2].arguments, isNull);
    expect(native.calls[3].arguments, isNull);
  });

  test('missing native support returns stable unavailability and false booleans', () async {
    final native = ShellNative()..install();
    native.onCall = (_) => throw MissingPluginException();
    expect((await channel.status()).reasonCode, 'nativeUnavailable');
    expect(
      (await channel.configure(enabled: true, backend: AndroidShellBackend.shizuku)).errorCode,
      'nativeUnavailable',
    );
    expect((await channel.connect()).errorCode, 'nativeUnavailable');
    expect(await channel.requestPermission(), isFalse);
    expect(await channel.stop(), isFalse);
  });

  test('native errors expose stable codes, not raw reason or exception messages', () async {
    final native = ShellNative()..install();
    native.replies['androidShellConnect'] = {'ok': false, 'errorCode': 'rootStartFailed', 'reason': 'secret detail'};
    expect((await channel.connect()).errorCode, 'rootStartFailed');
    native.onCall = (_) => throw PlatformException(code: 'transportLost', message: 'private code 654321');
    expect((await channel.status()).reasonCode, 'transportLost');
    expect((await channel.connect()).errorCode, 'transportLost');
    expect(await channel.stop(), isFalse);
  });

  test('empty or malformed results never become success', () async {
    final native = ShellNative()..install();
    for (final reply in <Object?>[
      null,
      true,
      {},
      {'ok': 'true'},
      {'ok': false, 'errorCode': 'unsafe text'},
    ]) {
      native.replies['androidShellConnect'] = reply;
      expect((await channel.connect()).errorCode, 'invalidResponse');
    }
    native.replies['androidShellStatus'] = null;
    expect((await channel.status()).reasonCode, 'invalidResponse');
  });
}
