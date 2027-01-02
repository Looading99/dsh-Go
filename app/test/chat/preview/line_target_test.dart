import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/artifacts.dart';
import 'package:dsh_app/state/workspace_state.dart';
import 'package:dsh_app/ui/chat/artifact_preview.dart';
import 'package:dsh_app/ui/chat/preview/line_target.dart';
import 'package:dsh_app/ui/chat/render/code_block.dart';
import 'package:dsh_app/ui/chat/render/markdown_body.dart';
import 'package:dsh_app/ui/chat/render/markdown_image.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gpt_markdown/gpt_markdown.dart';

import '../../files/support/memory_workspace.dart';

Widget _app({
  required MemoryWorkspace workspace,
  required Widget home,
}) => ProviderScope(
  overrides: [workspaceSourceProvider.overrideWith((ref, id) => workspace)],
  child: MaterialApp(
    locale: const Locale('zh'),
    localizationsDelegates: L10n.localizationsDelegates,
    supportedLocales: L10n.supportedLocales,
    theme: buildLightTheme(),
    home: home,
  ),
);

void main() {
  group('sliceHighlightedLines', () {
    test('preserves syntax spans across before, target, and after slices', () {
      const kw = TextStyle(color: Colors.blue);
      const id = TextStyle(color: Colors.green);
      const root = TextSpan(
        style: TextStyle(fontSize: 13),
        children: [
          TextSpan(text: 'void', style: kw),
          TextSpan(text: ' a() {\n  '),
          TextSpan(text: 'final', style: kw),
          TextSpan(text: ' x = 1;\n  '),
          TextSpan(text: 'return', style: kw),
          TextSpan(text: ' x;\n}', style: id),
        ],
      );
      final slices = sliceHighlightedLines(root, firstLine: 10, totalLines: 4, startLine: 11, endLine: 12)!;
      expect(slices.startLine, 11);
      expect(slices.endLine, 12);
      expect(slices.before!.toPlainText(), 'void a() {');
      expect(slices.target.toPlainText(), '  final x = 1;\n  return x;');
      expect(slices.after!.toPlainText(), '}');
    });

    test('handles blank lines and window boundaries cleanly', () {
      const root = TextSpan(text: '\n\nthird\n\nfifth');
      final slices = sliceHighlightedLines(root, firstLine: 1, totalLines: 5, startLine: 3, endLine: 3)!;
      expect(slices.before!.toPlainText(), '\n');
      expect(slices.target.toPlainText(), 'third');
      expect(slices.after!.toPlainText(), '\nfifth');

      final firstBlank = sliceHighlightedLines(root, firstLine: 1, totalLines: 5, startLine: 1, endLine: 1)!;
      expect(firstBlank.before, isNull);
      expect(firstBlank.target.toPlainText(), '');
      expect(firstBlank.after!.toPlainText(), '\nthird\n\nfifth');

      expect(sliceHighlightedLines(root, firstLine: 50, totalLines: 5, startLine: 10, endLine: 12), isNull);
      expect(sliceHighlightedLines(root, firstLine: 50, totalLines: 5, startLine: 60, endLine: 65), isNull);
    });
  });

  group('splitMarkdownForTarget', () {
    test('maps source lines onto top-level rendered blocks with front matter offset', () {
      const doc = '''---
title: Demo
author: Test
---

# Intro

First paragraph line.

## Details

Target paragraph line 1.
Target paragraph line 2.

## Footer

Last section.''';
      final front = splitFrontMatter(doc);
      expect(front.bodyStartLine, 5);
      final split = splitMarkdownForTarget(
        front.body,
        bodyStartLine: front.bodyStartLine,
        location: const WorkspaceLinkLocation(startLine: 12),
        html: MarkdownBody.markdownHtml,
      )!;
      expect(split.before, contains('# Intro'));
      expect(split.target, contains('Target paragraph line 1.'));
      expect(split.target, contains('Target paragraph line 2.'));
      expect(split.after, contains('## Footer'));
    });

    test('preserves reference link definitions across split blocks', () {
      const doc = '''# Top

See [guide][g].

# Bottom

More text.

[g]: https://example.com''';
      final split = splitMarkdownForTarget(
        doc,
        bodyStartLine: 1,
        location: const WorkspaceLinkLocation(startLine: 3),
        html: MarkdownBody.markdownHtml,
      )!;
      expect(split.target, contains('See [guide][g].'));
      expect(split.target, contains('[g]: https://example.com'));
    });

    test('splits top-level bullet and numbered lists down to the targeted item', () {
      const doc = '''## ADB Shell

- First bullet item
- Second bullet item
- Third bullet item
- Fourth bullet item

## Next''';
      final bulletSplit = splitMarkdownForTarget(
        doc,
        bodyStartLine: 1,
        location: const WorkspaceLinkLocation(startLine: 6),
        html: MarkdownBody.markdownHtml,
      )!;
      expect(bulletSplit.before, contains('- Third bullet item'));
      expect(bulletSplit.target, '- Fourth bullet item');
      expect(bulletSplit.target, isNot(contains('First bullet item')));
      expect(bulletSplit.after, '## Next');

      const ordered = '''1. Step one
2. Step two
3. Step three
4. Step four''';
      final orderedSplit = splitMarkdownForTarget(
        ordered,
        bodyStartLine: 1,
        location: const WorkspaceLinkLocation(startLine: 3),
        html: MarkdownBody.markdownHtml,
      )!;
      expect(orderedSplit.before, '1. Step one\n2. Step two');
      expect(orderedSplit.target, '3. Step three');
      expect(orderedSplit.after, '4. Step four');

      const nested = '''- Parent A
  - Child A1
  - Child A2
- Parent B''';
      final nestedSplit = splitMarkdownForTarget(
        nested,
        bodyStartLine: 1,
        location: const WorkspaceLinkLocation(startLine: 2),
        html: MarkdownBody.markdownHtml,
      )!;
      expect(nestedSplit.target, '- Parent A\n  - Child A1\n  - Child A2');
      expect(nestedSplit.after, '- Parent B');
    });
  });

  group('ArtifactPreviewPage line jumping', () {
    testWidgets('tapping a code link with :line-range opens preview with subtitle and highlight', (tester) async {
      final workspace = MemoryWorkspace(
        files: {
          'lib/demo.dart': [for (var i = 1; i <= 40; i++) 'final line$i = $i;'].join('\n'),
        },
        root: '/root/work',
      );
      await tester.pumpWidget(
        _app(
          workspace: workspace,
          home: const Scaffold(
            body: MarkdownImageScope(
              sessionId: 's1',
              baseDir: '/root/work',
              child: MarkdownBody(
                text: '[demo.dart](/root/work/lib/demo.dart:12-15)',
                selectable: false,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      tester.widget<GptMarkdown>(find.byType(GptMarkdown)).onLinkTap!(
        '/root/work/lib/demo.dart:12-15',
        'demo.dart',
      );
      await tester.pumpAndSettle();

      expect(find.byType(ArtifactPreviewPage), findsOneWidget);
      expect(find.textContaining('L12–15', skipOffstage: false), findsOneWidget);
      expect(find.byType(LineHighlightBox), findsWidgets);
      final block = tester.widget<CodeBlock>(find.byType(CodeBlock));
      expect(block.firstLineNumber, 1);
      expect(block.highlightLines, (start: 12, end: 15));
      // Target highlight scrolled into the visible viewport.
      final boxRect = tester.getRect(find.byType(LineHighlightBox).first);
      expect(boxRect.top, inInclusiveRange(0.0, 500.0));
    });

    testWidgets('deep line link opens a centered window with load-earlier control', (tester) async {
      final workspace = MemoryWorkspace(
        files: {
          'lib/big.dart': [for (var i = 1; i <= 800; i++) 'final v$i = $i;'].join('\n'),
        },
        root: '/root/work',
      );
      await tester.pumpWidget(
        _app(
          workspace: workspace,
          home: ArtifactPreviewPage(
            sessionId: 's1',
            artifact: const Artifact(path: '/root/work/lib/big.dart', origin: ArtifactOrigin.linked, turn: 1),
            initialLocation: const WorkspaceLinkLocation(startLine: 620),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final block = tester.widget<CodeBlock>(find.byType(CodeBlock));
      expect(block.firstLineNumber, 540);
      expect(block.highlightLines, (start: 620, end: 620));
      expect(find.byType(LineHighlightBox), findsWidgets);
      // Auto-scroll brought line 620 into view, pushing the top load-earlier button above the viewport.
      final highlightRect = tester.getRect(find.byType(LineHighlightBox).first);
      expect(highlightRect.top, inInclusiveRange(0.0, 500.0));

      final loadEarlier = find.byKey(const ValueKey('preview-load-earlier'), skipOffstage: false);
      expect(loadEarlier, findsOneWidget);
      Scrollable.of(tester.element(loadEarlier)).position.jumpTo(0);
      await tester.pumpAndSettle();
      await tester.tap(loadEarlier);
      await tester.pumpAndSettle();
      final afterLoad = tester.widget<CodeBlock>(find.byType(CodeBlock));
      expect(afterLoad.firstLineNumber, 40);
    });

    testWidgets('out-of-range line falls back to line 1 without showing empty screen', (tester) async {
      final workspace = MemoryWorkspace(
        files: {'lib/short.dart': 'final only = 1;\nfinal two = 2;\n'},
        root: '/root/work',
      );
      await tester.pumpWidget(
        _app(
          workspace: workspace,
          home: ArtifactPreviewPage(
            sessionId: 's1',
            artifact: const Artifact(path: '/root/work/lib/short.dart', origin: ArtifactOrigin.linked, turn: 1),
            initialLocation: const WorkspaceLinkLocation(startLine: 9999),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('空文件'), findsNothing);
      final block = tester.widget<CodeBlock>(find.byType(CodeBlock));
      expect(block.firstLineNumber, 1);
      expect(block.code, contains('final only = 1;'));
    });

    testWidgets('Markdown file stays rendered with block highlight and supports source toggle', (tester) async {
      const md = '''---
title: Architecture
---

# Overview

Intro paragraph.

## Target Section

Highlighted rendered body.

## End

Closing text.''';
      final workspace = MemoryWorkspace(files: {'docs/spec.md': md}, root: '/root/work');
      await tester.pumpWidget(
        _app(
          workspace: workspace,
          home: ArtifactPreviewPage(
            sessionId: 's1',
            artifact: const Artifact(path: '/root/work/docs/spec.md', origin: ArtifactOrigin.linked, turn: 1),
            initialLocation: const WorkspaceLinkLocation(startLine: 11),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Default: rendered Markdown with block-level highlight, not raw CodeBlock.
      expect(find.byType(MarkdownBody), findsWidgets);
      expect(find.byType(CodeBlock), findsNothing);
      expect(find.byType(LineHighlightBox), findsOneWidget);
      expect(find.textContaining('L11'), findsOneWidget);
      expect(find.byKey(const ValueKey('preview-source')), findsOneWidget);

      // Tap source toggle: switches to line-numbered CodeBlock highlighting line 11.
      await tester.tap(find.byKey(const ValueKey('preview-source')));
      await tester.pumpAndSettle();
      expect(find.byType(CodeBlock), findsOneWidget);
      final block = tester.widget<CodeBlock>(find.byType(CodeBlock));
      expect(block.highlightLines, (start: 11, end: 11));
      expect(find.byType(LineHighlightBox), findsWidgets);
    });

    testWidgets('Markdown front matter line highlights front matter card', (tester) async {
      const md = '''---
title: Guide
owner: Team
---

# Body

Hello.''';
      final workspace = MemoryWorkspace(files: {'docs/guide.md': md}, root: '/root/work');
      await tester.pumpWidget(
        _app(
          workspace: workspace,
          home: ArtifactPreviewPage(
            sessionId: 's1',
            artifact: const Artifact(path: '/root/work/docs/guide.md', origin: ArtifactOrigin.linked, turn: 1),
            initialLocation: const WorkspaceLinkLocation(startLine: 2),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LineHighlightBox), findsOneWidget);
      expect(find.text('Guide'), findsOneWidget);
    });

    testWidgets('CJK code lines stay pixel-aligned with gutter line numbers over 100 lines', (tester) async {
      final workspace = MemoryWorkspace(
        files: {
          'line-ref-test.txt': [
            for (var i = 1; i <= 120; i++) '${i.toString().padLeft(5, '0')} | 行号引用渲染测试文本',
          ].join('\n'),
        },
        root: '/root/work',
      );
      await tester.pumpWidget(
        _app(
          workspace: workspace,
          home: ArtifactPreviewPage(
            sessionId: 's1',
            artifact: const Artifact(path: '/root/work/line-ref-test.txt', origin: ArtifactOrigin.linked, turn: 1),
            initialLocation: const WorkspaceLinkLocation(startLine: 85),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final boxes = find.byType(LineHighlightBox);
      expect(boxes, findsNWidgets(2));
      final gutterRect = tester.getRect(boxes.at(0));
      final codeRect = tester.getRect(boxes.at(1));
      expect((gutterRect.top - codeRect.top).abs(), lessThan(0.5));
      expect((gutterRect.bottom - codeRect.bottom).abs(), lessThan(0.5));
    });

    testWidgets('Markdown bullet list highlights only the targeted bullet item', (tester) async {
      const md = '''## ADB Shell

- 已通过 adb 安装
- 封装脚本在 bin
- 不再使用 rish
- service.adb.tcp.port 非持久

## Next''';
      final workspace = MemoryWorkspace(files: {'AGENTS.md': md}, root: '/root/work');
      await tester.pumpWidget(
        _app(
          workspace: workspace,
          home: ArtifactPreviewPage(
            sessionId: 's1',
            artifact: const Artifact(path: '/root/work/AGENTS.md', origin: ArtifactOrigin.linked, turn: 1),
            initialLocation: const WorkspaceLinkLocation(startLine: 6),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final highlight = find.byType(LineHighlightBox);
      expect(highlight, findsOneWidget);
      expect(find.descendant(of: highlight, matching: find.textContaining('service.adb.tcp.port')), findsOneWidget);
      expect(find.descendant(of: highlight, matching: find.textContaining('不再使用 rish')), findsNothing);
    });
  });
}
