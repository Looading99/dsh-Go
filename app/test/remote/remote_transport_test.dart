import 'package:dsh_app/state/remote_transport.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('defaults to automatic routing with cellular Relay off', () async {
    SharedPreferences.setMockInitialValues({});
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(await c.read(remoteTransportProvider.future), automaticRemoteTransport);
  });

  test('cellular Relay and the Wi-Fi mode persist independently across containers', () async {
    SharedPreferences.setMockInitialValues({});
    final first = ProviderContainer();
    addTearDown(first.dispose);
    final settings = first.read(remoteTransportProvider.notifier);
    await first.read(remoteTransportProvider.future);
    await settings.set(cellularRelay: true);
    await settings.set(mode: RemoteTransportPreference.turnFirst);
    expect((await SharedPreferences.getInstance()).getString(RemoteTransportController.prefsKey), 'turnFirst,cellularRelay');
    final reopened = ProviderContainer();
    addTearDown(reopened.dispose);
    expect(
      await reopened.read(remoteTransportProvider.future),
      (mode: RemoteTransportPreference.turnFirst, cellularRelay: true),
    );
    await reopened.read(remoteTransportProvider.notifier).set(cellularRelay: false);
    expect(
      await reopened.read(remoteTransportProvider.future),
      (mode: RemoteTransportPreference.turnFirst, cellularRelay: false),
    );
  });

  test('a legacy cellular-only value still reads automatic and clears back to automatic', () async {
    SharedPreferences.setMockInitialValues({'remote_transport': 'cellularRelay'});
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(
      await c.read(remoteTransportProvider.future),
      (mode: RemoteTransportPreference.automatic, cellularRelay: true),
    );
    await c.read(remoteTransportProvider.notifier).set(cellularRelay: false);
    expect(await c.read(remoteTransportProvider.future), automaticRemoteTransport);
    expect((await SharedPreferences.getInstance()).getString(RemoteTransportController.prefsKey), 'automatic');
  });
}
