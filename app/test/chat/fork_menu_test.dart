import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/state/sessions_state.dart';
import 'package:dsh_app/ui/chat/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/harness.dart';
import 'support/sample_chat.dart';

Future<ChatHarness> _pumpChat(WidgetTester tester, ChatHarness harness) async {
  usePhoneView(tester);
  mockClipboard(tester);
  SharedPreferences.setMockInitialValues({});
  await tester.pumpWidget(testApp(const ChatScreen(), overrides: harness.overrides));
  await pumpFrames(tester);
  return harness;
}

void main() {
  setUpAll(loadTestFonts);

  testWidgets('user prompt menu branches before the message and switches chats', (tester) async {
    final harness = ChatHarness(
      session: 's1',
      states: {
        's1': ChatState(loading: false, items: [user(1, 'hi'), assistant(2, 'answer', isFinalAnswer: true)]),
      },
    );
    await _pumpChat(tester, harness);
    await tester.longPress(find.text('hi'));
    await pumpFrames(tester);
    await tester.tap(find.widgetWithText(TextSelectionToolbarTextButton, '更多'));
    await pumpFrames(tester);
    expect(find.text('从这条消息之前分叉'), findsOneWidget);
    await tester.tap(find.text('从这条消息之前分叉'));
    await pumpFrames(tester);
    final chat = harness.controllers['s1']!;
    expect(chat.edited, [1]);
    expect(chat.forkBumpTitles, [true]);
    final container = ProviderScope.containerOf(tester.element(find.byType(ChatScreen)));
    expect(container.read(currentSessionProvider), 'fork-session');
    expect(find.text('已在新对话中继续'), findsOneWidget);
    await tester.tap(find.text('返回原对话'));
    await pumpFrames(tester);
    expect(container.read(currentSessionProvider), 's1');
  });

  testWidgets('plus panel forks the current context and offers a way back', (tester) async {
    final harness = ChatHarness(
      session: 's1',
      states: {
        's1': ChatState(loading: false, items: [user(1, 'hi'), assistant(2, 'answer', isFinalAnswer: true)]),
      },
    );
    await _pumpChat(tester, harness);
    final chat = harness.controllers['s1']!..canBranchCurrent = true;
    await tester.tap(find.bySemanticsLabel('添加图片或文件'));
    await pumpFrames(tester, 8);
    expect(find.text('带当前上下文另开对话'), findsOneWidget);
    expect(find.textContaining('不含正在输出的文字'), findsOneWidget);
    await tester.ensureVisible(find.text('带当前上下文另开对话'));
    await tester.tap(find.text('带当前上下文另开对话'));
    await pumpFrames(tester, 10);
    expect(chat.currentBranchRequests, 1);
    final container = ProviderScope.containerOf(tester.element(find.byType(ChatScreen)));
    expect(container.read(currentSessionProvider), 'fork-session');
    expect(find.text('已在新对话中继续'), findsOneWidget);
    await tester.tap(find.text('返回原对话'));
    await pumpFrames(tester);
    expect(container.read(currentSessionProvider), 's1');
  });
}
