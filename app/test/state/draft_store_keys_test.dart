import 'package:dsh_app/state/draft_store.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('draft keys isolate hosts and sessions; local keeps the bare id', () {
    expect(chatDraftKey(HostRef.local, 's1'), 's1');
    expect(chatDraftKey(HostRef.local, null), 'new');
    final relay = chatDraftKey(const HostRef.relay('r1'), 's1');
    final ssh = chatDraftKey(const HostRef.ssh('h1'), 's1');
    expect(relay, isNot('s1'));
    expect(ssh, isNot('s1'));
    expect(relay, isNot(ssh));
    expect(chatDraftKey(const HostRef.relay('r1'), 's1'), relay);
    expect(chatDraftKey(const HostRef.relay('r2'), 's1'), isNot(relay));
    const owner = (host: HostRef.relay('r1'), sshTarget: null);
    expect(owner.keyFor('s1'), relay);
    expect(owner.keyFor(null), 'new');
  });

  test('SSH draft target changes with the account, not the label', () {
    const a = SshHostConfig(id: 'pc', name: 'One', host: 'server', user: 'alice');
    final key = sshDraftTarget(a);
    expect(sshDraftTarget(a.copyWith(name: 'Renamed', compression: false)), key);
    expect(sshDraftTarget(a.copyWith(user: 'bob')), isNot(key));
    expect(sshDraftTarget(a.copyWith(port: 2222)), isNot(key));
  });

  test('matches compares the whole draft', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final store = container.read(draftStoreProvider.notifier);
    store.save('k', 'text', const []);
    expect(store.matches('k', 'text', const []), isTrue);
    expect(store.matches('k', 'other', const []), isFalse);
  });
}
