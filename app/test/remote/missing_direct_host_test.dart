import 'dart:convert';

import 'package:dsh_app/remote/direct/direct_host.dart';
import 'package:dsh_app/remote/secret_store.dart';
import 'package:dsh_app/state/computers_state.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/direct_hosts_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/notify_state.dart';
import 'package:dsh_app/state/sessions_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Run the real tap handler without subscribing to platform notification events.
class _NotificationTap extends ChatAlertsController {
  @override
  ChatAlert? build() => null;
}

ProviderContainer _phone() => ProviderContainer.test(
  overrides: [
    secretStoreProvider.overrideWithValue(MemorySecretStore()),
    chatAlertsProvider.overrideWith(_NotificationTap.new),
  ],
);

void _checkStaleTap(ProviderContainer container, HostRef target) {
  expect(container.read(activeHostProvider), HostRef.local);
  expect(container.read(currentSessionProvider), isNull);
  expect(container.read(activeConnectionProvider).value, isNull);

  container.read(chatAlertsProvider.notifier).open(target, 'old-remote-chat');
  expect(container.read(activeHostProvider), target);
  expect(container.read(currentSessionProvider), 'old-remote-chat');
  final missing = container.read(activeConnectionProvider);
  expect(missing.value, isNull);
  expect(missing.error, isA<HostLinkError>().having((e) => e.kind, 'kind', HostLinkErrorKind.unavailable));
  expect(container.exists(remoteConnectionProvider(target)), isFalse);
  container.read(activeHostProvider.notifier).select(HostRef.local);
  expect(container.read(currentSessionProvider), isNull);
  expect(container.read(activeConnectionProvider).value, isNull);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a notification for a removed direct host never borrows another host connection', () async {
    final host = DirectHost.create('Lab', Uri.parse('https://example.invalid/dsh'));
    final target = HostRef.direct(host.id);
    SharedPreferences.setMockInitialValues({
      DirectHosts.prefsKey: [jsonEncode(host)],
      ActiveHostController.prefsKey: target.encode(),
    });
    final container = _phone();
    await container.read(activeHostProvider.notifier).ready;
    final saved = await container.read(directHostsProvider.future);
    expect(container.read(activeHostProvider), target);
    container.read(currentSessionProvider.notifier).select('remote-chat');
    await container.read(directHostsProvider.notifier).remove(saved.single);
    _checkStaleTap(container, target);
  });

  test('unpairing a computer clears its session and a late notification cannot open it locally', () async {
    SharedPreferences.setMockInitialValues({
      ComputersController.prefsKey: jsonEncode([
        {'name': 'Lab', 'key': base64Url.encode(List.filled(32, 42))},
      ]),
    });
    final container = _phone();
    await container.read(computersProvider.notifier).ready;
    final target = HostRef.computer(container.read(computersProvider).computers.single.id);
    container.read(activeHostProvider.notifier).select(target);
    container.read(currentSessionProvider.notifier).select('remote-chat');
    await container.read(computersProvider.notifier).remove(target.id);
    _checkStaleTap(container, target);
  });

  test('a stale SSH notification never borrows another host connection', () async {
    SharedPreferences.setMockInitialValues({});
    final container = _phone();
    await container.read(hostsProvider.notifier).ready;
    _checkStaleTap(container, const HostRef.ssh('gone'));
  });

  for (final stale in const [HostRef.direct('gone'), HostRef.computer('gone'), HostRef.ssh('gone')]) {
    test('restoring a missing ${stale.kind.name} host does not start the fallback host', () async {
      SharedPreferences.setMockInitialValues({ActiveHostController.prefsKey: stale.encode()});
      final container = ProviderContainer.test(
        overrides: [defaultHostProvider.overrideWithValue(HostRef.thisComputer)],
      );
      await container.read(activeHostProvider.notifier).ready;
      expect(container.read(activeHostProvider), stale);
      expect(container.read(activeConnectionProvider).isLoading, isTrue);
      switch (stale.kind) {
        case HostKind.direct:
          await container.read(directHostsProvider.future);
        case HostKind.computer:
          await container.read(computersProvider.notifier).ready;
        case HostKind.ssh:
          await container.read(hostsProvider.notifier).ready;
        default:
          fail('Unexpected host');
      }
      expect(container.read(activeConnectionProvider).error, isA<HostLinkError>());
      expect(container.exists(remoteConnectionProvider(HostRef.thisComputer)), isFalse);
    });
  }
}
