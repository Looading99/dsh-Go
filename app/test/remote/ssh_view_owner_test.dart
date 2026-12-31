import 'dart:convert';

import 'package:dsh_app/remote/secret_store.dart';
import 'package:dsh_app/state/drawer_view_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/workspaces_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Loading extends WorkspacesController {
  @override
  WorkspacesState build() => const WorkspacesState(status: WorkspacesStatus.loading);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const first = SshHostConfig(
    id: 'pc',
    name: 'Lab',
    host: 'gateway.invalid',
    user: 'user',
    auth: SshAuthMethod.none,
    dshMode: SshDshMode.attachOnly,
    remoteHost: 'first.invalid',
  );
  const host = HostRef.ssh('pc');
  const oldWorkspace = WorkspacePrefs(
    selected: 'first-workspace',
    recent: ['/first/project'],
    pinned: ['first-workspace'],
  );
  const oldDrawer = DrawerView(
    folders: [
      DrawerFolder(id: 'f', name: 'Work', sessionIds: ['one']),
    ],
    sort: DrawerSort.created,
  );

  final choice = FutureProvider<String?>(workspaceForNewSession);

  setUp(() {
    SharedPreferences.setMockInitialValues({
      HostsController.prefsKey: jsonEncode([first.toJson()]),
      ActiveHostController.prefsKey: host.encode(),
      WorkspacePrefsController.keyFor(host): jsonEncode(oldWorkspace.toJson()),
      DrawerViewController.keyFor(host): jsonEncode(oldDrawer.toJson()),
    });
  });

  Future<ProviderContainer> open() async {
    final scope = ProviderContainer.test(
      overrides: [
        secretStoreProvider.overrideWithValue(MemorySecretStore()),
        workspacesProvider.overrideWith(_Loading.new),
      ],
    );
    await scope.read(activeHostProvider.notifier).ready;
    expect(scope.read(activeHostProvider), host);
    return scope;
  }

  Future<void> original(ProviderContainer scope) async {
    await scope.read(workspacePrefsProvider.notifier).selection();
    await scope.read(drawerViewProvider.notifier).ready();
    expect(scope.read(workspacePrefsProvider).toJson(), oldWorkspace.toJson());
    expect(scope.read(drawerViewProvider).toJson(), oldDrawer.toJson());
  }

  for (final change in {
    'DSH address': first.copyWith(remoteHost: 'second.invalid'),
    'DSH port': first.copyWith(remotePort: 4000),
    'SSH account': first.copyWith(user: 'other'),
    'SSH server': first.copyWith(host: 'another.invalid'),
  }.entries) {
    test('changing the ${change.key} isolates workspace selection, history and folders', () async {
      final scope = await open();
      await original(scope);
      final hosts = scope.read(hostsProvider.notifier);
      expect(await hosts.saveSsh(change.value), isTrue);
      expect(await scope.read(choice.future), isNull);
      expect(scope.read(workspacePrefsProvider).recent, isEmpty);
      expect(scope.read(workspacePrefsProvider).pinned, isEmpty);
      final drawer = scope.read(drawerViewProvider.notifier);
      await drawer.ready();
      expect(scope.read(drawerViewProvider).folders, isEmpty);
      await drawer.forgetMissing({'on-second'});
      await scope.read(workspacePrefsProvider.notifier).remember('/second/project');
      expect(await hosts.saveSsh(first), isTrue);
      await original(scope);
    });
  }

  test('retargeting before the first view read preserves both views through a cold restart', () async {
    final scope = await open();
    final other = first.copyWith(remoteHost: 'second.invalid');
    expect(await scope.read(hostsProvider.notifier).saveSsh(other), isTrue);
    expect(await scope.read(choice.future), isNull);
    await scope.read(workspacePrefsProvider.notifier).remember('/second');
    await scope.read(drawerViewProvider.notifier).createFolder('Second', sessionIds: ['three']);

    final restart = await open();
    expect(restart.exists(hostsProvider), isFalse);
    final pending = restart.read(workspacePrefsProvider.notifier).select('second-workspace');
    await restart.read(drawerViewProvider.notifier).ready();
    await pending;
    expect(restart.read(workspacePrefsProvider).recent, ['/second']);
    expect(restart.read(drawerViewProvider).folders.single.name, 'Second');
    final hosts = restart.read(hostsProvider.notifier);
    expect(await hosts.saveSsh(first), isTrue);
    await original(restart);
    expect(await hosts.saveSsh(other), isTrue);
    expect(await restart.read(workspacePrefsProvider.notifier).selection(), 'second-workspace');
  });

  test('renaming, compression and confirming or resetting trust keep the original view', () async {
    final scope = await open();
    await original(scope);
    final hosts = scope.read(hostsProvider.notifier);
    final edited = first.copyWith(name: 'New label', compression: false);
    expect(await hosts.saveSsh(edited), isTrue);
    await original(scope);
    expect(await hosts.pinHostKey(edited, const PresentedHostKey('ssh-ed25519', 'fixture')), isTrue);
    await original(scope);
    expect(await hosts.resetHostKey(scope.read(hostsProvider).ssh.single), isTrue);
    await original(scope);
  });
}
