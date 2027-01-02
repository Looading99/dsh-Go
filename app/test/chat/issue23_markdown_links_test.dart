import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/artifacts.dart';
import 'package:dsh_app/state/workspace_state.dart';
import 'package:dsh_app/ui/chat/artifact_preview.dart';
import 'package:dsh_app/ui/chat/render/markdown_body.dart';
import 'package:dsh_app/ui/chat/render/markdown_image.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gpt_markdown/gpt_markdown.dart';

import '../files/support/memory_workspace.dart';

class _Routes extends NavigatorObserver {
  final pushed = <Route<dynamic>>[];

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    pushed.add(route);
  }
}

void main() {
  test('workspace destinations keep URL schemes out of file previews', () {
    for (final target in [
      '',
      ' ',
      '#section',
      '?download=1',
      '//example.com/file.js',
      'file://example.com/file.js',
      'file://user@localhost/file.js',
      'file://localhost:80/file.js',
      'https://example.com/file.js',
      'http://example.com',
      'mailto:user@example.com',
      'javascript:alert(1)',
      'intent://open',
      'dshgo://open',
      'data:text/plain,hello',
      'tel:123',
      'file%3A%2F%2F%252Froot',
      'bad%FFname.js',
    ]) {
      expect(MarkdownBody.workspaceLinkPath(target), isNull, reason: target);
    }
    expect(MarkdownBody.workspaceLinkPath('lesson01-demo.js'), 'lesson01-demo.js');
    expect(MarkdownBody.workspaceLinkPath('file:///root/work/demo.js#L4'), '/root/work/demo.js');
    expect(MarkdownBody.workspaceLinkPath('file://localhost/root/work/demo.js'), '/root/work/demo.js');
    expect(MarkdownBody.workspaceLinkPath('笔记/例子.js'), '笔记/例子.js');
    expect(MarkdownBody.workspaceLinkPath('out/a%20b.js'), 'out/a b.js');
    expect(MarkdownBody.workspaceLinkPath('out/a%23b.js'), 'out/a#b.js');
    expect(MarkdownBody.workspaceLinkPath('out/a%252Fb.js'), 'out/a%2Fb.js');
    expect(MarkdownBody.workspaceLinkPath('%252e%252e/a.js', baseDir: '/root/work'), '/root/work/%2e%2e/a.js');
    expect(MarkdownBody.workspaceLinkPath('file:///root/a%252Fb.js'), '/root/a%2Fb.js');
    expect(MarkdownBody.workspaceLinkPath('<out/a b.js>'), 'out/a b.js');
    expect(MarkdownBody.workspaceLinkPath('../code/a.js#L9', baseDir: '/root/docs'), '/root/code/a.js');
    expect(MarkdownBody.workspaceLinkPath('a.js?download=1#L9', baseDir: '/root/docs'), '/root/docs/a.js');
    expect(MarkdownBody.workspaceLinkPath('code/a.js', baseDir: 'docs'), 'docs/code/a.js');
    expect(MarkdownBody.workspaceLinkPath('../a.js', baseDir: 'docs/chapter'), 'docs/chapter/../a.js');
    expect(MarkdownBody.workspaceLinkPath('/root/a.js', baseDir: 'docs'), '/root/a.js');
  });

  test('workspace destinations strip line/column suffixes while keeping safety checks', () {
    for (final (target, expectedPath, expectedLocation) in [
      (
        '/root/work/lib/foo.dart:42',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        '/root/work/lib/foo.dart:42:10',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42, startColumn: 10),
      ),
      (
        '/root/work/lib/foo.dart:42-50',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42, endLine: 50),
      ),
      (
        '/root/work/lib/foo.dart:42–50',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42, endLine: 50),
      ),
      (
        '/root/work/lib/foo.dart:42:10-50:20',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42, startColumn: 10, endLine: 50, endColumn: 20),
      ),
      (
        '/root/work/lib/foo.dart:42-42',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42, endLine: 42),
      ),
      (
        '/root/work/lib/foo.dart:42:',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        '/root/work/lib/foo.dart:L42',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        '/root/work/lib/foo.dart:L42-L50',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42, endLine: 50),
      ),
      (
        'lib/foo.dart:42',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        './foo.dart:42',
        '/root/work/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        '../foo.dart:42:5',
        '/root/foo.dart',
        const WorkspaceLinkLocation(startLine: 42, startColumn: 5),
      ),
      (
        'foo.dart:42',
        '/root/work/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        'README.md:12-20',
        '/root/work/README.md',
        const WorkspaceLinkLocation(startLine: 12, endLine: 20),
      ),
      (
        'Makefile:5',
        '/root/work/Makefile',
        const WorkspaceLinkLocation(startLine: 5),
      ),
      (
        '.gitignore:3',
        '/root/work/.gitignore',
        const WorkspaceLinkLocation(startLine: 3),
      ),
      (
        '<my notes.md:12>',
        '/root/work/my notes.md',
        const WorkspaceLinkLocation(startLine: 12),
      ),
      (
        '<dir/a b.dart:42>',
        '/root/work/dir/a b.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        'dir/a%20b.dart:42:3',
        '/root/work/dir/a b.dart',
        const WorkspaceLinkLocation(startLine: 42, startColumn: 3),
      ),
      (
        'file:///root/work/lib/foo.dart:42',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        'file://localhost/root/work/lib/foo.dart:42:10',
        '/root/work/lib/foo.dart',
        const WorkspaceLinkLocation(startLine: 42, startColumn: 10),
      ),
      (
        'file:///C:/work/foo.dart:42',
        'C:/work/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        'C:/work/foo.dart:42',
        'C:/work/foo.dart',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        r'C:\work\foo.dart:42:10',
        r'C:\work\foo.dart',
        const WorkspaceLinkLocation(startLine: 42, startColumn: 10),
      ),
      (
        'src/foo.cs(42,10)',
        '/root/work/src/foo.cs',
        const WorkspaceLinkLocation(startLine: 42, startColumn: 10),
      ),
      (
        '<src/foo.cs(42, 10)>',
        '/root/work/src/foo.cs',
        const WorkspaceLinkLocation(startLine: 42, startColumn: 10),
      ),
      (
        'foo.cs(42)',
        '/root/work/foo.cs',
        const WorkspaceLinkLocation(startLine: 42),
      ),
      (
        './logs/14:54:42-debug#L12C3',
        '/root/work/logs/14:54:42-debug',
        const WorkspaceLinkLocation(startLine: 12, startColumn: 3),
      ),
      (
        'src/a.dart#L12–L20',
        '/root/work/src/a.dart',
        const WorkspaceLinkLocation(startLine: 12, endLine: 20),
      ),
      (
        'src/a.dart#L12,3-L20,9',
        '/root/work/src/a.dart',
        const WorkspaceLinkLocation(startLine: 12, startColumn: 3, endLine: 20, endColumn: 9),
      ),
      (
        'dir/literal%3A42',
        '/root/work/dir/literal:42',
        null,
      ),
      (
        'dir/2026-01-01T12:30:00',
        '/root/work/dir/2026-01-01T12:30:00',
        null,
      ),
      (
        'dir/report(1).pdf',
        '/root/work/dir/report(1).pdf',
        null,
      ),
      (
        'dir/foo.dart:50-42',
        '/root/work/dir/foo.dart:50-42',
        null,
      ),
    ]) {
      final resolved = resolveWorkspaceLinkTarget(target, baseDir: '/root/work');
      expect(resolved?.path, expectedPath, reason: target);
      expect(resolved?.location, expectedLocation, reason: target);
      expect(MarkdownBody.workspaceLinkPath(target, baseDir: '/root/work'), expectedPath, reason: target);
    }

    for (final blocked in [
      'tel:123',
      'sms:10086',
      'localhost:3000',
      '127.0.0.1:8080',
      'example.com:8080',
      'docs.python.org:443',
      'file://example.com/root/a.dart:42',
      'file://localhost:80/root/a.dart:42',
      'https://example.com/a.dart:42',
      'javascript:alert(1)',
    ]) {
      expect(MarkdownBody.workspaceLinkPath(blocked, baseDir: '/root/work'), isNull, reason: blocked);
    }
  });

  test('external URL allowlist remains unchanged', () {
    for (final target in ['https://example.com/a', 'http://example.com/a', 'mailto:a@example.com']) {
      expect(MarkdownBody.linkToOpen(target), Uri.parse(target));
    }
    for (final target in ['lesson.js', 'file:///root/a.js', 'intent://open', 'javascript:alert(1)', 'tel:123']) {
      expect(MarkdownBody.linkToOpen(target), isNull);
    }
  });

  testWidgets('cached callback reads the latest scope and routes to existing preview', (tester) async {
    final observer = _Routes();
    final theme = buildLightTheme();
    Widget app(String session, String baseDir) => MaterialApp(
      theme: theme,
      navigatorObservers: [observer],
      home: Scaffold(
        body: MarkdownImageScope(
          sessionId: session,
          baseDir: baseDir,
          child: MarkdownBody(text: '[file](lesson01-demo.js)', selectable: false),
        ),
      ),
    );
    await tester.pumpWidget(app('old-session', '/root/old'));
    final oldMarkdown = tester.widget<GptMarkdown>(find.byType(GptMarkdown));
    final cachedTap = oldMarkdown.onLinkTap!;
    final oldRich = tester
        .widgetList<RichText>(find.byWidgetPredicate((w) => w is RichText))
        .where((w) => w.text.toPlainText() == 'file')
        .toList();
    expect(oldRich, isNotEmpty);
    await tester.pumpWidget(app('new-session', '/root/new'));
    final newRich = tester
        .widgetList<RichText>(find.byWidgetPredicate((w) => w is RichText))
        .where((w) => w.text.toPlainText() == 'file')
        .toList();
    expect(
      identical(oldRich.single, newRich.single),
      isTrue,
      reason: 'The unchanged settled Markdown segment keeps its widget cache.',
    );
    final count = observer.pushed.length;
    cachedTap('lesson01-demo.js', 'file');
    expect(observer.pushed.length, count + 1);
    final route = observer.pushed.last as MaterialPageRoute<void>;
    final page = route.builder(tester.element(find.byType(MarkdownBody))) as ArtifactPreviewPage;
    expect(page.sessionId, 'new-session');
    expect(page.artifact.path, '/root/new/lesson01-demo.js');
    // Unmount before the preview builds: this checks dispatch without engine,
    // file bytes, platform channels, bundled fonts, or screenshot assertions.
    await tester.pumpWidget(const SizedBox.shrink());
    cachedTap('lesson01-demo.js', 'file');
    expect(tester.takeException(), isNull);
  });

  testWidgets('unscoped Markdown does not borrow another conversation', (tester) async {
    final observer = _Routes();
    await tester.pumpWidget(
      MaterialApp(
        theme: buildLightTheme(),
        navigatorObservers: [observer],
        home: const Scaffold(body: MarkdownBody(text: '[file](a.js)', selectable: false)),
      ),
    );
    final count = observer.pushed.length;
    tester.widget<GptMarkdown>(find.byType(GptMarkdown)).onLinkTap!('a.js', 'file');
    expect(observer.pushed.length, count);
    expect(tester.takeException(), isNull);
  });

  test('a bare domain reads as a website; a file name stays a file', () {
    for (final (target, site) in [
      ('example.com', 'https://example.com'),
      ('www.example.com/docs?a=1#top', 'https://www.example.com/docs?a=1#top'),
      ('docs.python.org/3/library/os.html', 'https://docs.python.org/3/library/os.html'),
      ('github.io', 'https://github.io'),
      ('deepseek.cn', 'https://deepseek.cn'),
      ('<example.org>', 'https://example.org'),
    ]) {
      expect(MarkdownBody.bareDomainLink(target), Uri.parse(site), reason: target);
    }
    for (final target in [
      'notes.md',
      'main.py',
      'lib.rs',
      'build.sh',
      'app.js',
      'index.ts',
      'archive.zip',
      'clip.mov',
      'next.config',
      'README',
      'src/app.js',
      './example.com',
      '/root/example.com',
      '../example.com',
      'lesson01-demo.js',
      'v1.0',
      '1.2.3',
      'https://example.com',
      'file:///root/a.com',
      'mailto:a@example.com',
      '//example.com',
      'exa mple.com',
      '笔记.com',
      '',
    ]) {
      expect(MarkdownBody.bareDomainLink(target), isNull, reason: target);
    }
  });

  Widget scoped(_Routes observer, MemoryWorkspace workspace, String text) => ProviderScope(
    overrides: [workspaceSourceProvider.overrideWith((ref, id) => workspace)],
    child: MaterialApp(
      theme: buildLightTheme(),
      navigatorObservers: [observer],
      home: Scaffold(
        body: MarkdownImageScope(
          sessionId: 's1',
          baseDir: '/root/work',
          child: MarkdownBody(text: text, selectable: false),
        ),
      ),
    ),
  );

  void tap(WidgetTester tester, String url) => tester.widget<GptMarkdown>(find.byType(GptMarkdown)).onLinkTap!(url, '');

  testWidgets('a bare domain with no such file asks to open the site', (tester) async {
    final observer = _Routes();
    final workspace = MemoryWorkspace();
    await tester.pumpWidget(scoped(observer, workspace, '[官网](example.com)'));
    final count = observer.pushed.length;
    tap(tester, 'example.com');
    await tester.pumpAndSettle();
    expect(workspace.calls, ['stat example.com']);
    expect(find.text('在浏览器打开 example.com？'), findsOneWidget);
    // The browser prompt only: no 「文件不存在」 preview behind it.
    expect(observer.pushed.skip(count).whereType<PageRoute<dynamic>>(), isEmpty);
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(find.text('在浏览器打开 example.com？'), findsNothing);
  });

  testWidgets('a bare domain that is a workspace file opens the file', (tester) async {
    final observer = _Routes();
    final workspace = MemoryWorkspace(files: {'example.com': 'not a website'});
    await tester.pumpWidget(scoped(observer, workspace, '[file](example.com)'));
    final count = observer.pushed.length;
    tap(tester, 'example.com');
    await tester.pump();
    await tester.pump();
    expect(find.text('在浏览器打开 example.com？'), findsNothing);
    expect(observer.pushed.length, count + 1);
    final route = observer.pushed.last as MaterialPageRoute<void>;
    final page = route.builder(tester.element(find.byType(MarkdownBody))) as ArtifactPreviewPage;
    expect(page.artifact.path, '/root/work/example.com');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a file name keeps the preview without asking the Host first', (tester) async {
    final observer = _Routes();
    final workspace = MemoryWorkspace();
    await tester.pumpWidget(scoped(observer, workspace, '[notes](notes.md)'));
    final count = observer.pushed.length;
    tap(tester, 'notes.md');
    expect(observer.pushed.length, count + 1);
    expect(workspace.calls, isEmpty);
    final route = observer.pushed.last as MaterialPageRoute<void>;
    final page = route.builder(tester.element(find.byType(MarkdownBody))) as ArtifactPreviewPage;
    expect(page.artifact.path, '/root/work/notes.md');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a bare domain outside any conversation still asks to open the site', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildLightTheme(),
        home: const Scaffold(body: MarkdownBody(text: '[官网](example.com)', selectable: false)),
      ),
    );
    tap(tester, 'example.com');
    await tester.pumpAndSettle();
    expect(find.text('在浏览器打开 example.com？'), findsOneWidget);
  });

  testWidgets('tapping a file link with :line suffix previews the actual workspace file', (tester) async {
    final workspace = MemoryWorkspace(
      files: {'lib/foo.dart': 'final a = 1;\nfinal b = 2;\n'},
      root: '/root/work',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [workspaceSourceProvider.overrideWith((ref, id) => workspace)],
        child: MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: L10n.localizationsDelegates,
          supportedLocales: L10n.supportedLocales,
          theme: buildLightTheme(),
          home: const Scaffold(
            body: MarkdownImageScope(
              sessionId: 's1',
              baseDir: '/root/work',
              child: MarkdownBody(
                text: '[foo.dart](/root/work/lib/foo.dart:2)',
                selectable: false,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    tap(tester, '/root/work/lib/foo.dart:2');
    await tester.pumpAndSettle();
    expect(find.byType(ArtifactPreviewPage), findsOneWidget);
    expect(find.text('文件已经不在了'), findsNothing);
    expect(workspace.calls, contains('read lib/foo.dart'));
    expect(find.text('foo.dart'), findsWidgets);
  });
}
