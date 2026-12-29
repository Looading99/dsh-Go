import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/plugins/seams/seat_state.dart' show bridgeInventoryProvider, webBootProvider;
import 'package:dsh_app/state/account_state.dart';
import 'package:dsh_app/state/balance_state.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/ui/common/overview_card.dart';
import 'package:dsh_app/ui/settings/settings_screen.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestCarrier extends DshCarrier {
  _TestCarrier({this.version});

  final String? version;

  @override
  String get kind => 'test';

  @override
  String? get hostVersion => version;

  @override
  DshTracer? get tracer => null;

  @override
  Future<RpcResult> call(String endpoint, Map<String, Object?> args, {Duration? timeout}) =>
      throw StateError('unexpected RPC: $endpoint');

  @override
  Future<DshMuxLink> openLink(MuxOptions options) async =>
      throw const DshTransportException('no DSH traffic in this test');

  @override
  Future<void> close() async {}
}

class _FixedActiveHost extends ActiveHostController {
  _FixedActiveHost(this._host);

  final HostRef _host;

  @override
  HostRef build() => _host;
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

const _sshHost = HostRef.ssh('pc');

Future<void> _pumpOverview(
  WidgetTester tester, {
  required HostLinkStatus linkStatus,
  DshClient? client,
  WebBootGraph? boot,
  BridgeInventory? bridge,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        activeHostProvider.overrideWith(() => _FixedActiveHost(_sshHost)),
        hostNameProvider(_sshHost).overrideWithValue('PC · SSH'),
        hostLinkStatusProvider(_sshHost).overrideWith((ref) => Stream.value(linkStatus)),
        activeConnectionProvider.overrideWithValue(
          AsyncData(client == null ? null : HostConnection(client: client, label: 'PC · SSH', isLocal: false)),
        ),
        webBootProvider.overrideWith((ref) async => boot),
        bridgeInventoryProvider.overrideWith((ref) async => bridge),
        accountProvider.overrideWith(_SignedOutAccount.new),
        balanceProvider.overrideWith(_IdleBalance.new),
      ],
      child: MaterialApp(
        locale: AppLocale.zhCN,
        localizationsDelegates: L10n.localizationsDelegates,
        supportedLocales: AppLocale.supported,
        theme: buildLightTheme(),
        home: const Scaffold(body: SettingsOverview()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  testWidgets('omits footer and shows DSH version from web boot when connected', (tester) async {
    final client = DshClient.withCarrier(_TestCarrier());
    addTearDown(client.close);

    await _pumpOverview(
      tester,
      linkStatus: const HostLinkStatus(HostLinkPhase.connected),
      client: client,
      boot: const WebBootGraph(rev: 'r1', release: WebBootRelease(version: '0.4.0-rc.1')),
    );

    expect(find.byType(OverviewFooter), findsNothing);
    expect(find.text('PC · SSH'), findsOneWidget);
    expect(find.text('远程主机 · 已连接 · DSH 0.4.0-rc.1'), findsOneWidget);
  });

  testWidgets('prefers carrier hostVersion when available', (tester) async {
    final client = DshClient.withCarrier(_TestCarrier(version: '0.4.0-rc.2'));
    addTearDown(client.close);

    await _pumpOverview(
      tester,
      linkStatus: const HostLinkStatus(HostLinkPhase.connected),
      client: client,
      boot: const WebBootGraph(rev: 'r1', release: WebBootRelease(version: '0.4.0-rc.1')),
    );

    expect(find.byType(OverviewFooter), findsNothing);
    expect(find.text('远程主机 · 已连接 · DSH 0.4.0-rc.2'), findsOneWidget);
  });

  testWidgets('hides DSH version when unknown', (tester) async {
    final client = DshClient.withCarrier(_TestCarrier());
    addTearDown(client.close);

    await _pumpOverview(
      tester,
      linkStatus: const HostLinkStatus(HostLinkPhase.connected),
      client: client,
    );

    expect(find.byType(OverviewFooter), findsNothing);
    expect(find.text('远程主机 · 已连接'), findsOneWidget);
  });

  testWidgets('hides DSH version when disconnected', (tester) async {
    final client = DshClient.withCarrier(_TestCarrier());
    addTearDown(client.close);

    await _pumpOverview(
      tester,
      linkStatus: const HostLinkStatus(HostLinkPhase.idle),
      client: client,
      boot: const WebBootGraph(rev: 'r1', release: WebBootRelease(version: '0.4.0-rc.1')),
    );

    expect(find.byType(OverviewFooter), findsNothing);
    expect(find.text('远程主机 · 未连接'), findsOneWidget);
  });
}
