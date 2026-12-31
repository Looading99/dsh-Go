import 'dart:convert';

import 'package:dsh_app/state/draft_store.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/sessions_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('only the saved host and session pair migrates its legacy draft', () async {
    const remote = HostRef.ssh('work/pc');
    final key = chatDraftKey(remote, 'same');
    SharedPreferences.setMockInitialValues({
      ActiveHostController.prefsKey: remote.encode(),
      CurrentSessionController.selectionKey: jsonEncode({'host': 'ssh:work/pc', 'sessionId': 'same'}),
      DraftStore.preferenceKey: jsonEncode({
        'same': {'t': 'before upgrade', 'at': 2},
        'other': {'t': 'unrelated', 'at': 1},
      }),
    });
    final scope = ProviderContainer();
    addTearDown(scope.dispose);
    final store = scope.read(draftStoreProvider.notifier);
    await store.flush();
    final drafts = scope.read(draftStoreProvider).drafts;
    expect(drafts[key]?.text, 'before upgrade');
    expect(drafts['other']?.text, 'unrelated');
    expect(drafts['same'], isNull);
  });

  test('a legacy draft for another saved host is not migrated', () async {
    const remote = HostRef.ssh('work/pc');
    SharedPreferences.setMockInitialValues({
      ActiveHostController.prefsKey: const HostRef.ssh('other').encode(),
      CurrentSessionController.selectionKey: jsonEncode({'host': 'ssh:other', 'sessionId': 'same'}),
      DraftStore.preferenceKey: jsonEncode({
        'same': {'t': 'belongs elsewhere', 'at': 2},
      }),
    });
    final scope = ProviderContainer();
    addTearDown(scope.dispose);
    final store = scope.read(draftStoreProvider.notifier);
    await store.flush();
    final drafts = scope.read(draftStoreProvider).drafts;
    expect(drafts[chatDraftKey(const HostRef.ssh('other'), 'same')]?.text, 'belongs elsewhere');
    expect(drafts['same'], isNull);
    expect(drafts[chatDraftKey(remote, 'same')], isNull);
  });

  test('a host-id-only SSH draft binds to the saved account target', () async {
    const host = HostRef.ssh('work');
    const config = SshHostConfig(id: 'work', name: 'One', host: 'fixture.invalid', user: 'alice');
    final oldKey = chatDraftKey(host, 'same');
    SharedPreferences.setMockInitialValues({
      HostsController.prefsKey: jsonEncode([config.toJson()]),
      DraftStore.preferenceKey: jsonEncode({
        oldKey: {'t': 'before update', 'at': 2},
      }),
    });
    final scope = ProviderContainer();
    addTearDown(scope.dispose);
    final store = scope.read(draftStoreProvider.notifier);
    await store.flush();
    final drafts = scope.read(draftStoreProvider).drafts;
    final scoped = chatDraftKey(host, 'same', sshTarget: sshDraftTarget(config));
    expect(drafts[scoped]?.text, 'before update');
    expect(drafts[oldKey], isNull);
    expect(drafts[chatDraftKey(host, 'same', sshTarget: sshDraftTarget(config.copyWith(user: 'bob')))], isNull);
  });

  test('a corrupt saved timestamp drops only that entry', () async {
    SharedPreferences.setMockInitialValues({
      DraftStore.preferenceKey: jsonEncode({
        'good': {'t': 'keep me', 'at': 2},
        'bad': {'t': 'drop me', 'at': 'not a number'},
        'shape': 'nope',
      }),
    });
    final scope = ProviderContainer();
    addTearDown(scope.dispose);
    final store = scope.read(draftStoreProvider.notifier);
    await store.flush();
    final drafts = scope.read(draftStoreProvider).drafts;
    expect(drafts['good']?.text, 'keep me');
    expect(drafts.containsKey('bad'), isFalse);
    expect(drafts.containsKey('shape'), isFalse);
  });
}
