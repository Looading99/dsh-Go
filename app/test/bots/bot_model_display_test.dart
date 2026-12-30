import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/bots_state.dart';
import 'package:dsh_app/ui/bots/bot_details_page.dart';
import 'package:dsh_app/ui/bots/new_bot_page.dart';
import 'package:dsh_app/ui/theme/app_theme.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FixedBots extends DsBotController {
  _FixedBots(this.initial);

  final DsBotStatus initial;

  @override
  DsBotStatus build() => initial;
}

DsBotStatus _status(DsBotTeam team) => DsBotStatus(availability: DsBotAvailability.ready, team: team);

Widget _app(
  DsBotStatus status,
  Widget home, {
  DsBotUsageSummary? usage,
  DsBotMemoryView memory = const DsBotMemoryView(entries: []),
}) => ProviderScope(
  overrides: [
    dsBotProvider.overrideWith(() => _FixedBots(status)),
    dsBotUsageProvider.overrideWith((ref, botId) async => usage),
    dsBotMemoryProvider.overrideWith((ref, key) async => memory),
  ],
  child: MaterialApp(
    theme: buildLightTheme(glassBlur: false),
    localizationsDelegates: L10n.localizationsDelegates,
    supportedLocales: AppLocale.supported,
    locale: AppLocale.zhCN,
    home: home,
  ),
);

const _customModel = DsBotModel(ref: 'magpie/group/ds4.1f', name: 'ds4.1f · routing group');
const _builtinModel = DsBotModel(ref: 'deepseek-official/deepseek-v4-pro', name: 'DeepSeek-V4-Pro');

void main() {
  setUp(() => AppLocale.use(AppLocale.zhCN));

  Future<void> pumpPage(WidgetTester tester, Widget app) async {
    await tester.binding.setSurfaceSize(const Size(800, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(app);
    await tester.pump();
    await tester.pump();
  }

  group('NewBotPage model row', () {
    testWidgets('shows a custom provider model name verbatim', (tester) async {
      final team = const DsBotTeam(
        revision: 1,
        defaultModel: 'magpie/group/ds4.1f',
        models: [_customModel],
      );
      await pumpPage(tester, _app(_status(team), const NewBotPage()));
      expect(find.text('ds4.1f · routing group'), findsOneWidget);
      expect(find.text('Ds4.1f · routing group'), findsNothing);
    });

    testWidgets('shortens a built-in DeepSeek model name', (tester) async {
      final team = const DsBotTeam(
        revision: 1,
        defaultModel: 'deepseek-official/deepseek-v4-pro',
        models: [_builtinModel],
      );
      await pumpPage(tester, _app(_status(team), const NewBotPage()));
      expect(find.text('V4 Pro'), findsOneWidget);
      expect(find.text('DeepSeek-V4-Pro'), findsNothing);
    });
  });

  group('BotDetailsPage usage models', () {
    testWidgets('displays custom provider names verbatim and built-in names shortened', (tester) async {
      const team = DsBotTeam(
        revision: 1,
        bots: [DsBot(id: 'b1', name: 'Writer')],
        models: [_customModel, _builtinModel],
      );
      final usage = DsBotUsageSummary(
        models: [
          (
            key: 'magpie/group/ds4.1f',
            name: 'ds4.1f · routing group',
            totals: const DsBotUsageTotals(calls: 2, output: 100),
          ),
          (
            key: 'deepseek-official/deepseek-v4-pro',
            name: 'DeepSeek-V4-Pro',
            totals: const DsBotUsageTotals(calls: 3, output: 200),
          ),
        ],
      );
      await pumpPage(tester, _app(_status(team), const BotDetailsPage(botId: 'b1'), usage: usage));
      expect(find.text('ds4.1f · routing group'), findsOneWidget);
      expect(find.text('V4 Pro'), findsOneWidget);
      expect(find.text('DeepSeek-V4-Pro'), findsNothing);
    });
  });
}
