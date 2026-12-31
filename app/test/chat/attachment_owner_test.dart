import 'dart:async';

import 'package:dsh_app/state/android_features.dart';
import 'package:dsh_app/state/attachments.dart';
import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/state/sessions_state.dart';
import 'package:dsh_app/ui/chat/chat_screen.dart';
import 'package:dsh_app/ui/chat/widgets/attachments.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/harness.dart';

void _mockImageClipboard(WidgetTester tester, Future<Uint8List?> Function() read) {
  const channel = MethodChannel('dsh/files');
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
    if (call.method != 'pasteImage') return null;
    expect(call.arguments, {'maxBytes': maxImageBytes});
    return read();
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
}

Future<ChatHarness> _pumpChat(WidgetTester tester, {ChatHarness? harness}) async {
  usePhoneView(tester);
  mockClipboard(tester);
  SharedPreferences.setMockInitialValues({});
  final ui = harness ?? ChatHarness(session: 's1', states: const {'s1': ChatState(loading: false)});
  await tester.pumpWidget(
    testApp(
      const ChatScreen(),
      overrides: [operatingSystemProvider.overrideWithValue('android'), ...ui.overrides],
    ),
  );
  await pumpFrames(tester);
  return ui;
}

Future<void> _openPanel(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('添加图片或文件'));
  await pumpFrames(tester);
}

void main() {
  setUpAll(loadTestFonts);

  group('pastedPicture', () {
    test('names the draft from the bytes, not a provider MIME hint', () {
      final jpeg = Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0, 0x00, 0x10]);
      final picture = pastedPicture(jpeg);
      expect(picture?.mediaType, 'image/jpeg');
      expect(picture?.name, '图片.jpg');
      expect(picture?.bytes, jpeg);
      final png = pastedPicture(tinyPng);
      expect(png?.mediaType, 'image/png');
      expect(png?.name, '图片.png');
      expect(pastedPicture(null), isNull);
      expect(pastedPicture(Uint8List.fromList('not an image'.codeUnits)), isNull);
    });
  });

  testWidgets('Android image paste reads on request and stays on the initiating draft', (tester) async {
    final pending = Completer<Uint8List>();
    var reads = 0;
    _mockImageClipboard(tester, () async {
      reads++;
      return reads == 1 ? pending.future : tinyPng;
    });
    final ui = await _pumpChat(tester);
    await _openPanel(tester);
    expect(reads, 0);
    await tester.tap(find.text('粘贴图片'));
    await pumpFrames(tester);
    expect(reads, 1);
    final scope = ProviderScope.containerOf(tester.element(find.byType(ChatScreen)));
    scope.read(currentSessionProvider.notifier).select('other');
    await pumpFrames(tester);
    pending.complete(tinyPng);
    await pumpFrames(tester);
    expect(find.byType(ComposerTray), findsNothing);
    expect(ui.controllers['s1']!.sent, isEmpty);
  });

  testWidgets('composer paste entry reads the clipboard on request', (tester) async {
    var reads = 0;
    _mockImageClipboard(tester, () async {
      reads++;
      return tinyPng;
    });
    await _pumpChat(tester);
    await tester.enterText(find.byType(TextField), 'hello');
    await pumpFrames(tester);
    await tester.longPress(find.byType(TextField));
    await pumpFrames(tester);
    expect(find.text('粘贴图片'), findsOneWidget);
    await tester.tap(find.text('粘贴图片'));
    await pumpFrames(tester);
    expect(reads, 1);
    expect(tester.widget<ComposerTray>(find.byType(ComposerTray)).items.single.bytes, tinyPng);
  });

  testWidgets('Android image paste skips the clipboard with a full tray', (tester) async {
    var reads = 0;
    _mockImageClipboard(tester, () async {
      reads++;
      return null;
    });
    final ui = ChatHarness(session: 's1', states: const {'s1': ChatState(loading: false)});
    ui.picker.files = [
      for (var i = 0; i < maxAttachments; i++) DraftAttachment.sniff('file-$i.txt', Uint8List.fromList([65])),
    ];
    await _pumpChat(tester, harness: ui);
    await _openPanel(tester);
    await tester.tap(find.text('文件'));
    await pumpFrames(tester);
    expect(tester.widget<ComposerTray>(find.byType(ComposerTray)).items, hasLength(maxAttachments));
    await _openPanel(tester);
    await tester.tap(find.text('粘贴图片'));
    await pumpFrames(tester);
    expect(reads, 0);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  for (final problem in ['empty', 'non-image', 'too_large', 'permission']) {
    testWidgets('Android clipboard $problem produces feedback without an attachment', (tester) async {
      _mockImageClipboard(tester, () async {
        if (problem == 'empty') return null;
        if (problem == 'non-image') return Uint8List.fromList('hello'.codeUnits);
        throw PlatformException(code: problem);
      });
      await _pumpChat(tester);
      await _openPanel(tester);
      await tester.tap(find.text('粘贴图片'));
      await pumpFrames(tester);
      expect(find.byType(ComposerTray), findsNothing);
      expect(find.byType(SnackBar), findsOneWidget);
      if (problem == 'too_large') expect(find.textContaining('20 MB'), findsOneWidget);
    });
  }
}
