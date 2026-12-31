import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/remote/link_status.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/remote_transport.dart';
import 'package:dsh_app/ui/remote/network_details_sheet.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FixedHosts extends HostsController {
  _FixedHosts(this._state);
  final HostsState _state;

  @override
  HostsState build() => _state;
}

Widget _app({
  Key? key,
  required HostRef host,
  required HostLinkStatus status,
  required String name,
  List<SshHostConfig> sshHosts = const [],
}) => ProviderScope(
  key: key,
  overrides: [
    hostLinkStatusProvider(host).overrideWith((_) => Stream.value(status)),
    hostNameProvider(host).overrideWithValue(name),
    hostsProvider.overrideWith(() => _FixedHosts(HostsState(ssh: sshHosts, loaded: true))),
  ],
  child: MaterialApp(
    locale: const Locale('zh', 'CN'),
    supportedLocales: const [Locale('zh', 'CN'), Locale('en')],
    localizationsDelegates: const [L10n.delegate, ...GlobalMaterialLocalizations.delegates],
    theme: buildLightTheme(),
    home: Scaffold(body: RemoteNetworkDetailsSheet(host: host)),
  ),
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('SSH network details shows address, mode, and compression without unmeasured relay rows', (tester) async {
    const config = SshHostConfig(
      id: 'ssh-1',
      name: 'Termux',
      host: '127.0.0.1',
      port: 8022,
      user: 'u0_a273',
      dshMode: SshDshMode.managed,
      compression: true,
    );
    const host = HostRef.ssh('ssh-1');
    await tester.pumpWidget(_app(host: host, status: const HostLinkStatus(HostLinkPhase.connected), name: 'Termux', sshHosts: [config]));
    await tester.pumpAndSettle();

    expect(find.text('Termux'), findsOneWidget);
    expect(find.text('SSH'), findsOneWidget);
    expect(find.text('已连接'), findsOneWidget);
    expect(find.text('u0_a273@127.0.0.1:8022'), findsOneWidget);
    expect(find.text('托管 DSH'), findsOneWidget);
    expect(find.text('已开启'), findsOneWidget);
    expect(find.text('当前路径'), findsNothing);
    expect(find.text('连接耗时'), findsNothing);
    expect(find.text('往返延迟（RTT）'), findsNothing);
    expect(find.text('未测量'), findsNothing);
    expect(find.textContaining('不提供 LAN / P2P'), findsNothing);
  });

  testWidgets('SSH attach-only mode shows remote port and off compression', (tester) async {
    const config = SshHostConfig(
      id: 'ssh-2',
      name: 'Box',
      host: '10.0.0.2',
      port: 22,
      user: 'alice',
      dshMode: SshDshMode.attachOnly,
      remotePort: 3080,
      compression: false,
    );
    const host = HostRef.ssh('ssh-2');
    await tester.pumpWidget(_app(host: host, status: const HostLinkStatus(HostLinkPhase.connected), name: 'Box', sshHosts: [config]));
    await tester.pumpAndSettle();

    expect(find.text('alice@10.0.0.2'), findsOneWidget);
    expect(find.text('已有 DSH (:3080)'), findsOneWidget);
    expect(find.text('未开启'), findsOneWidget);
  });

  testWidgets('DSH Remote network details keeps path, timings, and measure button', (tester) async {
    const host = HostRef.relay('relay-1');
    await tester.pumpWidget(_app(host: host, status: const HostLinkStatus(HostLinkPhase.connected), name: 'Desktop'));
    await tester.pumpAndSettle();

    expect(find.text('DSH Remote'), findsOneWidget);
    expect(find.text('当前路径'), findsOneWidget);
    expect(find.text('连接耗时'), findsOneWidget);
    expect(find.text('往返延迟（RTT）'), findsOneWidget);
    expect(find.text('刷新网络信息 / 测量延迟'), findsOneWidget);
  });

  testWidgets('DSH Remote network details shows the selected transport and cellular Relay state', (tester) async {
    SharedPreferences.setMockInitialValues({RemoteTransportController.prefsKey: 'skipTurn,cellularRelay'});
    const host = HostRef.relay('relay-1');
    await tester.pumpWidget(_app(host: host, status: const HostLinkStatus(HostLinkPhase.connected), name: 'Desktop'));
    await tester.pumpAndSettle();

    expect(find.textContaining(appL10n.remoteTransportSkipTurnHint), findsOneWidget);
    expect(find.textContaining(appL10n.remoteCellularRelayHint), findsOneWidget);
  });

  testWidgets('Wi-Fi reconnect advice follows the selected transport', (tester) async {
    const host = HostRef.relay('relay-1');
    for (final mode in RemoteTransportPreference.values) {
      SharedPreferences.setMockInitialValues({RemoteTransportController.prefsKey: mode.name});
      await tester.pumpWidget(
        _app(
          key: ValueKey(mode),
          host: host,
          status: const HostLinkStatus(HostLinkPhase.connected, path: RelayPath.relay),
          name: 'Desktop',
        ),
      );
      await tester.pumpAndSettle();
      final direct = mode == RemoteTransportPreference.automatic || mode == RemoteTransportPreference.skipTurn;
      expect(find.textContaining(appL10n.remoteNetworkWifiRetry), direct ? findsOneWidget : findsNothing);
    }
  });

  testWidgets('value column expands into remaining space after short label on phone width', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    const config = SshHostConfig(
      id: 'ssh-3',
      name: 'Termux',
      host: '127.0.0.1',
      port: 8022,
      user: 'u0_a273',
      dshMode: SshDshMode.managed,
      compression: true,
    );
    const host = HostRef.ssh('ssh-3');
    await tester.pumpWidget(_app(host: host, status: const HostLinkStatus(HostLinkPhase.connected), name: 'Termux', sshHosts: [config]));
    await tester.pumpAndSettle();

    final addressBox = tester.getSize(find.text('u0_a273@127.0.0.1:8022'));
    final labelBox = tester.getSize(find.text('地址'));
    final singleLineBox = tester.getSize(find.text('SSH'));

    expect(addressBox.width, greaterThan(labelBox.width * 2));
    expect(addressBox.height, equals(singleLineBox.height));
  });
}
