import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/state/settings_state.dart';
import 'package:dsh_app/ui/chat/chat_screen.dart';
import 'package:dsh_app/ui/chat/widgets/assistant_message.dart';
import 'package:dsh_app/ui/chat/widgets/foldable_message.dart';
import 'package:dsh_app/ui/chat/widgets/message_selection.dart';
import 'package:dsh_app/ui/chat/widgets/user_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/harness.dart';
import 'support/sample_chat.dart';

void main() {
  setUpAll(loadTestFonts);

  final text = List.generate(12, (i) => 'Paragraph $i').join('\n\n');

  Future<void> show(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(testApp(Scaffold(body: SingleChildScrollView(child: child))));
    await pumpFrames(tester);
  }

  testWidgets('toggling folding updates cached prompts and final replies in an open chat', (tester) async {
    SharedPreferences.setMockInitialValues({});
    usePhoneView(tester);
    mockClipboard(tester);
    final harness = ChatHarness(
      session: 's1',
      states: {
        's1': ChatState(loading: false, items: [user(1, text), assistant(2, text, isFinalAnswer: true)]),
      },
    );
    await tester.pumpWidget(testApp(const ChatScreen(), overrides: harness.overrides));
    await pumpFrames(tester);
    final scope = ProviderScope.containerOf(tester.element(find.byType(ChatScreen)));
    final settings = scope.read(settingsProvider.notifier);
    expect(find.byType(FoldableMessage), findsNothing);
    await settings.setFoldAfterLines(4);
    await pumpFrames(tester);
    expect(find.text('展开全文'), findsNWidgets(2));
    await settings.setFoldAfterLines(0);
    await pumpFrames(tester);
    expect(find.byType(FoldableMessage), findsNothing);
  });

  for (final isUser in [true, false]) {
    testWidgets('fold long bodies in place without replacing the source (user: $isUser)', (tester) async {
      final message = isUser
          ? UserBubble(text: text, foldAfterLines: 4)
          : AssistantMessage(item: assistant(1, text), showActions: true, foldAfterLines: 4);
      await show(tester, message);
      final fold = find.byType(FoldableMessage);
      final folded = tester.getSize(fold).height;
      expect(tester.widget<MessageSelection>(find.byType(MessageSelection)).text, text);
      await tester.tap(find.text('展开全文'));
      await pumpFrames(tester);
      expect(tester.getSize(fold).height, greaterThan(folded));
      await tester.ensureVisible(find.text('收起'));
      await tester.tap(find.text('收起'));
      await pumpFrames(tester);
      expect(tester.getSize(fold).height, folded);
    });
  }

  testWidgets('short prompts, streams and intermediate replies have no fold action', (tester) async {
    for (final message in [
      const UserBubble(text: '1\n2\n3\n4', foldAfterLines: 4),
      UserBubble(text: text),
      AssistantMessage(item: assistant(1, text, streaming: true), showActions: true, foldAfterLines: 4),
      AssistantMessage(item: assistant(2, text), foldAfterLines: 4),
    ]) {
      await show(tester, message);
      expect(find.text('展开全文'), findsNothing);
    }
  });
}
