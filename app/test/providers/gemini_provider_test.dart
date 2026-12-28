import 'dart:async';

import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/providers_state.dart';
import 'package:dsh_app/ui/chat/model_sheet.dart' show effortLabel;
import 'package:dsh_app/ui/providers/provider_form_page.dart';
import 'package:dsh_app/ui/providers/provider_model_page.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeBackend implements ProviderBackend {
  _FakeBackend({this.supportsGemini = false, this.discoverError});

  final bool supportsGemini;
  final Object? discoverError;
  final List<(String, Map<String, Object?>)> calls = [];
  final List<ProviderProfile> profiles = [];
  int revision = 1;
  final _changes = StreamController<void>.broadcast();

  @override
  bool get isLocal => false;

  @override
  String get hostLabel => 'remote-test';

  @override
  Stream<void> get changes => _changes.stream;

  ProviderSettings get _settings => ProviderSettings(
    profiles: [...profiles],
    revision: revision,
    writable: true,
    supportsGemini: supportsGemini,
  );

  @override
  Future<ProviderSettings?> read() async => _settings;

  @override
  Future<Map<String, CredentialStatus>> credentials(List<String> refs) async => const {};

  @override
  Future<Set<String>> registeredRoutes() async => {for (final p in profiles) p.route};

  @override
  Future<Map<String, String>> diagnostics() async => const {};

  @override
  Future<ProviderSettings> create(ProviderProfile profile) async {
    calls.add(('create', {'route': profile.route, 'api': profile.api, 'baseURL': profile.baseUrl}));
    profiles.add(profile);
    revision++;
    _changes.add(null);
    return _settings;
  }

  @override
  Future<ProviderSettings> update(
    String id, {
    String? displayName,
    ProviderApi? api,
    String? baseUrl,
    String? apiKeyEnv,
    List<ProviderModelSpec>? models,
    Map<String, String>? headers,
    int? expectedRevision,
  }) async {
    calls.add(('update', {'id': id, 'api': api?.wire, 'baseURL': baseUrl}));
    revision++;
    _changes.add(null);
    return _settings;
  }

  @override
  Future<ProviderSettings> remove(String id, {int? expectedRevision}) async {
    profiles.removeWhere((p) => p.route == id);
    revision++;
    _changes.add(null);
    return _settings;
  }

  @override
  Future<ProviderSettings> setModelOverride(
    String route,
    String modelId,
    ModelOverride override, {
    int? expectedRevision,
  }) async => _settings;

  @override
  Future<ProviderSettings> clearModelOverride(
    String route,
    String modelId, {
    bool last = false,
    int? expectedRevision,
  }) async => _settings;

  @override
  Future<void> storeKey(String ref, String key) async {
    calls.add(('storeKey', {'ref': ref}));
  }

  @override
  Future<void> clearKey(String ref) async {
    calls.add(('clearKey', {'ref': ref}));
  }

  @override
  Future<List<DiscoveredModel>> discover({
    String? provider,
    String? baseUrl,
    ProviderApi? api,
    String? apiKey,
    Map<String, String>? headers,
  }) async {
    calls.add(('discover', {'baseURL': baseUrl, 'api': api?.wire}));
    if (discoverError != null) throw discoverError!;
    return const [DiscoveredModel(id: 'gemini-test')];
  }
}

Widget _wrap(Widget home, {ProviderBackend? backend}) {
  final app = MaterialApp(
    theme: buildLightTheme(glassBlur: false),
    localizationsDelegates: L10n.localizationsDelegates,
    supportedLocales: AppLocale.supported,
    locale: AppLocale.zhCN,
    home: home,
  );
  if (backend == null) return app;
  return ProviderScope(
    overrides: [providerBackendProvider.overrideWithValue(backend)],
    child: app,
  );
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  setUp(() {
    AppLocale.use(AppLocale.zhCN);
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('protocolLabel and normalizeBaseUrl handle googleGenerativeAi', () {
    expect(protocolLabel(ProviderApi.googleGenerativeAi), 'Gemini API');
    expect(
      normalizeBaseUrl('https://gateway.example/v1beta/models/', ProviderApi.googleGenerativeAi),
      'https://gateway.example/v1beta',
    );
    expect(
      normalizeBaseUrl('https://gateway.example/v1beta/', ProviderApi.googleGenerativeAi),
      'https://gateway.example/v1beta',
    );
  });

  test('discover does not fall back to /v1 on bare 404 for Gemini', () async {
    final backend = _FakeBackend(
      supportsGemini: true,
      discoverError: const DshRemoteException('llm/discoverModels', 'answered 404'),
    );
    final container = ProviderContainer(
      overrides: [providerBackendProvider.overrideWithValue(backend)],
    );
    addTearDown(container.dispose);

    await expectLater(
      container.read(providerActionsProvider).discover(
        api: ProviderApi.googleGenerativeAi,
        baseUrl: 'https://gateway.example',
        apiKey: 'sk-test',
      ),
      throwsA(isA<DshRemoteException>()),
    );
    expect(backend.calls.map((c) => c.$2['baseURL']), ['https://gateway.example']);
  });

  testWidgets('ProviderFormPage hides Gemini when Host schema does not advertise it', (tester) async {
    final backend = _FakeBackend(supportsGemini: false);
    await tester.pumpWidget(_wrap(const ProviderFormPage(), backend: backend));
    await tester.pumpAndSettle();
    expect(find.text('Gemini'), findsNothing);
  });

  testWidgets('ProviderFormPage discovers and saves Gemini with native effort map', (tester) async {
    tester.view.physicalSize = const Size(420, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final backend = _FakeBackend(supportsGemini: true);
    await tester.pumpWidget(_wrap(const ProviderFormPage(), backend: backend));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gemini'));
    await tester.pumpAndSettle();
    expect(find.text('https://gateway.example/v1beta'), findsOneWidget);

    await tester.enterText(
      find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'https://gateway.example/v1beta'),
      'https://gateway.example/v1beta/',
    );
    await tester.enterText(
      find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'sk-…'),
      'sk-test',
    );
    await tester.pumpAndSettle();

    final discoverButton = find.text('获取模型');
    await tester.ensureVisible(discoverButton);
    await _settle(tester);
    await tester.tap(discoverButton);
    await _settle(tester);

    final discovery = backend.calls.singleWhere((e) => e.$1 == 'discover').$2;
    expect(discovery['api'], 'google-generative-ai');
    expect(discovery['baseURL'], 'https://gateway.example/v1beta');

    await tester.tap(find.text('添加 1 个模型'));
    await _settle(tester);

    final saveButton = find.text('保存');
    await tester.ensureVisible(saveButton);
    await _settle(tester);
    await tester.tap(saveButton);
    await _settle(tester);

    final saved = backend.profiles.single;
    expect(saved.protocol, ProviderApi.googleGenerativeAi);
    expect(saved.models.single.reasoningEfforts, {'low': 'low', 'medium': 'medium', 'high': 'high'});
  });

  testWidgets('ProviderModelPage exposes only Gemini thinking levels without off/max', (tester) async {
    final model = ProviderModelSpec.fromJson({
      'id': 'gemini-2.5-pro',
      'reasoningEfforts': {'off': null, 'minimal': 'custom', 'high': 'high', 'max': 'max'},
    })!;
    await tester.pumpWidget(_wrap(ProviderModelPage(model: model, api: ProviderApi.googleGenerativeAi)));
    await tester.pumpAndSettle();
    expect(find.text(effortLabel('minimal')), findsOneWidget);
    expect(find.text(effortLabel('xhigh')), findsOneWidget);
    expect(find.text(effortLabel('max')), findsNothing);
    expect(find.text(effortLabel('off')), findsNothing);
  });
}
