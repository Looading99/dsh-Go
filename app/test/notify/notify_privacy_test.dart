import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/notify_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _settle() async {
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  test('result mutes persist without raw identifiers and distinguish SSH targets', () async {
    SharedPreferences.setMockInitialValues({});
    const id = 'private-session-id';
    const ssh = HostRef.ssh('lab');
    final key = resultMuteKey(ssh, id, sshTarget: 'first');
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final prefs = container.read(notifyPrefsProvider.notifier);
    await prefs.setResultMuted(key, true);
    await prefs.setDone(false);
    final storage = await SharedPreferences.getInstance();
    expect(storage.getStringList('notify_muted_results_v1')!.single, isNot(contains(id)));
    final fresh = ProviderContainer();
    addTearDown(fresh.dispose);
    fresh.read(notifyPrefsProvider);
    await _settle();
    final saved = fresh.read(notifyPrefsProvider);
    expect(saved.done, isFalse);
    expect(saved.mutedResults, {key});
    expect(saved.mutedResults, isNot(contains(resultMuteKey(ssh, id, sshTarget: 'other'))));
  });

  test('result mutes are keyed by host, SSH target and session', () async {
    SharedPreferences.setMockInitialValues({
      'notify_muted_results_v1': [resultMuteKey(HostRef.local, 's1')],
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(notifyPrefsProvider);
    await _settle();
    bool muted(HostRef host, String sessionId) =>
        container.read(Provider((ref) => resultMuted(ref, host, sessionId)));
    expect(muted(HostRef.local, 's1'), isTrue);
    expect(muted(const HostRef.ssh('lab'), 's1'), isFalse);
    expect(muted(HostRef.local, 's2'), isFalse);
  });

  test('private approval opens the request but carries no action or expanded text', () {
    final post = postFor(
      const ChatAlert(
        host: HostRef.local,
        sessionId: 's9',
        kind: AlertKind.approval,
        key: 'e1',
        eventId: 'e1',
        title: 'hidden title',
        text: 'hidden preview',
        fullText: 'hidden command',
        canApprove: true,
        petToken: 42,
      ),
      reAlert: false,
      hideDetails: true,
    );
    final wire = post.toMap(ohos: true);
    expect(wire.toString(), isNot(contains('hidden')));
    expect(wire, containsPair('reAlert', false));
    expect(wire, containsPair('eventId', 'e1'));
    expect(wire, containsPair('attention', true));
    expect(wire.keys, isNot(contains('canApprove')));
    expect(wire.keys, isNot(contains('requestToken')));
  });
}
