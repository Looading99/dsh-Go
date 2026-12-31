// Context pressure's /compact fallback and the usage sheet's compact key.

import 'package:dsh_app/state/commands_state.dart';
import 'package:dsh_app/state/usage_state.dart';
import 'package:dsh_app/ui/chat/usage_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/harness.dart';

const _full = SessionUsage(
  uncachedInput: 800,
  output: 90,
  pressureTokens: 800,
  projectedTokens: 890,
  contextWindow: 1000,
);

class _Usage extends SessionUsageController {
  _Usage(super.sessionId, this.value);

  final SessionUsage value;

  @override
  SessionUsage build() => value;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('compact fallback only fills a gap at high context pressure', () {
    const plugin = SlashCommand(name: 'compact', label: 'Mine', description: '', kind: SlashCommandKind.plugin);
    expect(mergeSlashCommands([]).where((c) => c.name == 'compact'), isEmpty);
    final commands = mergeSlashCommands([], plugins: [plugin], contextNearlyFull: true);
    expect(commands.where((c) => c.name == 'compact').single, same(plugin));
    final fallback = mergeSlashCommands([], contextNearlyFull: true).where((c) => c.name == 'compact').single;
    expect(fallback.kind, SlashCommandKind.host);
  });

  test('only a host command without input is offered as the recovery command', () {
    SlashCommand host(String name, {String? hint, SlashCommandKind kind = SlashCommandKind.host}) =>
        SlashCommand(name: name, label: name, description: '', hint: hint, kind: kind);
    expect(compactCommandName([host('compact')]), 'compact');
    expect(compactCommandName([host('acompact'), host('compact')]), 'acompact');
    expect(compactCommandName([host('compact', hint: 'arguments')]), isNull);
    expect(compactCommandName([host('compact', kind: SlashCommandKind.plugin)]), isNull);
  });

  test('contextNearlyFull flips above 85% of the window', () {
    expect(_full.contextNearlyFull, isTrue);
    expect(const SessionUsage(pressureTokens: 800, contextWindow: 1000).contextNearlyFull, isFalse);
    expect(const SessionUsage(contextWindow: 1000).contextNearlyFull, isFalse);
  });

  testWidgets('the usage sheet offers /compact only while the context is nearly full', (tester) async {
    final commands = [SlashCommand(name: 'compact', label: 'Compact', description: '')];
    final usage = _Usage('s1', _full);
    String? compacted;
    await tester.pumpWidget(
      testApp(
        ProviderScope(
          overrides: [
            sessionUsageProvider('s1').overrideWith(() => usage),
            slashCommandsProvider('s1').overrideWithValue(commands),
          ],
          child: UsageSheet(sessionId: 's1', onCompact: (command) => compacted = command),
        ),
      ),
    );
    await tester.pump();
    final button = find.byKey(const ValueKey('usage-compact'));
    expect(button, findsOneWidget);
    expect(find.descendant(of: button, matching: find.textContaining('/compact')), findsOneWidget);
    await tester.tap(button);
    await tester.pump();
    expect(compacted, '/compact');
  });

  testWidgets('the usage sheet hides /compact when the context has room', (tester) async {
    final commands = [SlashCommand(name: 'compact', label: 'Compact', description: '')];
    await tester.pumpWidget(
      testApp(
        ProviderScope(
          overrides: [
            sessionUsageProvider('s1').overrideWith(() => _Usage('s1', const SessionUsage(pressureTokens: 100, contextWindow: 1000))),
            slashCommandsProvider('s1').overrideWithValue(commands),
          ],
          child: UsageSheet(sessionId: 's1', onCompact: (_) {}),
        ),
      ),
    );
    await tester.pump();
    expect(find.byKey(const ValueKey('usage-compact')), findsNothing);
  });
}
