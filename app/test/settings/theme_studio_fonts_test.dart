import 'dart:io';
import 'dart:typed_data';

import 'package:dsh_app/themes/theme_library.dart';
import 'package:dsh_app/ui/settings/appearance/theme_studio_controller.dart';
import 'package:dsh_app/ui/settings/appearance/theme_studio_groups.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget body) => MaterialApp(theme: buildLightTheme(), home: Scaffold(body: body));

Uint8List _font(int mark) => Uint8List.fromList([0x4F, 0x54, 0x54, 0x4F, 0, 0, 0, 0, 0, 0, 0, mark]);

void main() {
  testWidgets('a picked reply font can also reach the interface in one undoable edit', (tester) async {
    final c = ThemeStudioController(initial: ThemePack.paper);
    addTearDown(c.dispose);
    final original = c.pack.typography;
    final bytes = File('assets/fonts/JetBrainsMono-Regular.ttf').readAsBytesSync();
    await tester.runAsync(() => c.useFont(ThemeFontRole.reading, 'Story.ttf', bytes));
    final family = c.fontFamilies['Story.ttf'];
    expect(family, isNotNull);
    await tester.pumpWidget(
      _app(
        ListenableBuilder(
          listenable: c,
          builder: (_, _) => StudioTypographyGroup(c: c, open: false, onToggle: () {}),
        ),
      ),
    );
    final apply = find.byKey(const ValueKey('theme-studio-apply-font'));
    expect(c.pack.typography.uiFont, original.uiFont);
    await tester.tap(apply);
    await tester.pump();
    expect(apply, findsNothing);
    expect(c.pack.typography.codeFont, original.codeFont);
    final theme = buildLightTheme(themePack: c.pack, loadedFonts: c.fontFamilies);
    expect(theme.textTheme.labelLarge!.fontFamily, family);
    expect(theme.textTheme.headlineMedium!.fontFamily, family);
    c.undo();
    await tester.pump();
    expect(c.pack.typography.uiFont, original.uiFont);
    expect(c.pack.typography.readingFont, 'Story.ttf');
    expect(apply, findsOneWidget);
  });

  testWidgets('reusing a local font keeps its loaded family and undo releases the draft file', (tester) async {
    final c = ThemeStudioController(initial: ThemePack.paper);
    addTearDown(c.dispose);
    final bytes = File('assets/fonts/JetBrainsMono-Regular.ttf').readAsBytesSync();
    await tester.runAsync(() async {
      await c.useFont(ThemeFontRole.reading, 'Book.ttf', bytes);
      final preview = c.fontFamilies['Book.ttf'];
      expect(preview, isNotNull);
      await c.useFont(ThemeFontRole.ui, '书体.ttf', Uint8List.fromList(bytes));
      expect(c.pack.typography.uiFont, 'Book.ttf');
      expect(c.assets, hasLength(1));
      expect(c.fontFamilies['Book.ttf'], preview);
      expect(c.assets['Book.ttf'], same(bytes));
    });
    c.undo();
    expect(c.pack.typography.readingFont, 'Book.ttf');
    c.undo();
    expect(c.assets, isEmpty);
    expect(c.fontFamilies, isEmpty);
    expect(c.isDirty, isFalse);
  });

  testWidgets('a saved font reuses its preview only for this revision of the theme', (tester) async {
    final c = ThemeStudioController(initial: ThemePack.paper);
    addTearDown(c.dispose);
    final bytes = File('assets/fonts/JetBrainsMono-Regular.ttf').readAsBytesSync();
    await tester.runAsync(() async {
      await c.useFont(ThemeFontRole.reading, 'Book.ttf', bytes);
      final temp = await Directory.systemTemp.createTemp('studio-font-');
      final fonts = ThemeFonts.instance;
      final library = ThemeLibrary(() async => temp);
      try {
        final saved = await library.saveCustom(c.forSave, assets: c.assets);
        fonts.keepPreviewFonts(saved, c.fontFamilies);
        expect(await fonts.loadFor(await library.load(saved.id)), c.fontFamilies);
        final edited = ThemeStudioController(initial: saved, editing: true);
        try {
          await edited.useFont(ThemeFontRole.ui, 'another-name.ttf', Uint8List.fromList(bytes));
          expect(edited.assets, isEmpty);
          expect(edited.pack.typography.uiFont, 'Book.ttf');
        } finally {
          edited.dispose();
        }
        final replaced = await fonts.loadFor(saved.copyWith(assetRevision: saved.assetRevision + 1));
        expect(replaced['Book.ttf'], isNotNull);
        expect(replaced['Book.ttf'], isNot(c.fontFamilies['Book.ttf']));
        fonts.forget(saved.id);
      } finally {
        await temp.delete(recursive: true);
      }
    });
  });

  test('two different fonts picked under one file name stay two files', () async {
    final c = ThemeStudioController(initial: ThemePack.paper);
    addTearDown(c.dispose);
    await c.useFont(ThemeFontRole.ui, 'Regular.otf', _font(1));
    await c.useFont(ThemeFontRole.code, 'Regular.otf', _font(2));
    // The same file again shares the name it already has.
    await c.useFont(ThemeFontRole.heading, 'Regular.otf', _font(1));
    final t = c.pack.typography;
    expect((t.uiFont, t.codeFont, t.headingFont), ('Regular.otf', 'Regular-2.otf', 'Regular.otf'));
    expect(c.assets['Regular.otf']!.last, 1);
    expect(c.assets['Regular-2.otf']!.last, 2);

    // A pack takes names that differ only in case for one name: a third font can't be regular.otf,
    // and the first one picked again under that spelling is still Regular.otf.
    await c.useFont(ThemeFontRole.code, 'regular.otf', _font(3));
    await c.useFont(ThemeFontRole.ui, 'REGULAR.otf', _font(1));
    expect((c.pack.typography.codeFont, c.pack.typography.uiFont), ('regular-3.otf', 'Regular.otf'));
    expect(c.assets.keys.toSet(), {'Regular.otf', 'Regular-2.otf', 'regular-3.otf'});
  });
}
