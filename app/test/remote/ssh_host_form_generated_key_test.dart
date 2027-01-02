import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/remote/secret_store.dart';
import 'package:dsh_app/remote/ssh/ssh_key_generation.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/ui/common/confirm_dialog.dart';
import 'package:dsh_app/ui/remote/ssh_host_form.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/test_fonts.dart';

ThemeData get _theme {
  final base = buildLightTheme();
  return withTestFonts(base.copyWith(textTheme: base.textTheme.apply(fontFamilyFallback: const [cjkFamily])));
}

Widget _app(ProviderContainer container, Widget home) => UncontrolledProviderScope(
  container: container,
  child: MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: _theme,
    locale: AppLocale.zhCN,
    supportedLocales: AppLocale.supported,
    localizationsDelegates: [L10n.delegate, ...GlobalMaterialLocalizations.delegates],
    home: home,
  ),
);

Future<void> _pumpFrames(WidgetTester tester, [int frames = 12]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

String _shownKey(WidgetTester tester) {
  final text = find.descendant(
    of: find.byKey(const ValueKey('ssh-generated-public-key')),
    matching: find.byType(SelectableText),
  );
  return tester.widget<SelectableText>(text.first).data!;
}

Future<void> _waitFor(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 100; i++) {
    if (finder.evaluate().isNotEmpty) return;
    await tester.pump(const Duration(milliseconds: 50));
  }
  fail('Timed out waiting for $finder');
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('a new host generates a key, saves it, and shows it again when edited', (tester) async {
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.padding = const FakeViewPadding(top: 48, bottom: 32);
    tester.view.viewPadding = const FakeViewPadding(top: 48, bottom: 32);
    addTearDown(tester.view.reset);

    final store = MemorySecretStore();
    final container = ProviderContainer(overrides: [secretStoreProvider.overrideWithValue(store)]);
    addTearDown(container.dispose);

    await tester.pumpWidget(
      _app(
        container,
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () =>
                    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SshHostFormPage())),
                child: const Text('open form'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open form'));
    await _pumpFrames(tester, 20);

    await tester.tap(find.text(appL10n.remoteGenerateKey).first);
    await _pumpFrames(tester, 6);
    final generate = find.byKey(const ValueKey('ssh-generate-key'));
    expect(generate, findsOneWidget);
    await tester.ensureVisible(generate);
    await tester.pump();
    await tester.tap(generate);
    await _waitFor(tester, find.byKey(const ValueKey('ssh-generated-public-key')));

    final publicKey = _shownKey(tester);
    expect(publicKey, startsWith('ssh-ed25519 '));
    expect(publicKey, contains(' dsh-go-'));
    expect(find.textContaining('SHA256:'), findsOneWidget);

    final hostField = find.byWidgetPredicate(
      (w) => w is TextField && w.decoration?.hintText == appL10n.remoteHostAddressHint,
    );
    await tester.ensureVisible(hostField);
    await tester.pump();
    await tester.enterText(hostField, 'example.test');
    final userField = find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'me');
    await tester.ensureVisible(userField);
    await tester.pump();
    await tester.enterText(userField, 'testuser');
    await tester.pump();

    await tester.tap(find.widgetWithText(FilledButton, appL10n.commonSave));
    for (var i = 0; i < 100 && container.read(hostsProvider).ssh.isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await _pumpFrames(tester, 10);
    expect(tester.takeException(), isNull);

    final hosts = container.read(hostsProvider).ssh;
    expect(hosts, hasLength(1));
    expect(hosts.single.auth, SshAuthMethod.generatedKey);
    expect(hosts.single.host, 'example.test');
    expect(hosts.single.user, 'testuser');
    expect(store.values.keys, [SshSecrets.privateKeyKey(hosts.single.id)]);
    final savedKey = SshKeyGenerator.publicKeyOf(store.values.values.single);
    expect(savedKey?.publicKey, publicKey);

    // Reopen the saved host: its public half is shown again, derived from the
    // private key in secure storage.
    await tester.pumpWidget(_app(container, SshHostFormPage(existing: hosts.single)));
    await _waitFor(tester, find.byKey(const ValueKey('ssh-generated-public-key')));
    final shownAgain = _shownKey(tester);
    expect(shownAgain, publicKey);
    expect(tester.takeException(), isNull);
  });

  testWidgets('regenerating warns first and only replaces the shown key after confirming', (tester) async {
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.padding = const FakeViewPadding(top: 48, bottom: 32);
    tester.view.viewPadding = const FakeViewPadding(top: 48, bottom: 32);
    addTearDown(tester.view.reset);

    final store = MemorySecretStore();
    final container = ProviderContainer(overrides: [secretStoreProvider.overrideWithValue(store)]);
    addTearDown(container.dispose);
    final hosts = container.read(hostsProvider.notifier);
    await hosts.ready;
    const config = SshHostConfig(
      id: 'ssh-formtest01',
      name: 'Test host',
      host: 'example.test',
      user: 'testuser',
      auth: SshAuthMethod.generatedKey,
    );
    final generated = await SshKeyGenerator.generateEd25519(comment: SshKeyGenerator.commentForHost(config.id));
    await hosts.saveSsh(config, secrets: SshSecrets(privateKey: generated.privateKey));

    await tester.pumpWidget(_app(container, SshHostFormPage(existing: config)));
    await _waitFor(tester, find.byKey(const ValueKey('ssh-generated-public-key')));
    expect(_shownKey(tester), generated.publicKey);

    final regenerate = find.byKey(const ValueKey('ssh-regenerate-key'));
    await tester.ensureVisible(regenerate);
    await tester.pump();
    await tester.tap(regenerate);
    await _pumpFrames(tester, 6);
    expect(find.byType(ConfirmDialog), findsOneWidget);
    expect(find.text(appL10n.remoteRegenerateKeyTitle), findsOneWidget);

    // Cancel leaves the key alone.
    await tester.tap(find.descendant(of: find.byType(ConfirmDialog), matching: find.text(appL10n.commonCancel)));
    await _pumpFrames(tester, 6);
    expect(_shownKey(tester), generated.publicKey);

    await tester.ensureVisible(regenerate);
    await tester.pump();
    await tester.tap(regenerate);
    await _pumpFrames(tester, 6);
    await tester.tap(find.descendant(of: find.byType(ConfirmDialog), matching: find.text(appL10n.remoteRegenerateKey)));
    await _pumpFrames(tester, 20);
    final replaced = _shownKey(tester);
    expect(replaced, isNot(generated.publicKey));
    expect(replaced, startsWith('ssh-ed25519 '));
    // Nothing is persisted until 保存.
    expect(store.values[SshSecrets.privateKeyKey(config.id)], generated.privateKey.trim());
    expect(tester.takeException(), isNull);
  });
}
