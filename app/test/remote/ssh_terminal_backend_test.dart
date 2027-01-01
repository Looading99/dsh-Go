import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dsh_app/remote/ssh/ssh_terminal_backend.dart';
import 'package:dsh_app/remote/ssh/ssh_transport.dart';
import 'package:dsh_app/state/agent_known_state.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/terminal_state.dart';
import 'package:dsh_app/ui/features/feature_catalog.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeShellChannel implements SshShellChannel {
  final stdoutController = StreamController<Uint8List>();
  final stderrController = StreamController<Uint8List>();
  final doneCompleter = Completer<void>();
  final List<String> written = [];
  final List<(int, int)> resizes = [];
  bool closed = false;
  int? _exitCode;

  @override
  Stream<Uint8List> get stdout => stdoutController.stream;
  @override
  Stream<Uint8List> get stderr => stderrController.stream;
  @override
  Future<void> get done => doneCompleter.future;
  @override
  int? get exitCode => _exitCode;
  @override
  String? get exitSignal => null;

  void emitStdout(String text) => stdoutController.add(Uint8List.fromList(utf8.encode(text)));

  void finish(int code) {
    _exitCode = code;
    if (!doneCompleter.isCompleted) doneCompleter.complete();
  }

  @override
  Future<void> write(Uint8List data) async {
    if (closed) throw const SshExecClosed();
    written.add(utf8.decode(data));
  }

  @override
  Future<void> resize(int cols, int rows) async {
    if (closed) throw const SshExecClosed();
    resizes.add((cols, rows));
  }

  @override
  Future<void> endStdin() async {}

  @override
  Future<void> close() async {
    closed = true;
    finish(0);
    await stdoutController.close();
    await stderrController.close();
  }
}

class _FakeShellTransport implements SshShellTransport {
  final List<({int cols, int rows, String? cwd, _FakeShellChannel channel})> opened = [];

  @override
  Future<SshShellChannel> openShell({
    required int cols,
    required int rows,
    String? cwd,
    Duration timeout = const Duration(seconds: 30),
  }) async {
    final channel = _FakeShellChannel();
    opened.add((cols: cols, rows: rows, cwd: cwd, channel: channel));
    return channel;
  }
}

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

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('SshTerminalBackend supports create, output, write, resize, rename, reattach replay, exit, and close', () async {
    final transport = _FakeShellTransport();
    final backend = SshTerminalBackend(() async => transport, defaultCwd: () => '/home/demo');
    addTearDown(backend.dispose);

    final info = await backend.create('tab-1', cols: 80, rows: 24, cwd: '/work/proj');
    expect(info.id, 'tab-1');
    expect(info.cwd, '/work/proj');
    expect(info.running, isTrue);
    expect(transport.opened.single.cwd, '/work/proj');

    final channel = transport.opened.single.channel;
    final att = backend.attach('tab-1', TerminalEnvironment.defaults);
    final frames = <TerminalFrame>[];
    final sub = att.frames.listen(frames.add);

    await Future<void>.delayed(Duration.zero);
    expect(frames.first, isA<TerminalSnapshot>());
    expect(att.writable, isTrue);

    channel.emitStdout('hello ');
    channel.emitStdout('world\r\n');
    await Future<void>.delayed(Duration.zero);
    expect(frames.whereType<TerminalOutput>().map((f) => f.data).join(), 'hello world\r\n');

    expect(att.write('pwd\n'), isTrue);
    expect(att.resize(120, 40), isTrue);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(channel.written, ['pwd\n']);
    expect(channel.resizes, [(120, 40)]);
    expect(frames.whereType<TerminalAck>().length, 2);

    await backend.rename('tab-1', 'Dev Shell');
    await Future<void>.delayed(Duration.zero);
    expect((await backend.list()).single.title, 'Dev Shell');

    // Detach and reattach replays buffered output.
    await sub.cancel();
    await att.close();
    final att2 = backend.attach('tab-1', TerminalEnvironment.defaults);
    final frames2 = <TerminalFrame>[];
    final exitCompleter = Completer<TerminalStatus>();
    final sub2 = att2.frames.listen((f) {
      frames2.add(f);
      if (f is TerminalStatus && !f.info.running && !exitCompleter.isCompleted) {
        exitCompleter.complete(f);
      }
    });
    await Future<void>.delayed(Duration.zero);
    final snap2 = frames2.first as TerminalSnapshot;
    expect(snap2.screen, 'hello world\r\n');
    expect(snap2.info.title, 'Dev Shell');

    // Process exit marks tab exited.
    channel.finish(42);
    final exitFrame = await exitCompleter.future;
    expect(exitFrame.info.state, TerminalProcessState.exited);
    expect(exitFrame.info.exitCode, 42);
    await sub2.cancel();
    await att2.close();

    // Closing removes tab and prevents reuse of the same id.
    await backend.close('tab-1');
    expect(await backend.list(), isEmpty);
    await expectLater(
      backend.create('tab-1', cols: 80, rows: 24),
      throwsA(isA<DshRemoteException>()),
    );
  });

  test('agents-only SSH host enables hostTerminalsProvider, terminalBackendProvider, and catalog terminal tile', () async {
    const host = HostRef.ssh('wsl-acp');
    final config = SshHostConfig(
      id: 'wsl-acp',
      name: 'WSL-ACP',
      host: '127.0.0.1',
      port: 30022,
      user: 'user',
      dshMode: SshDshMode.none,
    );
    final deadClient = DshClient(DshConnection(Uri(scheme: 'http', host: '127.0.0.1', port: 0)));
    addTearDown(deadClient.close);
    final sshBackend = SshTerminalBackend(() async => _FakeShellTransport());
    addTearDown(sshBackend.dispose);

    final conn = HostConnection(
      client: deadClient,
      isLocal: false,
      kind: HostKind.ssh,
      hostId: 'wsl-acp',
      name: 'WSL-ACP',
      hasDsh: false,
      sshTerminalBackend: sshBackend,
    );

    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(host)),
        activeConnectionProvider.overrideWithValue(AsyncData(conn)),
        hostsProvider.overrideWith(() => _FixedHostsController(HostsState(loaded: true, ssh: [config]))),
        knownAgentsProvider.overrideWith(
          () => _FixedKnownAgents(const [KnownAgent(id: 'acp:agy', label: 'Antigravity')]),
        ),
      ],
    );
    addTearDown(container.dispose);

    expect(await container.read(hostTerminalsProvider.future), isTrue);
    expect(container.read(terminalBackendProvider(hostTerminalOwner)), same(sshBackend));
    final ids = [
      for (final section in container.read(featureSectionsProvider))
        for (final item in section.items) item.id,
    ];
    expect(ids, contains('terminal'));
    expect(ids, isNot(contains('models')));
    expect(ids, isNot(contains('plugins')));
  });
}
