import 'dart:io';

import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/remote/ssh/remote_shell.dart';
import 'package:dsh_app/remote/ssh/ssh_directory_browser.dart';
import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_app/state/agent_known_state.dart';
import 'package:dsh_app/state/agent_saved_folders_state.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:dsh_app/ui/workspace/workspace_switcher.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FixedActiveHost extends ActiveHostController {
  _FixedActiveHost(this._host);

  final HostRef _host;

  @override
  HostRef build() => _host;
}

class _FixedHostsController extends HostsController {
  _FixedHostsController(this._state);

  final HostsState _state;

  @override
  HostsState build() => _state;
}

class _FixedKnownAgents extends KnownAgents {
  _FixedKnownAgents(this._agents);

  final List<KnownAgent> _agents;

  @override
  List<KnownAgent> build() => _agents;
}

class _FakeDirectoryShell implements RemoteShell {
  _FakeDirectoryShell(this.home, this.dirs);

  final String home;
  final Map<String, List<String>> dirs;

  @override
  Future<RemoteExecResult> run(String script, {Duration timeout = const Duration(seconds: 30)}) async {
    final targetMatch = RegExp(r"T='([^']*)'").firstMatch(script);
    final path = targetMatch?.group(1) ?? home;
    final children = dirs[path];
    if (children == null) return const RemoteExecResult(0, 'DSHDIR ERR unreadable\n', '');
    final buf = StringBuffer()
      ..writeln('DSHDIR HOME $home')
      ..writeln('DSHDIR PATH $path');
    for (final child in children) {
      buf.writeln('DSHDIR DIR $child');
    }
    buf.writeln('DSHDIR DONE');
    return RemoteExecResult(0, buf.toString(), '');
  }
}

void main() {
  late Directory tempHome;
  late SshDirectoryBrowser browser;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    tempHome = await Directory.systemTemp.createTemp('ssh-dir-browser-');
    final realHome = await tempHome.resolveSymbolicLinks();
    await Directory('$realHome/alpha').create();
    await Directory('$realHome/Beta Project').create();
    await Directory('$realHome/.hidden-dir').create();
    await File('$realHome/readme.txt').writeAsString('not a directory');
    await Link('$realHome/link-to-alpha').create('$realHome/alpha');
    browser = SshDirectoryBrowser(() async => LocalProcessShell(environment: {'HOME': realHome}));
  });

  tearDown(() async {
    if (await tempHome.exists()) await tempHome.delete(recursive: true);
  });

  test('SshDirectoryBrowser lists home directory with folders, symlinks, hidden flags and crumbs', () async {
    final realHome = await tempHome.resolveSymbolicLinks();
    final level = await browser.list();

    expect(level.home, realHome);
    expect(level.path, realHome);
    expect(level.canCreateDirectory, isTrue);
    expect(level.crumbs.first.path, '/');
    expect(level.crumbs.last.path, realHome);

    final byName = {for (final e in level.entries) e.name: e};
    expect(byName.keys, containsAll(['.hidden-dir', 'alpha', 'Beta Project', 'link-to-alpha']));
    expect(byName.containsKey('readme.txt'), isFalse);
    expect(byName['.hidden-dir']!.hidden, isTrue);
    expect(byName['alpha']!.hidden, isFalse);
    expect(byName['Beta Project']!.path, '$realHome/Beta Project');
  });

  test('SshDirectoryBrowser rejects relative and missing paths with unreadable error', () async {
    await expectLater(
      browser.list('relative/path'),
      throwsA(isA<DshRemoteException>().having((e) => e.code, 'code', WorkspaceErrors.unreadable)),
    );
    await expectLater(
      browser.list('${tempHome.path}/does-not-exist'),
      throwsA(isA<DshRemoteException>().having((e) => e.code, 'code', WorkspaceErrors.unreadable)),
    );
  });

  test('SshDirectoryBrowser creates directories and reports exists or invalid names', () async {
    final realHome = await tempHome.resolveSymbolicLinks();
    final created = await browser.createDirectory(realHome, 'new-workspace');
    expect(created, '$realHome/new-workspace');
    expect(await Directory(created).exists(), isTrue);

    await expectLater(
      browser.createDirectory(realHome, 'new-workspace'),
      throwsA(isA<DshRemoteException>().having((e) => e.code, 'code', WorkspaceErrors.exists)),
    );
    await expectLater(
      browser.createDirectory(realHome, '../escape'),
      throwsA(isA<DshRemoteException>().having((e) => e.code, 'code', WorkspaceErrors.createFailed)),
    );
  });

  test('AgentSavedFoldersController persists deduplicated folders per host', () async {
    const host = HostRef.ssh('wsl-acp');
    final config = SshHostConfig(
      id: 'wsl-acp',
      name: 'WSL-ACP',
      host: '127.0.0.1',
      port: 30022,
      user: 'user',
      dshMode: SshDshMode.none,
    );

    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(host)),
        hostsProvider.overrideWith(() => _FixedHostsController(HostsState(loaded: true, ssh: [config]))),
      ],
    );
    addTearDown(container.dispose);

    await container.read(agentSavedFoldersProvider.notifier).add('/work/a');
    await container.read(agentSavedFoldersProvider.notifier).add('/work/b');
    await container.read(agentSavedFoldersProvider.notifier).add('/work/a');
    expect(container.read(agentSavedFoldersProvider), ['/work/a', '/work/b']);

    await container.read(agentSavedFoldersProvider.notifier).remove('/work/a');
    expect(container.read(agentSavedFoldersProvider), ['/work/b']);
  });

  testWidgets('agents-only SSH host browses home directory and saves chosen folder without DSH', (tester) async {
    const fakeHome = '/home/demo';
    final widgetBrowser = SshDirectoryBrowser(
      () async => _FakeDirectoryShell(fakeHome, {
        fakeHome: ['alpha', 'Beta Project', '.hidden-dir'],
        '$fakeHome/alpha': [],
      }),
    );
    const host = HostRef.ssh('wsl-acp');
    final config = SshHostConfig(
      id: 'wsl-acp',
      name: 'WSL-ACP',
      host: '127.0.0.1',
      port: 30022,
      user: 'user',
      dshMode: SshDshMode.none,
    );
    final deadDshClient = DshClient(DshConnection(Uri(scheme: 'http', host: '127.0.0.1', port: 0)));
    addTearDown(deadDshClient.close);
    final connection = HostConnection(
      client: deadDshClient,
      isLocal: false,
      kind: HostKind.ssh,
      hostId: 'wsl-acp',
      name: 'WSL-ACP',
      hasDsh: false,
      sshDirectoryBrowser: widgetBrowser,
    );

    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(host)),
        activeConnectionProvider.overrideWithValue(AsyncData(connection)),
        hostsProvider.overrideWith(() => _FixedHostsController(HostsState(loaded: true, ssh: [config]))),
        knownAgentsProvider.overrideWith(
          () => _FixedKnownAgents(const [KnownAgent(id: 'acp:agy', label: 'Antigravity')]),
        ),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: L10n.localizationsDelegates,
          supportedLocales: L10n.supportedLocales,
          theme: buildDarkTheme(),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showWorkspaceSheet(context, onManage: () {}),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    // Opens the folder locations sheet via SSH browser instead of calling DSH workspace/create.
    await tester.tap(find.text('添加工作区'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('主目录'));
    await tester.pumpAndSettle();

    expect(find.text('alpha'), findsOneWidget);
    expect(find.text('Beta Project'), findsOneWidget);
    expect(find.text('readme.txt'), findsNothing);

    await tester.tap(find.text('alpha'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('添加「alpha」'));
    await tester.pumpAndSettle();

    expect(container.read(agentSavedFoldersProvider), ['$fakeHome/alpha']);
    expect(container.read(agentChatCwdProvider), '$fakeHome/alpha');
  });
}
