import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/models_state.dart';
import 'package:dsh_app/state/read_list_cache.dart' show ReadListView;
import 'package:dsh_app/ui/chat/chat_list.dart' show replyStampOf;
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
const _customModel = ModelInfo(
  provider: 'magpie',
  id: 'group/ds4.1f',
  name: 'ds4.1f · routing group',
);
const _custom = ModelSelection(provider: 'magpie', model: 'group/ds4.1f');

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

ModelCatalog _withCustom() => _catalog(
  defaultSelection: _custom,
  groups: const [
    ProviderGroup('magpie', 'Magpie', [_customModel]),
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

Widget _sheetApp(ModelCatalog catalog, {ModelSelection? current}) => ProviderScope(
  overrides: [
    modelCatalogProvider.overrideWith((_) async => catalog),
    modelListViewProvider.overrideWith((_) => ReadListView<ModelCatalog>(value: catalog)),
    modelSelectionScopeProvider.overrideWithValue(Object()),
  ],
  child: MaterialApp(
    theme: buildLightTheme(glassBlur: false),
    localizationsDelegates: L10n.localizationsDelegates,
    supportedLocales: AppLocale.supported,
    locale: AppLocale.zhCN,
    home: Scaffold(
      body: Builder(
        builder: (context) => Center(
          child: TextButton(
            onPressed: () => showModelSheet(context, current: current, onSelected: (_) {}),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  ),
);

AssistantChatItem _replyItem({String? model = 'group/ds4.1f', String? provider = 'magpie'}) => AssistantChatItem(
  id: 'a1',
  text: 'answer',
  reasoning: '',
  time: DateTime(2026, 12, 30, 9),
  model: model,
  provider: provider,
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

    test('custom provider available model -> catalog display name verbatim', () {
      final choice = resolveModelChoice(_withCustom(), _custom);
      expect(choice.status, ModelChoiceStatus.available);
      expect(choice.label, 'ds4.1f · routing group');
    });

    test('explicit custom model missing from catalog -> unavailable verbatim fallback', () {
      final choice = resolveModelChoice(_empty(), _custom);
      expect(choice.status, ModelChoiceStatus.unavailable);
      expect(choice.label, 'group/ds4.1f · 不可用');
    });

    test('catalog not authoritative -> custom fallback stays verbatim without unavailable suffix', () {
      final choice = resolveModelChoice(null, _custom);
      expect(choice.status, ModelChoiceStatus.unknown);
      expect(choice.label, 'group/ds4.1f');
    });
  });

  test('displayModelName: built-in shortens, custom stays verbatim', () {
    expect(displayModelName('deepseek-flash', provider: 'deepseek-official'), 'Flash');
    expect(displayModelName(_customModel.name, provider: 'magpie'), 'ds4.1f · routing group');
    expect(displayModelName('group/ds4.1f', provider: 'magpie'), 'group/ds4.1f');
  });

  group('resolveModelDisplayName', () {
    test('returns null for missing or empty model', () {
      expect(resolveModelDisplayName(null, provider: 'magpie', catalog: _withCustom()), isNull);
      expect(resolveModelDisplayName('', provider: 'magpie', catalog: _withCustom()), isNull);
    });

    test('built-in provider hit uses the catalog name, shortened', () {
      expect(
        resolveModelDisplayName('deepseek-flash', provider: 'deepseek-official', catalog: _withFlash()),
        'V4.1 Flash',
      );
    });

    test('built-in provider miss shortens the raw fallback', () {
      expect(
        resolveModelDisplayName('deepseek-v4-pro', provider: 'deepseek-official', catalog: _empty()),
        'V4 Pro',
      );
    });

    test('custom provider hit uses the catalog name verbatim', () {
      expect(
        resolveModelDisplayName('group/ds4.1f', provider: 'magpie', catalog: _withCustom()),
        'ds4.1f · routing group',
      );
    });

    test('custom provider miss keeps the raw id verbatim', () {
      expect(
        resolveModelDisplayName('group/ds4.1f', provider: 'magpie', catalog: _empty()),
        'group/ds4.1f',
      );
    });

    test('missing provider matches the catalog by id only', () {
      expect(resolveModelDisplayName('group/ds4.1f', catalog: _withCustom()), 'ds4.1f · routing group');
      expect(
        resolveModelDisplayName('group/ds4.1f', provider: 'other', catalog: _withCustom()),
        'group/ds4.1f',
      );
    });
  });

  test('modelShortName keeps built-in shorthand and custom names verbatim', () {
    expect(modelShortName(_flash, _withFlash()), 'V4.1 Flash');
    expect(modelShortName(_flash, null), 'Flash');
    expect(modelShortName(_custom, _withCustom()), 'ds4.1f · routing group');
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

  testWidgets('ModelChip: custom provider shows the catalog name verbatim', (tester) async {
    await tester.pumpWidget(_app(_withCustom(), ModelChip(selection: _custom, onSelected: (_) {})));
    await tester.pump();
    expect(find.text('ds4.1f · routing group'), findsOneWidget);
    expect(find.textContaining('Ds4.1f'), findsNothing);
    expect(find.textContaining('Routing Group'), findsNothing);
  });

  testWidgets('ComposerModelPill: custom provider shows the catalog name verbatim', (tester) async {
    await tester.pumpWidget(_app(_withCustom(), ComposerModelPill(selection: _custom, onSelected: (_) {})));
    await tester.pump();
    expect(find.text('ds4.1f · routing group'), findsOneWidget);
    expect(find.textContaining('Ds4.1f'), findsNothing);
  });

  testWidgets('ModelChip: unavailable custom model keeps the verbatim raw id', (tester) async {
    await tester.pumpWidget(_app(_empty(), ModelChip(selection: _custom, onSelected: (_) {})));
    await tester.pump();
    expect(find.text('group/ds4.1f · 不可用'), findsOneWidget);
    expect(find.textContaining('Group/ds4.1f'), findsNothing);
  });

  testWidgets('model picker sheet: custom provider card keeps its catalog name verbatim', (tester) async {
    await tester.pumpWidget(_sheetApp(_withCustom(), current: _custom));
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('ds4.1f · routing group'), findsOneWidget);
    expect(find.textContaining('Ds4.1f'), findsNothing);
  });

  testWidgets('model picker sheet: built-in provider card keeps shortModelName', (tester) async {
    await tester.pumpWidget(_sheetApp(_withFlash(), current: _flash));
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('V4.1 Flash'), findsOneWidget);
    expect(find.text('Flash'), findsNothing);
  });

  group('replyStampOf', () {
    test('uses catalog display names for custom and built-in providers', () {
      final custom = replyStampOf(_replyItem(), catalog: _withCustom())!();
      expect(custom, contains('ds4.1f · routing group'));
      expect(custom, isNot(contains('group/ds4.1f')));
      final builtin = replyStampOf(
        _replyItem(model: 'deepseek-flash', provider: 'deepseek-official'),
        catalog: _withFlash(),
      )!();
      expect(builtin, contains('V4.1 Flash'));
    });

    test('falls back to the verbatim raw id for custom providers outside the catalog', () {
      final stamp = replyStampOf(_replyItem(), catalog: _empty())!();
      expect(stamp, contains(' · group/ds4.1f'));
      expect(stamp, isNot(contains('Group/ds4.1f')));
    });

    test('matches by id when the item has no provider', () {
      final custom = replyStampOf(_replyItem(provider: null), catalog: _withCustom())!();
      expect(custom, contains('ds4.1f · routing group'));
      final builtin = replyStampOf(
        _replyItem(model: 'deepseek-flash', provider: null),
        catalog: _withFlash(),
      )!();
      expect(builtin, contains('V4.1 Flash'));
    });

    test('does not attribute a same-id model from another provider', () {
      final stamp = replyStampOf(_replyItem(provider: 'other'), catalog: _withCustom())!();
      expect(stamp, contains(' · group/ds4.1f'));
      expect(stamp, isNot(contains('routing group')));
    });
  });
}
