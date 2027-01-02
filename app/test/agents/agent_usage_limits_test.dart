import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_app/ui/chat/agent/agent_usage_sheet.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _harness(Widget child, {Locale locale = const Locale('zh')}) => MaterialApp(
  locale: locale,
  localizationsDelegates: L10n.localizationsDelegates,
  supportedLocales: L10n.supportedLocales,
  theme: buildLightTheme(),
  home: Scaffold(body: child),
);

void main() {
  group('effectiveAgentContextMax', () {
    test('caps acp:agy 1M window at 512K auto-compact ceiling', () {
      expect(effectiveAgentContextMax('acp:agy', 1048576), agyAutoCompactContextCeiling);
      expect(effectiveAgentContextMax('acp:agy', 1000000), agyAutoCompactContextCeiling);
      expect(effectiveAgentContextMax('acp:agy', 200000), 200000);
      expect(effectiveAgentContextMax('acp:agy', null), isNull);
    });

    test('leaves other backends untouched', () {
      expect(effectiveAgentContextMax('claude', 1000000), 1000000);
      expect(effectiveAgentContextMax('codex', 1048576), 1048576);
      expect(effectiveAgentContextMax('acp:gemini', 1048576), 1048576);
    });

    test('AgentChatView computes contextFraction against 512K for acp:agy', () {
      final transcript = AgentTranscript()
        ..apply([
          {'type': 'context.usage', 'used': 256000, 'max': 1048576},
        ]);
      final agyView = AgentChatView(backendId: 'acp:agy', transcript: transcript, revision: 1);
      expect(agyView.effectiveContextMax, 512000);
      expect(agyView.contextFraction, closeTo(0.5, 1e-6));

      final overTranscript = AgentTranscript()
        ..apply([
          {'type': 'context.usage', 'used': 520000, 'max': 1048576},
        ]);
      final overView = AgentChatView(backendId: 'acp:agy', transcript: overTranscript, revision: 2);
      expect(overView.contextFraction, 1.0);
    });
  });

  group('AgentRateLimitsGroup', () {
    testWidgets('groups Antigravity buckets by model family and shows remaining %', (tester) async {
      final windows = [
        AgentRateWindow(name: 'Gemini Models · weekly', utilization: 0.09, resetsAt: DateTime(2027, 1, 3, 23, 40)),
        AgentRateWindow(name: 'Gemini Models · 5h', utilization: 0.32, resetsAt: DateTime(2027, 1, 2, 16, 48)),
        const AgentRateWindow(name: 'Claude and GPT models · weekly', utilization: 0.0),
        const AgentRateWindow(name: 'Claude and GPT models · 5h', utilization: 0.0),
      ];
      await tester.pumpWidget(
        _harness(AgentRateLimitsGroup(windows: windows, margin: const EdgeInsets.all(16), compact: true)),
      );
      await tester.pump();

      expect(find.text('Gemini Models'), findsOneWidget);
      expect(find.text('Claude and GPT models'), findsOneWidget);
      expect(find.text('剩余 91%'), findsOneWidget);
      expect(find.text('剩余 68%'), findsOneWidget);
      expect(find.text('剩余 100%'), findsNWidgets(2));
    });

    testWidgets('shows loading row while waiting for initial limits', (tester) async {
      await tester.pumpWidget(
        _harness(const AgentRateLimitsGroup(windows: [], margin: EdgeInsets.all(16), loading: true)),
      );
      await tester.pump();

      expect(find.text('正在获取用量限制…'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('renders ungrouped Claude/Codex windows cleanly in English', (tester) async {
      const windows = [
        AgentRateWindow(name: 'five_hour', utilization: 0.14),
        AgentRateWindow(name: 'seven_day', utilization: 0.85),
      ];
      await tester.pumpWidget(
        _harness(
          const AgentRateLimitsGroup(windows: windows, margin: EdgeInsets.all(16)),
          locale: const Locale('en'),
        ),
      );
      await tester.pump();

      expect(find.text('86% left'), findsOneWidget);
      expect(find.text('15% left'), findsOneWidget);
      expect(find.textContaining('5-hour'), findsOneWidget);
      expect(find.textContaining('Weekly'), findsOneWidget);
    });
  });
}
