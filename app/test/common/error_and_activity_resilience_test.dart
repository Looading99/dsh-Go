import 'package:dsh_app/state/run_activity.dart';
import 'package:dsh_app/ui/chat/widgets/activity_strip.dart';
import 'package:dsh_app/ui/common/app_messenger.dart';
import 'package:dsh_app/ui/common/friendly_error_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../chat/support/harness.dart';

void main() {
  testWidgets('ActivityStrip survives rapid A -> B -> A -> C transitions on Android without duplicate keys', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      final start = DateTime(2027, 1, 3, 0, 20);
      RunActivity act(ActivityKind kind, String title, {String detail = ''}) =>
          RunActivity(kind: kind, title: title, detail: detail, since: start, turnStart: start);

      final current = ValueNotifier<RunActivity?>(act(ActivityKind.thinking, '思考中'));
      addTearDown(current.dispose);

      await tester.pumpWidget(
        testApp(
          Scaffold(
            body: ValueListenableBuilder<RunActivity?>(
              valueListenable: current,
              builder: (_, value, _) => ActivityStripRise(activity: value),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 20));

      // Rapid A -> B -> A -> C well inside the 160ms fade-out window.
      current.value = act(ActivityKind.tool, '运行', detail: 'echo ok');
      await tester.pump(const Duration(milliseconds: 30));
      current.value = act(ActivityKind.thinking, '思考中');
      await tester.pump(const Duration(milliseconds: 30));
      current.value = act(ActivityKind.writing, '回复中');
      await tester.pump(const Duration(milliseconds: 30));
      await tester.pump(const Duration(milliseconds: 300));

      expect(tester.takeException(), isNull);
      expect(find.text('回复中'), findsOneWidget);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('AppMessenger nested Scaffolds do not collide on LiquidPop Hero tags during route transitions', (
    tester,
  ) async {
    late BuildContext inner;
    await tester.pumpWidget(
      testApp(
        AppMessenger(
          child: Scaffold(
            body: Scaffold(
              body: Builder(
                builder: (context) {
                  inner = context;
                  return const Center(child: Text('home'));
                },
              ),
            ),
          ),
        ),
      ),
    );

    ScaffoldMessenger.of(inner).showSnackBar(const SnackBar(content: Text('已复制')));
    await tester.pump(const Duration(milliseconds: 40));

    // Push another route while both nested Scaffolds carry the SnackBar.
    Navigator.of(inner).push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('next'))));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('next'), findsOneWidget);
  });

  testWidgets('FriendlyErrorWidget renders calmly in full and tiny constraints without ancestor Theme', (
    tester,
  ) async {
    final details = FlutterErrorDetails(exception: StateError('synthetic boom'));

    // Standalone without MaterialApp or Theme.
    await tester.pumpWidget(FriendlyErrorWidget(details: details, brightness: Brightness.dark));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('此处界面显示异常'), findsOneWidget);

    // Tiny slot: must not overflow.
    await tester.pumpWidget(
      Center(
        child: SizedBox(
          width: 36,
          height: 24,
          child: FriendlyErrorWidget(details: details, brightness: Brightness.light),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('!'), findsOneWidget);
  });
}
