import 'dart:io';

import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/ask_ai.dart';
import 'package:flutter_test/flutter_test.dart';

const guideDir = 'assets/skills/dsh-go-guide';

void main() {
  tearDown(() => AppLocale.use(AppLocale.zhCN));

  test('guide asset and attachment names follow the language', () {
    expect(guideAsset(english: false), 'assets/skills/dsh-go-guide/zh.md');
    expect(guideAsset(english: true), 'assets/skills/dsh-go-guide/en.md');
    expect(guideAttachmentName(english: false), 'dsh-go-guide-zh.md');
    expect(guideAttachmentName(english: true), 'dsh-go-guide-en.md');
    expect(guideRouteFor(filesAllowed: true), GuideRoute.attachment);
    expect(guideRouteFor(filesAllowed: false), GuideRoute.none);
  });

  test('attaches the guide in the asked language', () async {
    final requested = <String>[];
    final request = await askAiQuestionRequest(
      '最近入口在哪？',
      route: GuideRoute.attachment,
      read: (asset) async {
        requested.add(asset);
        return '# guide body';
      },
      english: true,
    );
    expect(requested, ['assets/skills/dsh-go-guide/en.md']);
    expect(request.text, contains('最近入口在哪？'));
    expect(request.text, contains('请按附件里的使用说明回答。'));
    expect(request.attachments.single.name, 'dsh-go-guide-en.md');
    expect(request.note, isNull);
  });

  test('attachment uses the app language when english is omitted', () async {
    AppLocale.use(AppLocale.en);
    final request = await askAiRequest(
      AskAiTopic.remote,
      route: GuideRoute.attachment,
      read: (asset) async {
        expect(asset, 'assets/skills/dsh-go-guide/en.md');
        return 'body';
      },
    );
    expect(request.attachments.single.name, 'dsh-go-guide-en.md');
    expect(request.text, contains(AskAiTopic.remote.question));
  });

  test('missing guide or no file support asks the question alone with a note', () async {
    final missing = await askAiQuestionRequest(
      '问题',
      route: GuideRoute.attachment,
      read: (asset) async => throw StateError('missing'),
    );
    expect(missing.attachments, isEmpty);
    expect(missing.text, contains('问题'));
    expect(missing.note, isNotNull);

    final none = await askAiRequest(AskAiTopic.overview, route: GuideRoute.none, read: (asset) async => 'body');
    expect(none.attachments, isEmpty);
    expect(none.note, isNotNull);
  });

  test('bundled guide is concise and only covers the current Android app', () {
    for (final name in ['SKILL.md', 'zh.md', 'en.md']) {
      final text = File('$guideDir/$name').readAsStringSync();
      expect(text, isNotEmpty);
      for (final stale in [
        'PRoot',
        'proot',
        'Ubuntu',
        'rootfs',
        '本机引擎',
        '安全模式',
        '门廊',
        '鲸屿',
        '酒馆',
        '宠物',
        '语音通话',
        '语音输入',
        '语音朗读',
        '生图',
        '生视频',
        '创意工坊',
        '建议卡',
      ]) {
        expect(text.contains(stale), isFalse, reason: '$name still mentions $stale');
      }
    }
    expect(Directory('assets/skills/dsh-go-support').existsSync(), isFalse);
    expect(File('$guideDir/manifest.json').existsSync(), isTrue);
  });
}
