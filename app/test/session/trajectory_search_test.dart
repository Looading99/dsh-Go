import 'package:dsh_app/state/chat_reveal.dart';
import 'package:dsh_app/state/chat_state.dart' show ChatState;
import 'package:dsh_app/state/hosts_state.dart' show HostRef, activeHostProvider;
import 'package:dsh_app/ui/session/session_detail_page.dart';
import 'package:dsh_app/ui/session/trajectory_search.dart';
import 'package:dsh_client/dsh_client.dart' show AssistantChatItem, FileAttachment, TurnTrace, UserChatItem;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show ProviderScope;
import 'package:flutter_test/flutter_test.dart';

import '../chat/support/harness.dart';

void main() {
  setUpAll(loadTestFonts);

  testWidgets('trajectory accepts a turn number and rejects a missing turn', (tester) async {
    usePhoneView(tester);
    final t = DateTime(2026, 4, 2);
    final state = ChatState(
      loading: false,
      items: [
        for (final i in [96, 150])
          UserChatItem(seq: i * 3 + 2, time: t, text: 'test $i', images: const [], files: const []),
      ],
      turns: [
        for (final i in [96, 150])
          TurnTrace(turn: i, startSeq: i * 3 + 1, endSeq: i * 3 + 3, start: t, end: t, spans: const []),
      ],
    );
    final harness = ChatHarness(session: 's1', states: {'s1': state});
    await tester.pumpWidget(
      testApp(const Scaffold(body: TrajectoryTab(sessionId: 's1')), overrides: harness.overrides),
    );
    await pumpFrames(tester, 6);
    final container = ProviderScope.containerOf(tester.element(find.byType(TrajectoryTab)));
    await tester.tap(find.text('按轮次跳转'));
    await pumpFrames(tester);
    await tester.enterText(find.byType(TextField), '97');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await pumpFrames(tester);
    expect(find.text('没有找到这一轮的提问'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '96');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await pumpFrames(tester);
    expect(container.read(chatRevealProvider)?.promptSeq, 290);
    expect(container.read(chatRevealProvider)?.toTurn, isTrue);
  });

  testWidgets('#4429 the question index includes follow-ups in the same turn and file-only prompts', (tester) async {
    usePhoneView(tester);
    final t = DateTime(2026, 4, 2);
    final state = ChatState(
      loading: false,
      hasMoreHistory: true,
      items: [
        UserChatItem(seq: 1, time: t, text: '第一问', images: const [], files: const []),
        AssistantChatItem(id: 'a2', seq: 2, time: t, text: '回答', reasoning: ''),
        UserChatItem(seq: 3, time: t, text: '继续提问', images: const [], files: const []),
        UserChatItem(
          seq: 5,
          time: t,
          text: '',
          images: const [],
          files: const [FileAttachment(name: 'notes.md')],
        ),
      ],
      turns: [
        TurnTrace(turn: 17, startSeq: 0, endSeq: 3, start: t, end: t, spans: const []),
        TurnTrace(turn: 18, startSeq: 4, endSeq: 6, start: t, end: t, spans: const []),
      ],
    );
    final harness = ChatHarness(session: 's1', states: {'s1': state});
    await tester.pumpWidget(
      testApp(const Scaffold(body: TrajectoryTab(sessionId: 's1')), overrides: harness.overrides),
    );
    await pumpFrames(tester, 6);
    final container = ProviderScope.containerOf(tester.element(find.byType(TrajectoryTab)));
    await tester.tap(find.text('提问目录'));
    await tester.pumpAndSettle();
    expect(find.text('第一问'), findsOneWidget);
    expect(find.text('回答'), findsNothing);
    expect(find.text('notes.md'), findsOneWidget);
    expect(find.textContaining('第 17 轮'), findsNWidgets(2));
    expect(find.textContaining('第 18 轮'), findsOneWidget);
    await tester.tap(find.text('加载更早的轮次'));
    await tester.pumpAndSettle();
    expect(harness.controllers['s1']!.loadOlderCalls, 1);
    await tester.enterText(find.byType(TextField), '继续');
    await tester.pumpAndSettle();
    expect(find.text('第一问'), findsNothing);
    await tester.tap(find.text('继续提问'));
    await tester.pumpAndSettle();
    expect(container.read(chatRevealProvider)?.promptSeq, 3);
    expect(container.read(chatRevealProvider)?.toTurn, isTrue);
  });

  testWidgets('trajectory filters loaded text by local date and jumps to the exact reply', (tester) async {
    usePhoneView(tester);
    final t = DateTime(2026, 4, 2);
    final state = ChatState(
      loading: false,
      hasMoreHistory: true,
      items: [
        UserChatItem(
          seq: 1,
          time: t.subtract(const Duration(minutes: 1)).toUtc(),
          text: 'Blue 灯 之前',
          images: const [],
          files: const [],
        ),
        AssistantChatItem(id: 'a2', seq: 2, time: t.toUtc(), text: 'ＢＬＵＥ 灯 零点', reasoning: '隐含内容'),
        UserChatItem(seq: 3, time: DateTime(2026, 4, 3, 23, 59).toUtc(), text: '灯 Blue 晚上', images: const [], files: const []),
        AssistantChatItem(id: 'a4', seq: 4, time: DateTime(2026, 4, 4).toUtc(), text: 'Blue 灯 之后', reasoning: ''),
        AssistantChatItem(id: 'draft', time: t, streaming: true, text: 'Blue 灯 草稿', reasoning: ''),
      ],
      turns: [TurnTrace(turn: 1, startSeq: 0, endSeq: 5, start: t, end: t, spans: const [])],
    );
    final harness = ChatHarness(session: 's1', states: {'s1': state});
    await tester.pumpWidget(
      testApp(const Scaffold(body: TrajectoryTab(sessionId: 's1')), overrides: harness.overrides),
    );
    await pumpFrames(tester, 6);
    final container = ProviderScope.containerOf(tester.element(find.byType(TrajectoryTab)));
    await tester.tap(find.byTooltip('查找已加载的消息'));
    await tester.pumpAndSettle();
    final material = MaterialLocalizations.of(tester.element(find.byType(TrajectorySearch)));
    expect(find.text('Blue 灯 草稿'), findsNothing);
    await tester.enterText(find.byType(TextField), '隐含内容');
    await tester.pumpAndSettle();
    expect(find.text('已加载的提问和回复中没有匹配项。'), findsOneWidget);
    await tester.tap(find.text('加载更早的轮次'));
    await tester.pumpAndSettle();
    expect(harness.controllers['s1']!.loadOlderCalls, 1);
    await tester.enterText(find.byType(TextField), 'blue 灯');
    await tester.pumpAndSettle();
    expect(find.text('Blue 灯 之前'), findsOneWidget);
    expect(find.text('Blue 灯 之后'), findsOneWidget);
    await tester.tap(find.byTooltip(material.dateRangePickerHelpText));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2'));
    await tester.pump();
    await tester.tap(find.text('3'));
    await tester.pump();
    await tester.tap(find.text(material.saveButtonLabel));
    await tester.pumpAndSettle();
    expect(find.text('Blue 灯 之前'), findsNothing);
    expect(find.text('Blue 灯 之后'), findsNothing);
    expect(find.text('灯 Blue 晚上'), findsOneWidget);
    await tester.tap(find.text('ＢＬＵＥ 灯 零点'));
    await tester.pumpAndSettle();
    expect(container.read(chatRevealProvider)?.messageId, 'a2');
    expect(container.read(chatRevealProvider)?.toTurn, isTrue);
  });

  testWidgets('an open trajectory search never displays another host with the same session id', (tester) async {
    usePhoneView(tester);
    final t = DateTime(2026, 4, 1);
    final state = ChatState(
      loading: false,
      items: [UserChatItem(seq: 1, time: t, text: '旧主机', images: const [], files: const [])],
      turns: [TurnTrace(turn: 1, startSeq: 0, endSeq: 2, start: t, end: t, spans: const [])],
    );
    final harness = ChatHarness(session: 's1', states: {'s1': state});
    await tester.pumpWidget(
      testApp(const Scaffold(body: TrajectoryTab(sessionId: 's1')), overrides: harness.overrides),
    );
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(tester.element(find.byType(TrajectoryTab)));
    await tester.tap(find.byTooltip('查找已加载的消息'));
    await tester.pumpAndSettle();
    expect(find.text('旧主机'), findsOneWidget);
    container.read(activeHostProvider.notifier).select(const HostRef.ssh('another'));
    harness.controllers['s1']!.emit(
      ChatState(
        loading: false,
        items: [UserChatItem(seq: 1, time: t, text: '新主机', images: const [], files: const [])],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('新主机'), findsNothing);
    expect(find.text('旧主机'), findsNothing);
    expect(container.read(chatRevealProvider), isNull);
  });

  testWidgets('trajectory calendar jumps to the first loaded prompt on a chosen local day', (tester) async {
    usePhoneView(tester);
    final times = [DateTime(2026, 4, 2, 0, 1), DateTime(2026, 4, 2, 23), DateTime(2026, 4, 5)];
    final state = ChatState(
      loading: false,
      items: [
        for (final (i, t) in times.indexed)
          UserChatItem(seq: i * 3 + 2, time: t.toUtc(), text: 'test $i', images: const [], files: const []),
      ],
      turns: [
        for (final (i, t) in times.indexed)
          TurnTrace(turn: i + 1, startSeq: i * 3 + 1, endSeq: i * 3 + 3, start: t, end: t, spans: const []),
      ],
    );
    final harness = ChatHarness(session: 's1', states: {'s1': state});
    await tester.pumpWidget(
      testApp(const Scaffold(body: TrajectoryTab(sessionId: 's1')), overrides: harness.overrides),
    );
    await pumpFrames(tester, 6);
    final container = ProviderScope.containerOf(tester.element(find.byType(TrajectoryTab)));
    await tester.tap(find.byTooltip('按日期跳转到已加载的轮次'));
    await pumpFrames(tester, 8);
    final picker = tester.widget<CalendarDatePicker>(find.byType(CalendarDatePicker));
    expect(picker.selectableDayPredicate!(DateTime(2026, 4, 3)), isFalse);
    expect(container.read(chatRevealProvider), isNull);
    await tester.tap(find.text('2'));
    final ok = MaterialLocalizations.of(tester.element(find.byType(CalendarDatePicker))).okButtonLabel;
    await tester.tap(find.text(ok));
    await pumpFrames(tester, 8);
    expect(container.read(chatRevealProvider)?.promptSeq, 2);
    expect(container.read(chatRevealProvider)?.toTurn, isTrue);
  });
}
