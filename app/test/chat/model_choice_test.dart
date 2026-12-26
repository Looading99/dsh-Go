import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/models_state.dart';
import 'package:dsh_app/ui/chat/model_sheet.dart';
import 'package:dsh_app/ui/theme/app_theme.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _flash = ModelSelection(provider: 'deepseek-official', model: 'deepseek-flash');
const _flashHigh = ModelSelection(provider: 'deepseek-official', model: 'deepseek-flash', reasoningEffort: 'high');
const _flashModel = ModelInfo(
  provider: 'deepseek-official',
  id: 'deepseek-flash',
  name: 'V4.1 Flash',
  efforts: [ReasoningEffort('high', '高', null)],
  defaultEffort: 'high',
);
const _proModel = ModelInfo(provider: 'deepseek-official', id: 'deepseek-v4-pro', name: 'V4 Pro');

ModelCatalog _catalog({ModelSelection? defaultSelection, List<ProviderGroup> groups = const []}) => ModelCatalog(
  defaultSelection: defaultSelection,
  routableProviders: [for (final group in groups) group.id],
  groups: groups,
  failures: const [],
);

ModelCatalog _empty({ModelSelection? defaultSelection}) => _catalog(defaultSelection: defaultSelection);

ModelCatalog _withFlash() => _catalog(
  defaultSelection: _flash,
  groups: const [
    ProviderGroup('deepseek-official', 'DeepSeek', [_flashModel]),
  ],
);

Widget _app(ModelCatalog? catalog, Widget child) => ProviderScope(
  overrides: [currentModelCatalogProvider.overrideWithValue(catalog)],
  child: MaterialApp(
    theme: buildLightTheme(glassBlur: false),
    localizationsDelegates: L10n.localizationsDelegates,
    supportedLocales: AppLocale.supported,
    locale: AppLocale.zhCN,
    home: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  setUp(() => AppLocale.use(AppLocale.zhCN));

  group('resolveModelChoice', () {
    test('0 available models + persisted Flash default -> noModels', () {
      final choice = resolveModelChoice(_empty(defaultSelection: _flash), null);
      expect(choice.status, ModelChoiceStatus.noModels);
      expect(choice.label, '暂无可用模型');
      expect(choice.pickerSelection, isNull);
      expect(choice.effort, isNull);
    });

    test('explicit Flash no longer in the authoritative catalog -> unavailable', () {
      final choice = resolveModelChoice(_empty(), _flashHigh);
      expect(choice.status, ModelChoiceStatus.unavailable);
      expect(choice.label, 'Flash · 不可用');
      expect(choice.effort, isNull);
      expect(choice.pickerSelection, same(_flashHigh));
    });

    test('catalog not authoritative -> keep explicit name, do not claim unavailable', () {
      final choice = resolveModelChoice(null, _flashHigh);
      expect(choice.status, ModelChoiceStatus.unknown);
      expect(choice.label, 'Flash');
      expect(choice.effort, 'high');
      expect(choice.pickerSelection, same(_flashHigh));
    });

    test('available model -> catalog display name and effort', () {
      final choice = resolveModelChoice(_withFlash(), _flashHigh);
      expect(choice.status, ModelChoiceStatus.available);
      expect(choice.label, 'V4.1 Flash');
      expect(choice.effort, 'high');
      expect(choice.model, same(_flashModel));
    });

    test('invalid default with other models available -> choose', () {
      final catalog = _catalog(
        defaultSelection: _flash,
        groups: const [
          ProviderGroup('deepseek-official', 'DeepSeek', [_proModel]),
        ],
      );
      final choice = resolveModelChoice(catalog, null);
      expect(choice.status, ModelChoiceStatus.choose);
      expect(choice.label, '选择模型');
      expect(choice.pickerSelection, isNull);
    });
  });

  testWidgets('ModelChip: 0 available models does not show the host default Flash', (tester) async {
    await tester.pumpWidget(_app(_empty(defaultSelection: _flash), ModelChip(selection: null, onSelected: (_) {})));
    await tester.pump();
    expect(find.text('暂无可用模型'), findsOneWidget);
    expect(find.textContaining('Flash'), findsNothing);
  });

  testWidgets('ModelChip: explicit model missing from the catalog says unavailable, hides effort', (tester) async {
    await tester.pumpWidget(
      _app(_empty(defaultSelection: _flash), ModelChip(selection: _flashHigh, onSelected: (_) {})),
    );
    await tester.pump();
    expect(find.text('Flash · 不可用'), findsOneWidget);
    expect(find.textContaining('高'), findsNothing);
  });

  testWidgets('ModelChip: available model uses the catalog display name', (tester) async {
    await tester.pumpWidget(_app(_withFlash(), ModelChip(selection: _flash, onSelected: (_) {})));
    await tester.pump();
    expect(find.text('V4.1 Flash'), findsOneWidget);
    expect(find.text('Flash'), findsNothing);
  });

  testWidgets('ModelChip: unknown catalog keeps an explicit selection name without unavailable suffix', (tester) async {
    await tester.pumpWidget(_app(null, ModelChip(selection: _flash, onSelected: (_) {})));
    await tester.pump();
    expect(find.text('Flash'), findsOneWidget);
    expect(find.textContaining('不可用'), findsNothing);
  });

  testWidgets('ComposerModelPill: 0 available models asks for configuration instead of naming a model', (tester) async {
    await tester.pumpWidget(
      _app(_empty(defaultSelection: _flash), ComposerModelPill(selection: null, onSelected: (_) {})),
    );
    await tester.pump();
    expect(find.text('暂无可用模型'), findsOneWidget);
    expect(find.textContaining('Flash'), findsNothing);
  });

  testWidgets('ComposerModelPill: explicit missing model says unavailable and drops effort', (tester) async {
    await tester.pumpWidget(
      _app(_empty(defaultSelection: _flash), ComposerModelPill(selection: _flashHigh, onSelected: (_) {})),
    );
    await tester.pump();
    expect(find.text('Flash · 不可用'), findsOneWidget);
    expect(find.textContaining('高'), findsNothing);
  });

  testWidgets('ComposerModelPill: available model uses the catalog display name', (tester) async {
    await tester.pumpWidget(_app(_withFlash(), ComposerModelPill(selection: _flash, onSelected: (_) {})));
    await tester.pump();
    expect(find.text('V4.1 Flash'), findsOneWidget);
    expect(find.text('Flash'), findsNothing);
  });
}
