// The status line above the composer: 60-character segments and the opt-in
// progress ring, sharing the plugin's tone and tap.

import 'package:dsh_app/plugins/native/native_model.dart';
import 'package:dsh_app/plugins/native/native_surface.dart';
import 'package:dsh_app/ui/plugins/native/composer_strip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../chat/support/harness.dart';

void main() {
  setUpAll(loadTestFonts);

  test('nativeStripLine prefers live segments and keeps the trailing value within budget', () {
    const strip = NativeStrip(
      package: 'p',
      id: 'line',
      text: '余额 · 22:30',
    );
    const live = NativeStrip(
      package: 'p',
      id: 'line',
      text: 'old',
      ringProgress: 0.5,
      tone: 'good',
    );
    final state = NativeSurfaceState(
      loading: false,
      data: {
        'text': '旧值',
        'segments': [
          {'text': '余额 ¥10' },
          {'text': '22:30', 'align': 'right', 'tone': 'warn'},
        ],
        'progress': 0.7,
      },
    );
    final line = nativeStripLine(live, state);
    expect(line.text, '余额 ¥10 · 22:30');
    expect(line.segments.map((s) => s.text), ['余额 ¥10', '22:30']);
    expect(line.ringProgress, 0.7);
    expect(line.tone, 'good');

    final plain = nativeStripLine(strip, const NativeSurfaceState(loading: false));
    expect(plain.text, '余额 · 22:30');
    expect(plain.segments, isEmpty);
    expect(plain.ringProgress, isNull);
  });

  testWidgets('a ring strip draws its progress and a segmented strip its labels', (tester) async {
    usePhoneView(tester);
    await tester.pumpWidget(
      testApp(
        Scaffold(
          body: Column(
            children: [
              ComposerStrip(
                package: 'p',
                title: 'P',
                text: '¥0.66',
                ringProgress: 0.62,
                tone: 'good',
                onTap: () {},
              ),
              ComposerStrip(
                package: 'q',
                title: 'Q',
                text: '余额 · 22:30',
                segments: const [
                  (text: '余额', align: null, tone: null),
                  (text: '22:30', align: 'right', tone: 'warn'),
                ],
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
    await pumpFrames(tester);
    expect(find.byKey(const ValueKey('strip-ring')), findsOneWidget);
    expect(find.text('¥0.66'), findsOneWidget);
    expect(find.text('余额'), findsOneWidget);
    expect(find.text('22:30'), findsOneWidget);
  });
}