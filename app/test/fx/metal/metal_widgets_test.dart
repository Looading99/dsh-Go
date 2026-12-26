// Portions derived from Libraries.dev Metal (https://github.com/Jakubantalik/Libraries.dev), MIT, Copyright (c) 2026 Jakub Antalik. See THIRD_PARTY_NOTICES.md.

import 'package:dsh_app/ui/fx/metal/metal_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _host(Widget child, {Brightness brightness = Brightness.dark, bool reduced = false}) => MaterialApp(
  theme: ThemeData(brightness: brightness, colorSchemeSeed: const Color(0xFF3F6AD8)),
  home: Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
      child: Scaffold(body: Center(child: child)),
    ),
  ),
);

void main() {
  testWidgets('MetalBadge paused shows a still frame and animates when active', (tester) async {
    await tester.pumpWidget(_host(const MetalBadge(text: '新', paused: true)));
    await tester.pump();
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);

    await tester.pumpWidget(_host(const MetalBadge(text: '新')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.binding.hasScheduledFrame, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('MetalBadge keeps the Figma size and grows for longer labels', (tester) async {
    await tester.pumpWidget(_host(const MetalBadge()));
    // Within half a pixel: label widths differ a little between font builds.
    final first = tester.getSize(find.byType(MetalBadge));
    expect(first.width, moreOrLessEquals(45, epsilon: 0.5));
    expect(first.height, 25);
    await tester.pumpWidget(_host(const MetalBadge(text: '新版本可用', scale: 1.2)));
    final size = tester.getSize(find.byType(MetalBadge));
    expect(size.height, 30);
    expect(size.width, greaterThan(54));
    expect(find.text('新版本可用'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
