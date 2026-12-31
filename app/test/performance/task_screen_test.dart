import 'dart:async';

import 'package:dsh_app/performance/performance_state.dart';
import 'package:dsh_app/state/android_features.dart';
import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/ui/chat/chat_screen.dart';
import 'package:dsh_app/ui/settings/performance_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../chat/support/harness.dart';

void main() {
  const channel = MethodChannel('dsh/app');
  const idle = ChatState(loading: false);
  const busy = ChatState(loading: false, running: true);

  Future<({ChatHarness chat, List<bool> requests})> mount(
    WidgetTester tester, {
    bool enabled = false,
    String platform = 'android',
  }) async {
    SharedPreferences.setMockInitialValues({if (enabled) 'performance.keep_screen_on': true});
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    usePhoneView(tester);
    mockClipboard(tester);
    final chat = ChatHarness(session: 'task', extra: [operatingSystemProvider.overrideWithValue(platform)]);
    final requests = <bool>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'setTaskScreenOn') requests.add(call.arguments['on'] as bool);
      return null;
    });
    addTearDown(() async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpWidget(const SizedBox.shrink());
      await pumpFrames(tester);
      messenger.setMockMethodCallHandler(channel, null);
    });
    await tester.pumpWidget(testApp(const ChatScreen(), overrides: chat.overrides));
    await pumpFrames(tester);
    final scope = ProviderScope.containerOf(tester.element(find.byType(ChatScreen)));
    expect(scope.read(performancePrefsProvider).keepScreenOn, enabled);
    return (chat: chat, requests: requests);
  }

  testWidgets('only a visible, running Android chat opts into keeping the screen on', (tester) async {
    final rig = await mount(tester, enabled: true);
    expect(rig.requests, isEmpty);
    final chat = rig.chat.controllers['task']!;
    chat.emit(busy);
    await pumpFrames(tester);
    expect(rig.requests, [true]);

    final navigator = Navigator.of(tester.element(find.byType(ChatScreen)));
    unawaited(navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold())));
    await pumpFrames(tester);
    expect(rig.requests, [true, false]);
    navigator.pop();
    await pumpFrames(tester);
    expect(rig.requests, [true, false, true]);

    for (final phase in [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused]) {
      tester.binding.handleAppLifecycleStateChanged(phase);
    }
    await tester.pump();
    expect(rig.requests, [true, false, true, false]);
    for (final phase in [AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]) {
      tester.binding.handleAppLifecycleStateChanged(phase);
    }
    await pumpFrames(tester);
    expect(rig.requests.last, isTrue);

    chat.emit(idle);
    await pumpFrames(tester);
    expect(rig.requests.last, isFalse);
    chat.emit(busy);
    await pumpFrames(tester);
    expect(rig.requests.last, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    await pumpFrames(tester);
    expect(rig.requests.last, isFalse);
  });

  testWidgets('stacked chat pages share a request until the option is switched off', (tester) async {
    final rig = await mount(tester, enabled: true);
    final context = tester.element(find.byType(ChatScreen));
    final prefs = ProviderScope.containerOf(context).read(performancePrefsProvider.notifier);
    rig.chat.controllers['task']!.emit(busy);
    await pumpFrames(tester);
    final navigator = Navigator.of(context);
    unawaited(navigator.push(MaterialPageRoute<void>(builder: (_) => const ChatScreen())));
    await pumpFrames(tester);
    expect(rig.requests.last, isTrue);
    navigator.pop();
    await pumpFrames(tester);
    expect(rig.requests.last, isTrue);
    await prefs.setKeepScreenOn(false);
    await pumpFrames(tester);
    expect(rig.requests.last, isFalse);
  });

  for (final platform in ['android', 'ios', 'ohos', 'linux']) {
    testWidgets('$platform never forces the display on without an Android opt-in', (tester) async {
      final rig = await mount(tester, enabled: platform != 'android', platform: platform);
      rig.chat.controllers['task']!.emit(busy);
      await pumpFrames(tester);
      expect(rig.requests, isEmpty);
    });
  }

  testWidgets('Android can enable the setting and keep it when resetting effects', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      testApp(const PerformancePage(), overrides: [operatingSystemProvider.overrideWithValue('android')]),
    );
    await pumpFrames(tester);
    final container = ProviderScope.containerOf(tester.element(find.byType(PerformancePage)));
    final tile = find.byKey(const ValueKey('performance-keep-screen-on'));
    await tester.scrollUntilVisible(tile, 200, scrollable: find.byType(Scrollable).first);
    await Scrollable.ensureVisible(tester.element(tile), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    await container.read(performancePrefsProvider.notifier).resetEffects();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('performance.keep_screen_on'), isTrue);
  });
}
