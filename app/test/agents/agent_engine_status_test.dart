import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_app/state/agent_known_state.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/ui/chat/agent_chat_screen.dart';
import 'package:dsh_app/ui/common/status_dot.dart';
import 'package:dsh_app/ui/remote/agent_engine_bar.dart';
import 'package:dsh_app/ui/theme/theme.dart';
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

void main() {
  const sshNoneHost = HostRef.ssh('wsl-acp');
  const sshManagedHost = HostRef.ssh('termux-dsh');

  SshHostConfig sshConfig(String id, SshDshMode mode) => SshHostConfig(
    id: id,
    name: id == 'wsl-acp' ? 'WSL-ACP' : 'Termux',
    host: '127.0.0.1',
    port: 30022,
    user: 'user',
    dshMode: mode,
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('resolveAgentEngineOptions omits native DSH when host has neither native nor fallback DSH', () {
    const remote = KnownAgent(id: 'dsh', label: 'DSH');
    const acp = KnownAgent(id: 'acp:dsh', label: 'DSH');
    const agy = KnownAgent(id: 'acp:agy', label: 'Antigravity');
    List<String?> ids(bool native, List<KnownAgent> known) =>
        resolveAgentEngineOptions(known: known, dshLabel: 'DSH', hasNativeDsh: native).map((o) => o.backendId).toList();

    expect(ids(true, [remote, acp, agy]), [null, 'acp:agy']);
    expect(ids(true, [remote, acp]), isEmpty);
    expect(ids(false, [remote, acp, agy]), ['acp:dsh', 'acp:agy']);
    expect(ids(false, [acp, remote]), ['acp:dsh']);
    expect(ids(false, [remote]), ['dsh']);
    expect(ids(false, [agy]), ['acp:agy']);
  });

  test('activeHostHasNativeDshProvider returns false for SshDshMode.none even while disconnected', () {
    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(sshNoneHost)),
        activeConnectionProvider.overrideWithValue(const AsyncData(null)),
        hostsProvider.overrideWith(
          () => _FixedHostsController(HostsState(loaded: true, ssh: [sshConfig('wsl-acp', SshDshMode.none)])),
        ),
      ],
    );
    addTearDown(container.dispose);
    expect(container.read(activeHostHasNativeDshProvider), isFalse);
  });

  test('activeHostHasNativeDshProvider keeps true while managed SSH host is disconnected', () {
    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(sshManagedHost)),
        activeConnectionProvider.overrideWithValue(const AsyncData(null)),
        hostsProvider.overrideWith(
          () => _FixedHostsController(HostsState(loaded: true, ssh: [sshConfig('termux-dsh', SshDshMode.managed)])),
        ),
      ],
    );
    addTearDown(container.dispose);
    expect(container.read(activeHostHasNativeDshProvider), isTrue);
  });

  test('AgentChatController reports disconnected when active host has no client', () {
    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(sshNoneHost)),
        activeConnectionProvider.overrideWithValue(const AsyncData(null)),
        hostsProvider.overrideWith(
          () => _FixedHostsController(HostsState(loaded: true, ssh: [sshConfig('wsl-acp', SshDshMode.none)])),
        ),
        knownAgentsProvider.overrideWith(() => _FixedKnownAgents(const [KnownAgent(id: 'acp:agy', label: 'Antigravity')])),
      ],
    );
    addTearDown(container.dispose);
    final view = container.read(agentChatProvider);
    expect(view.backendId, 'acp:agy');
    expect(view.connected, isFalse);
  });

  testWidgets('AgentEngineBar switches to acp:dsh on disconnected agents-only SSH host', (tester) async {
    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(sshNoneHost)),
        activeConnectionProvider.overrideWithValue(const AsyncData(null)),
        hostsProvider.overrideWith(
          () => _FixedHostsController(HostsState(loaded: true, ssh: [sshConfig('wsl-acp', SshDshMode.none)])),
        ),
        knownAgentsProvider.overrideWith(
          () => _FixedKnownAgents(const [
            KnownAgent(id: 'acp:agy', label: 'Antigravity'),
            KnownAgent(id: 'acp:dsh', label: 'DSH'),
          ]),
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
          home: Scaffold(body: AgentEngineBar(onLeave: () {})),
        ),
      ),
    );
    await tester.pump();

    expect(container.read(activeAgentBackendProvider), 'acp:agy');
    await tester.tap(find.text('DSH'));
    await tester.pump();

    expect(container.read(agentBackendChoiceProvider), 'acp:dsh');
    expect(container.read(activeAgentBackendProvider), 'acp:dsh');
  });

  testWidgets('AgentChatScreen header mirrors reconnecting SSH host status and falls back to known label', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(sshNoneHost)),
        activeConnectionProvider.overrideWithValue(const AsyncData(null)),
        hostLinkStatusProvider(sshNoneHost).overrideWith(
          (ref) => Stream.value(const HostLinkStatus(HostLinkPhase.reconnecting)),
        ),
        hostsProvider.overrideWith(
          () => _FixedHostsController(HostsState(loaded: true, ssh: [sshConfig('wsl-acp', SshDshMode.none)])),
        ),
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
          home: const AgentChatScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('重新连接中'), findsOneWidget);
    expect(find.text('Antigravity'), findsWidgets);
    expect(find.text('acp:agy'), findsNothing);
    final dots = tester.widgetList<StatusDot>(find.byType(StatusDot)).toList();
    expect(dots, isNotEmpty);
    expect(dots.first.tone, StatusTone.warn);
  });
}
