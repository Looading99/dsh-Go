import 'dart:async';

import 'package:dsh_app/remote/link_status.dart';
import 'package:dsh_app/state/notify_state.dart' show appForegroundProvider;
import 'package:dsh_app/state/ssh_retention.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _InspectableLink implements HostLink {
  _InspectableLink(this._status);

  HostLinkStatus _status;
  final changes = StreamController<HostLinkStatus>.broadcast(sync: true);

  void emit(HostLinkStatus next) {
    _status = next;
    changes.add(next);
  }

  @override
  HostLinkStatus get status => _status;
  @override
  Stream<HostLinkStatus> get statuses => changes.stream;
  @override
  DshClient? currentClient;
  @override
  Stream<DshClient> get clients => const Stream.empty();
  @override
  Future<DshClient> open() => throw UnimplementedError();
  @override
  void kick() {}
  @override
  void retry() {}
  @override
  Future<void> close() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('retainSshProvider defaults to off and persists a toggle', () async {
    SharedPreferences.setMockInitialValues({});
    final c = ProviderContainer.test();
    expect(await c.read(retainSshProvider.future), isFalse);
    await c.read(retainSshProvider.notifier).set(true);
    expect(c.read(retainSshProvider).value, isTrue);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(RetainSshPreference.prefsKey), isTrue);
  });

  testWidgets('foreground reuse expires in the background without closing an active consumer', (tester) async {
    SharedPreferences.setMockInitialValues({RetainSshPreference.prefsKey: true});
    final c = ProviderContainer.test();
    await c.read(retainSshProvider.future);
    final link = _InspectableLink(HostLinkStatus.idle);
    addTearDown(link.changes.close);
    final foreground = c.read(appForegroundProvider.notifier);
    final owner = Provider.autoDispose<void>((ref) => observeSshSession(ref, 'lab', link));
    final active = c.listen(owner, (_, _) {});
    link.emit(const HostLinkStatus(HostLinkPhase.connected));
    foreground.set(false);
    await tester.pump(const Duration(minutes: 6));
    expect(c.exists(owner), isTrue);
    foreground.set(true);
    active.close();
    await tester.pump();
    expect(c.exists(owner), isTrue);
    foreground.set(false);
    await tester.pump(const Duration(minutes: 4));
    foreground.set(true);
    await tester.pump(const Duration(minutes: 2));
    expect(c.exists(owner), isTrue);
    foreground.set(false);
    await tester.pump(const Duration(minutes: 5));
    await tester.pump();
    expect(c.exists(owner), isFalse);
    expect(c.read(sshPresenceProvider('lab')), HostLinkPhase.idle);
    await tester.pump(Duration.zero);
  });

  testWidgets('background expiry waits for all transfers including an unsuccessful upload', (tester) async {
    SharedPreferences.setMockInitialValues({RetainSshPreference.prefsKey: true});
    final c = ProviderContainer.test();
    await c.read(retainSshProvider.future);
    final client = DshClient(DshConnection(Uri.parse('http://127.0.0.1:0')));
    addTearDown(client.close);
    final link = _InspectableLink(const HostLinkStatus(HostLinkPhase.connected))..currentClient = client;
    addTearDown(link.changes.close);
    final owner = Provider.autoDispose<void>((ref) => observeSshSession(ref, 'lab', link));
    final active = c.listen(owner, (_, _) {});
    final first = Completer<void>();
    final second = Completer<int>();
    final failure = expectLater(client.trackFileTransfer(first.future), throwsStateError);
    final success = client.trackFileTransfer(second.future);
    c.read(appForegroundProvider.notifier).set(false);
    active.close();
    await tester.pump(const Duration(minutes: 5));
    final heldAtExpiry = c.exists(owner);
    first.completeError(StateError('transfer cancelled'));
    await failure;
    await tester.pump(Duration.zero);
    final heldAfterFailure = c.exists(owner);
    second.complete(42);
    expect(await success, 42);
    await tester.pump(Duration.zero);
    expect(heldAtExpiry, isTrue);
    expect(heldAfterFailure, isTrue);
    expect(c.exists(owner), isFalse);
    expect(client.pendingFileTransfers, isNull);
  });

  testWidgets('a transfer started after background expiry survives the last consumer leaving', (tester) async {
    SharedPreferences.setMockInitialValues({RetainSshPreference.prefsKey: true});
    final c = ProviderContainer.test();
    await c.read(retainSshProvider.future);
    final client = DshClient(DshConnection(Uri.parse('http://127.0.0.1:0')));
    addTearDown(client.close);
    final link = _InspectableLink(const HostLinkStatus(HostLinkPhase.connected))..currentClient = client;
    addTearDown(link.changes.close);
    final owner = Provider.autoDispose<void>((ref) => observeSshSession(ref, 'lab', link));
    final active = c.listen(owner, (_, _) {});
    final foreground = c.read(appForegroundProvider.notifier);
    foreground.set(false);
    await tester.pump(const Duration(minutes: 6));
    final pending = Completer<void>();
    final transfer = client.trackFileTransfer(pending.future);
    active.close();
    await tester.pump(Duration.zero);
    expect(c.exists(owner), isTrue);
    foreground.set(true);
    pending.complete();
    await transfer;
    await tester.pump(Duration.zero);
    expect(c.exists(owner), isTrue);
    await c.read(retainSshProvider.notifier).set(false);
    await tester.pump(Duration.zero);
    expect(c.exists(owner), isFalse);
  });
}
