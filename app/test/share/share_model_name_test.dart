import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/ui/share/share_content.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

const _customModel = ModelInfo(
  provider: 'magpie',
  id: 'group/ds4.1f',
  name: 'ds4.1f · routing group',
);
const _flashModel = ModelInfo(
  provider: 'deepseek-official',
  id: 'deepseek-flash',
  name: 'DeepSeek-V4.1-Flash',
);
const _proModel = ModelInfo(
  provider: 'deepseek-official',
  id: 'deepseek-v4-pro',
  name: 'DeepSeek-V4-Pro',
);
const _customSelection = ModelSelection(provider: 'magpie', model: 'group/ds4.1f');
const _builtinSelection = ModelSelection(provider: 'deepseek-official', model: 'deepseek-flash');

ModelCatalog _catalog() => ModelCatalog(
  defaultSelection: null,
  routableProviders: const ['magpie', 'deepseek-official'],
  groups: const [
    ProviderGroup('magpie', 'Magpie', [_customModel]),
    ProviderGroup('deepseek-official', 'DeepSeek', [_flashModel, _proModel]),
  ],
  failures: const [],
);

ModelCatalog _empty() => ModelCatalog(
  defaultSelection: null,
  routableProviders: const [],
  groups: const [],
  failures: const [],
);

AssistantChatItem _reply({String id = 'a1', String? model, String? provider, int? seq = 1}) => AssistantChatItem(
  id: id,
  seq: seq,
  text: 'answer',
  reasoning: '',
  time: DateTime(2026, 12, 30, 9),
  model: model,
  provider: provider,
);

TurnTrace _trace({int startSeq = 0, int? endSeq = 5, String? provider, String? model}) => TurnTrace(
  turn: 1,
  startSeq: startSeq,
  start: DateTime(2026, 12, 30, 9),
  spans: [
    if (model != null)
      TraceSpan(
        kind: TraceKind.model,
        step: 1,
        seq: startSeq + 1,
        start: DateTime(2026, 12, 30, 9),
        end: DateTime(2026, 12, 30, 9, 0, 5),
        provider: provider,
        model: model,
      ),
  ],
  endSeq: endSeq,
  end: DateTime(2026, 12, 30, 9, 0, 5),
);

ChatState _state({List<ChatItem> items = const [], List<TurnTrace> turns = const [], ModelSelection? model}) =>
    ChatState(items: items, turns: turns, model: model, loading: false);

void main() {
  setUp(() => AppLocale.use(AppLocale.zhCN));

  group('shareContentForReply', () {
    test('custom provider reply shows the catalog display name verbatim', () {
      final state = _state(items: [_reply(model: _customModel.id, provider: 'magpie')]);
      final content = shareContentForReply(
        state,
        state.items.single as AssistantChatItem,
        catalog: _catalog(),
      );
      expect(content.model, 'ds4.1f · routing group');
    });

    test('custom provider reply outside the catalog keeps the raw id verbatim', () {
      final state = _state(items: [_reply(model: _customModel.id, provider: 'magpie')]);
      final content = shareContentForReply(
        state,
        state.items.single as AssistantChatItem,
        catalog: _empty(),
      );
      expect(content.model, 'group/ds4.1f');
      expect(content.model, isNot('Group/ds4.1f'));
    });

    test('built-in DeepSeek reply uses the catalog name, shortened', () {
      final state = _state(items: [_reply(model: 'deepseek-flash', provider: 'deepseek-official')]);
      final content = shareContentForReply(
        state,
        state.items.single as AssistantChatItem,
        catalog: _catalog(),
      );
      expect(content.model, 'V4.1 Flash');
    });

    test('reply model wins over the trace and session model', () {
      final state = _state(
        items: [_reply(model: _customModel.id, provider: 'magpie')],
        turns: [_trace(provider: 'deepseek-official', model: 'deepseek-v4-pro')],
        model: _builtinSelection,
      );
      final content = shareContentForReply(
        state,
        state.items.single as AssistantChatItem,
        catalog: _catalog(),
      );
      expect(content.model, 'ds4.1f · routing group');
    });

    test('reply without a model falls back to the trace last model', () {
      final state = _state(
        items: [_reply()],
        turns: [_trace(provider: 'magpie', model: _customModel.id)],
        model: _builtinSelection,
      );
      final content = shareContentForReply(
        state,
        state.items.single as AssistantChatItem,
        catalog: _catalog(),
      );
      expect(content.model, 'ds4.1f · routing group');
    });

    test('empty reply model falls back to the session model', () {
      final state = _state(items: [_reply(model: '', provider: 'magpie')], model: _builtinSelection);
      final content = shareContentForReply(
        state,
        state.items.single as AssistantChatItem,
        catalog: _catalog(),
      );
      expect(content.model, 'V4.1 Flash');
    });
  });

  group('shareContentForItems', () {
    test('picked replies with the same custom model show the catalog name', () {
      final state = _state(
        items: [
          _reply(id: 'a1', model: _customModel.id, provider: 'magpie', seq: 1),
          _reply(id: 'a2', model: _customModel.id, provider: 'magpie', seq: 2),
        ],
      );
      final content = shareContentForItems(state, const {'a1', 'a2'}, catalog: _catalog());
      expect(content.model, 'ds4.1f · routing group');
    });

    test('picked replies with the same built-in model show the shortened catalog name', () {
      final state = _state(
        items: [
          _reply(id: 'a1', model: 'deepseek-flash', provider: 'deepseek-official', seq: 1),
          _reply(id: 'a2', model: 'deepseek-flash', provider: 'deepseek-official', seq: 2),
        ],
      );
      final content = shareContentForItems(state, const {'a1', 'a2'}, catalog: _catalog());
      expect(content.model, 'V4.1 Flash');
    });

    test('picked replies with distinct models drop the model', () {
      final state = _state(
        items: [
          _reply(id: 'a1', model: _customModel.id, provider: 'magpie', seq: 1),
          _reply(id: 'a2', model: 'deepseek-flash', provider: 'deepseek-official', seq: 2),
        ],
      );
      final content = shareContentForItems(state, const {'a1', 'a2'}, catalog: _catalog());
      expect(content.model, isNull);
    });

    test('picked replies without a model fall back to the session model', () {
      final custom = shareContentForItems(
        _state(items: [_reply(id: 'a1')], model: _customSelection),
        const {'a1'},
        catalog: _catalog(),
      );
      expect(custom.model, 'ds4.1f · routing group');
      final builtin = shareContentForItems(
        _state(items: [_reply(id: 'a1')], model: _builtinSelection),
        const {'a1'},
        catalog: _catalog(),
      );
      expect(builtin.model, 'V4.1 Flash');
    });

    test('empty reply models count as no model', () {
      final state = _state(
        items: [_reply(id: 'a1', model: '', provider: 'magpie')],
        model: _customSelection,
      );
      final content = shareContentForItems(state, const {'a1'}, catalog: _catalog());
      expect(content.model, 'ds4.1f · routing group');
    });
  });
}
