// A plugin's `replace` rewrites only the draft it was given, through the
// chat screen's real composer and negotiation.

import 'dart:async';

import 'package:dsh_app/ui/chat/chat_screen.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../chat/support/harness.dart';
import 'support.dart';

String _draft(WidgetTester tester) => tester.widget<TextField>(find.byType(TextField).first).controller!.text;

Future<ProviderContainer> _mount(WidgetTester tester, FakeBridge bridge, String? session) async {
  usePhoneView(tester);
  final chat = ChatHarness(session: session);
  await tester.pumpWidget(
    testApp(
      const ChatScreen(),
      overrides: [
        ...chat.overrides,
        ...nativeOverrides(bridge, clock: () => DateTime(2026, 10, 28)),
      ],
    ),
  );
  await pumpFrames(tester);
  return ProviderScope.containerOf(tester.element(find.byType(ChatScreen)));
}

Future<void> _tapTranslateAndAllow(WidgetTester tester) async {
  await tester.enterText(find.byType(TextField).first, 'original');
  await tester.tap(find.text('译成英文'));
  await pumpFrames(tester);
  await tester.tap(find.text('允许'));
  await pumpFrames(tester);
}

void main() {
  setUpAll(loadTestFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final deferred in [false, true]) {
    testWidgets('replace rewrites the supplied draft (deferred: $deferred)', (tester) async {
      final pending = Completer<DshGoInvokeResult>();
      final bridge = FakeBridge(contributions([quickPlugin(wants: ['draft'])]))
        ..features = ['draft.replace']
        ..answer = (_) => pending.future;
      await _mount(tester, bridge, 's1');
      await _tapTranslateAndAllow(tester);
      expect(bridge.invocations.single.draft, 'original');
      const replacement = '  revised\ntext ✨  ';
      final effects = [
        {'type': 'replace', 'text': replacement},
      ];
      pending.complete(
        DshGoInvokeResult.fromJson({
          'v': 1,
          'effects': deferred ? [] : effects,
          if (deferred) 'pending': {'id': 'p1', 'timeoutMs': 30000},
        }),
      );
      await pumpFrames(tester, 2);
      if (deferred) {
        bridge.socket.push({'t': 'done', 'pending': 'p1', 'effects': effects});
        await pumpFrames(tester, 2);
      }
      expect(_draft(tester), replacement);
      final value = tester.widget<TextField>(find.byType(TextField).first).controller!.value;
      expect(value.selection, TextSelection.collapsed(offset: replacement.length));
    });
  }

  testWidgets('replace keeps a draft that changed after the tap', (tester) async {
    final pending = Completer<DshGoInvokeResult>();
    final bridge = FakeBridge(contributions([quickPlugin(wants: ['draft'])]))
      ..features = ['draft.replace']
      ..answer = (_) => pending.future;
    await _mount(tester, bridge, 's1');
    await _tapTranslateAndAllow(tester);
    await tester.enterText(find.byType(TextField).first, 'original + more');
    pending.complete(
      DshGoInvokeResult.fromJson({
        'v': 1,
        'effects': [
          {'type': 'replace', 'text': 'late rewrite'},
        ],
      }),
    );
    await pumpFrames(tester, 2);
    expect(_draft(tester), 'original + more');
    expect(find.text('草稿未替换，已保留当前文字。'), findsOneWidget);
  });

  testWidgets('a plugin without draft access cannot replace the input', (tester) async {
    final bridge = FakeBridge(contributions([quickPlugin()]))
      ..features = ['draft.replace']
      ..answer = (_) => DshGoInvokeResult.fromJson({
        'v': 1,
        'effects': [
          {'replace': 'unrequested rewrite'},
        ],
      });
    await _mount(tester, bridge, 's1');
    await tester.enterText(find.byType(TextField).first, 'keep me');
    await tester.tap(find.text('译成英文'));
    await pumpFrames(tester);
    expect(bridge.invocations.single.draft, isNull);
    expect(_draft(tester), 'keep me');
  });

  testWidgets('an app that did not negotiate draft.replace keeps the draft', (tester) async {
    final bridge = FakeBridge(contributions([quickPlugin(wants: ['draft'])]))
      ..answer = (_) => DshGoInvokeResult.fromJson({
        'v': 1,
        'effects': [
          {'replace': 'unsupported rewrite'},
        ],
      });
    await _mount(tester, bridge, 's1');
    await _tapTranslateAndAllow(tester);
    expect(_draft(tester), 'original');
  });
}