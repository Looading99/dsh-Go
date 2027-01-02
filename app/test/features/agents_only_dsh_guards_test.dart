// Agents-only SSH hosts (SshDshMode.none) have no DSH engine behind the
// placeholder client: DSH-only providers stay idle, feature pages explain the
// host instead of claiming the engine is unreachable, and the settings hub
// drops pure DSH entries.

import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/remote/ssh/ssh_link.dart';
import 'package:dsh_app/state/account_state.dart';
import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_app/state/agent_known_state.dart';
import 'package:dsh_app/state/agent_workspace.dart';
import 'package:dsh_app/state/artifact_files.dart';
import 'package:dsh_app/state/ask_ai.dart';
import 'package:dsh_app/state/balance_state.dart';
import 'package:dsh_app/state/bots_state.dart';
import 'package:dsh_app/state/compose_inbox.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/engine_settings_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/quick_panel_state.dart';
import 'package:dsh_app/state/settings_state.dart';
import 'package:dsh_app/state/workspace_state.dart';
import 'package:dsh_app/ui/common/ask_ai.dart';
import 'package:dsh_app/ui/features/feature_widgets.dart';
import 'package:dsh_app/ui/plugins/installed_tab.dart';
import 'package:dsh_app/ui/settings/settings_screen.dart';
import 'package:dsh_app/ui/shell/drawer/drawer_destination.dart';
import 'package:dsh_app/ui/shell/quick_panel.dart';
import 'package:dsh_app/ui/web/dsh_web_launcher.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../chat/support/harness.dart' show TestSettings, testApp;

const _sshHost = HostRef.ssh('pc');
const _sshConfig = SshHostConfig(
  id: 'pc',
  name: 'PC',
  host: '192.0.2.10',
  user: 'me',
  dshMode: SshDshMode.none,
);

class _CountingCarrier extends DshCarrier {
  int calls = 0;

  @override
  String get kind => 'test';

  @override
  String? get hostVersion => null;

  @override
  DshTracer? get tracer => null;

  @override
  Future<RpcResult> call(String endpoint, Map<String, Object?> args, {Duration? timeout}) {
    calls++;
    throw StateError('unexpected RPC: $endpoint');
  }

  @override
  Future<DshMuxLink> openLink(MuxOptions options) async {
    calls++;
    throw const DshTransportException('no DSH traffic in this test');
  }

  @override
  Future<void> close() async {}
}

DshClient _client(_CountingCarrier carrier) {
  final client = DshClient.withCarrier(carrier);
  addTearDown(client.close);
  return client;
}

HostConnection _connection(DshClient client) => HostConnection(
  client: client,
  name: 'PC',
  isLocal: false,
  kind: HostKind.ssh,
  hostId: _sshHost.id,
  hasDsh: false,
);

class _FixedActiveHost extends ActiveHostController {
  _FixedActiveHost(this.host);

  final HostRef host;

  @override
  HostRef build() => host;
}

class _FixedHosts extends HostsController {
  _FixedHosts(this.hosts);

  final HostsState hosts;

  @override
  HostsState build() => hosts;
}

class _FixedKnownAgents extends KnownAgents {
  _FixedKnownAgents(this.agents);

  final List<KnownAgent> agents;

  @override
  List<KnownAgent> build() => agents;
}

class _SignedOutAccount extends AccountController {
  @override
  AccountState build() => const AccountState(phase: AccountPhase.signedOut);
}

class _IdleBalance extends BalanceController {
  @override
  BalanceState build() => const BalanceState();

  @override
  Future<void> refresh({bool force = false}) async {}
}

List<Override> _settingsOverrides(DshClient client) => [
  activeHostProvider.overrideWith(() => _FixedActiveHost(_sshHost)),
  hostsProvider.overrideWith(() => _FixedHosts(const HostsState(loaded: true, ssh: [_sshConfig]))),
  hostNameProvider(_sshHost).overrideWithValue('PC'),
  hostLinkStatusProvider(_sshHost).overrideWith(
    (ref) => Stream.value(const HostLinkStatus(HostLinkPhase.idle)),
  ),
  activeConnectionProvider.overrideWithValue(AsyncData(_connection(client))),
  settingsProvider.overrideWith(() => TestSettings(const AppSettings(loaded: true))),
  accountProvider.overrideWith(_SignedOutAccount.new),
  balanceProvider.overrideWith(_IdleBalance.new),
  activeAgentBackendProvider.overrideWithValue('acp:agy'),
  agentBackendsProvider.overrideWith((ref) async => null),
  knownAgentsProvider.overrideWith(
    () => _FixedKnownAgents(const [KnownAgent(id: 'acp:agy', label: 'Antigravity')]),
  ),
];

Future<void> _pumpSettings(WidgetTester tester, DshClient client) async {
  // Tall viewport: every settings section is laid out, so hidden rows are really absent.
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(800, 5000);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(testApp(const SettingsScreen(), overrides: _settingsOverrides(client)));
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('engineSettingsProvider stays null without DSH', () async {
    final carrier = _CountingCarrier();
    final container = ProviderContainer(
      overrides: [activeConnectionProvider.overrideWithValue(AsyncData(_connection(_client(carrier))))],
    );
    addTearDown(container.dispose);

    expect(await container.read(engineSettingsProvider.future), isNull);
    expect(carrier.calls, 0);
  });

  test('pluginInventoryProvider stays null without DSH', () async {
    final carrier = _CountingCarrier();
    final container = ProviderContainer(
      overrides: [activeConnectionProvider.overrideWithValue(AsyncData(_connection(_client(carrier))))],
    );
    addTearDown(container.dispose);
    final sub = container.listen(pluginInventoryProvider, (_, _) {});
    addTearDown(sub.close);

    expect(await container.read(pluginInventoryProvider.future), isNull);
    expect(carrier.calls, 0);
  });

  test('dsBotProvider stays offline without DSH', () {
    final carrier = _CountingCarrier();
    final client = _client(carrier);
    var factories = 0;
    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(_sshHost)),
        activeConnectionProvider.overrideWithValue(AsyncData(_connection(client))),
        dsBotApiFactoryProvider.overrideWithValue((_) {
          factories++;
          return null;
        }),
      ],
    );
    addTearDown(container.dispose);
    final sub = container.listen(dsBotProvider, (_, _) {});
    addTearDown(sub.close);

    final status = container.read(dsBotProvider);
    expect(status.availability, DsBotAvailability.offline);
    expect(status.host, _sshHost);
    expect(factories, 0);
    expect(carrier.calls, 0);
  });

  test('dshWebAccessProvider says the agents-only SSH host has no DSH web', () {
    final link = SshHostLink(
      config: _sshConfig,
      loadSecrets: () async => const SshSecrets(password: 'pw'),
    );
    addTearDown(link.close);
    final container = ProviderContainer(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(_sshHost)),
        hostNameProvider(_sshHost).overrideWithValue('PC'),
        hostLinkStatusProvider(_sshHost).overrideWith(
          (ref) => Stream.value(const HostLinkStatus(HostLinkPhase.idle)),
        ),
        hostLinkProvider(_sshHost).overrideWithValue(link),
      ],
    );
    addTearDown(container.dispose);

    final access = container.read(dshWebAccessProvider);
    expect(access, isA<NoDshWeb>());
    expect((access as NoDshWeb).reason, appL10n.remoteWebHostNotReady);
  });

  testWidgets('FeatureOffline names the missing DSH engine on an agents-only host', (tester) async {
    final carrier = _CountingCarrier();
    final client = _client(carrier);
    await tester.pumpWidget(
      testApp(
        const Scaffold(body: FeatureOffline()),
        overrides: [
          activeHostProvider.overrideWith(() => _FixedActiveHost(_sshHost)),
          hostNameProvider(_sshHost).overrideWithValue('PC'),
          activeConnectionProvider.overrideWithValue(AsyncData(_connection(client))),
        ],
      ),
    );
    await tester.pump();

    expect(find.text(appL10n.remoteAgentsOnlyConnected), findsOneWidget);
    expect(find.text(appL10n.commonEngineUnreachable), findsNothing);
    expect(carrier.calls, 0);
  });

  testWidgets('SettingsScreen hides DSH-only entries and falls back to known agent labels', (tester) async {
    SharedPreferences.setMockInitialValues(const {'drawer_features_button': false});
    final carrier = _CountingCarrier();
    final client = _client(carrier);
    await _pumpSettings(tester, client);

    expect(find.text(appL10n.hubSettingsProviders), findsNothing);
    expect(find.text(appL10n.featuresPermissions), findsNothing);
    expect(find.text(appL10n.hubPersonalization), findsNothing);
    expect(find.text(appL10n.engineSearchTitle), findsNothing);
    expect(find.text(appL10n.hubPlugins), findsNothing);
    expect(find.text(appL10n.engineSettingsTitle), findsNothing);

    expect(find.text(appL10n.hubGroupAi), findsOneWidget);
    expect(find.text(appL10n.agentsTitle), findsOneWidget);
    expect(find.text('Antigravity'), findsOneWidget);
    expect(find.text('acp:agy'), findsNothing);
    expect(find.byKey(const ValueKey('settings-all-features')), findsOneWidget);
    expect(find.text(appL10n.hubGroupCapabilities), findsOneWidget);
    expect(find.text(appL10n.hubSettingsAppearance), findsOneWidget);
    expect(find.text(appL10n.hubGroupGeneral), findsOneWidget);
    expect(find.text(appL10n.hubGroupHosts), findsOneWidget);
    expect(find.text(appL10n.hubGroupHelp), findsOneWidget);
    expect(carrier.calls, 0);
  });

  testWidgets('SettingsScreen omits the capabilities group when nothing remains', (tester) async {
    final carrier = _CountingCarrier();
    final client = _client(carrier);
    await _pumpSettings(tester, client);

    expect(find.text(appL10n.hubGroupCapabilities), findsNothing);
    expect(find.text(appL10n.hubSettingsProviders), findsNothing);
    expect(find.text(appL10n.agentsTitle), findsOneWidget);
    expect(carrier.calls, 0);
  });

  test('workspaceSourceProvider and artifactFilesFor route agent-workspace ids without touching DSH client', () {
    final dshCarrier = _CountingCarrier();
    final dshClient = _client(dshCarrier);
    final agentCarrier = _CountingCarrier();
    final agentClient = _client(agentCarrier);
    const workspaceId = 'agent-workspace:demo';
    final agentConn = HostConnection(
      client: agentClient,
      isLocal: false,
      hasDsh: false,
      kind: HostKind.ssh,
      hostId: _sshHost.id,
    );

    final container = ProviderContainer(
      overrides: [
        activeConnectionProvider.overrideWithValue(AsyncData(_connection(dshClient))),
        agentWorkspaceProvider(workspaceId).overrideWithValue(
          (id: workspaceId, backend: 'acp:agy', root: '/work/proj', connection: agentConn),
        ),
      ],
    );
    addTearDown(container.dispose);

    // Non-agent workspace ids stay null when host has no DSH.
    expect(container.read(workspaceSourceProvider('dsh-session-1')), isNull);
    // Agent workspace ids resolve to the agent-workspace client and root.
    expect(container.read(workspaceSourceProvider(workspaceId)), isNotNull);
    expect(container.read(workspaceRootProvider(workspaceId)), '/work/proj');
    expect(container.read(artifactFilesFor(workspaceId)).connection?.client, same(agentClient));
    expect(dshCarrier.calls, 0);
  });

  test('visibleQuickPanelItems hides DSH-only destinations when host has no DSH', () {
    const all = [
      DrawerDestination.plugins,
      DrawerDestination.web,
      DrawerDestination.settings,
      DrawerDestination.remote,
    ];
    expect(visibleQuickPanelItems(all, hasDsh: false), [DrawerDestination.settings, DrawerDestination.remote]);
    expect(visibleQuickPanelItems(all, hasDsh: true), all);
  });

  testWidgets('QuickPanel hides Plugins and InstalledPluginsSliver shows FeatureOffline without DSH', (tester) async {
    final carrier = _CountingCarrier();
    final client = _client(carrier);
    final overrides = _settingsOverrides(client);

    await tester.pumpWidget(
      testApp(
        Scaffold(
          body: QuickPanel(motion: const AlwaysStoppedAnimation(1), onOpen: (_) {}),
        ),
        overrides: overrides,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(appL10n.hubPlugins), findsNothing);
    expect(find.text(appL10n.commonSettings), findsOneWidget);

    await tester.pumpWidget(
      testApp(
        Scaffold(
          body: CustomScrollView(slivers: [InstalledPluginsSliver(onBrowse: () {})]),
        ),
        overrides: overrides,
      ),
    );
    await tester.pump();
    expect(find.text(appL10n.remoteAgentsOnlyConnected), findsOneWidget);
    expect(find.text(appL10n.commonEngineUnreachable), findsNothing);
    expect(carrier.calls, 0);
  });

  testWidgets('askAi routes to agentShareInboxProvider with guide attachment on an agents-only SSH host', (
    tester,
  ) async {
    final carrier = _CountingCarrier();
    final client = _client(carrier);
    late ProviderContainer container;

    await tester.pumpWidget(
      testApp(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () {
                  container = ProviderScope.containerOf(context, listen: false);
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (pageContext) => Scaffold(
                        body: TextButton(
                          onPressed: () => askAi(pageContext, AskAiTopic.overview),
                          child: const Text('ask'),
                        ),
                      ),
                    ),
                  );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
        overrides: [
          ..._settingsOverrides(client),
          guidePageReaderProvider.overrideWithValue((_) async => '# DSH Go Guide\nHello'),
        ],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();

    // Popped back to root route.
    expect(find.text('open'), findsOneWidget);
    // Routed to external agent inbox (not DSH composeInbox) with the guide attached.
    expect(container.read(composeInboxProvider), isEmpty);
    final target = container.read(agentShareTargetProvider);
    expect(target, isNotNull);
    final queued = container.read(agentShareInboxProvider(target!));
    expect(queued, hasLength(1));
    expect(queued.single.attachments, hasLength(1));
    expect(queued.single.attachments.single.name, startsWith('dsh-go-guide-'));
    expect(queued.single.note, isNull);
    expect(carrier.calls, 0);
  });
}
