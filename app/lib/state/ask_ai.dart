// 「问 AI」: a question about the app, put in a new conversation's composer
// (not sent) so the agent answers it from the bundled short guide
// (app/assets/skills/dsh-go-guide). The UI side — closing the pages and
// handing the request to the chat — is ui/common/ask_ai.dart.
//
// How the guide reaches the agent:
//
//   a host that takes files (SSH)   the question, plus the bundled guide in
//                                   the app's language as a Markdown attachment
//   one that doesn't (DSH Remote)   the question alone, and a line above the
//                                   composer saying the answer may be off

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import '../ui_config/ui_skill.dart' show guideSkillName;
import 'attachments.dart';
import 'compose_inbox.dart';
import 'ui_mode_state.dart';

/// What a 「问 AI」 entry asks. Each has one question; entries exist only
/// where the guide covers the topic.
enum AskAiTopic {
  /// 设置 › 关于 › 使用帮助.
  overview,

  /// 手机操控's page and the disclosure before it is turned on.
  phoneControl,

  /// 确认方式 › 始终免确认.
  phoneAlways,

  /// 应用名单: letting DSH into a banking app, or skipping its step checks.
  appRules,

  /// 自动执行命令 and the 完全权限 preset.
  fullAccess,

  /// 访问手机文件.
  phoneFiles,

  /// The approval card's 本对话都允许.
  allowForChat,

  /// 插件's page.
  plugins,

  /// 远程主机's page.
  remote;

  String get question => switch (this) {
    overview => appL10n.askAiQuestionOverview,
    phoneControl => appL10n.askAiQuestionPhoneControl,
    phoneAlways => appL10n.askAiQuestionPhoneAlways,
    appRules => appL10n.askAiQuestionAppRules,
    fullAccess => appL10n.askAiQuestionFullAccess,
    phoneFiles => appL10n.askAiQuestionPhoneFiles,
    allowForChat => appL10n.askAiQuestionAllowForChat,
    plugins => appL10n.askAiQuestionPlugins,
    remote => appL10n.askAiQuestionRemote,
  };
}

/// How the guide gets to the host's agent.
enum GuideRoute {
  /// The host takes files: the guide rides along as a Markdown attachment.
  attachment,

  /// No files: the question alone, with a note.
  none,
}

/// [GuideRoute] for the active host.
GuideRoute guideRouteFor({required bool filesAllowed}) => filesAllowed ? GuideRoute.attachment : GuideRoute.none;

/// Reads a bundled asset as text (tests swap in a map).
typedef GuidePageReader = Future<String> Function(String asset);

final guidePageReaderProvider = Provider<GuidePageReader>((ref) => rootBundle.loadString);

/// The bundled short guide in the reader's language.
String guideAsset({required bool english}) => 'assets/skills/$guideSkillName/${english ? 'en' : 'zh'}.md';

/// The attachment's name in the composer: dsh-go-guide-en.md.
String guideAttachmentName({required bool english}) => '$guideSkillName-${english ? 'en' : 'zh'}.md';

/// The composer fill for [topic] over [route]. A guide that can't be read
/// falls back to the question alone, with the note.
Future<ComposeRequest> askAiRequest(
  AskAiTopic topic, {
  required GuideRoute route,
  required GuidePageReader read,
  bool? english,
}) => askAiQuestionRequest(topic.question, route: route, read: read, english: english);

/// [askAiRequest] for any [question].
Future<ComposeRequest> askAiQuestionRequest(
  String question, {
  required GuideRoute route,
  required GuidePageReader read,
  bool? english,
}) async {
  final fallback = ComposeRequest(text: appL10n.askAiAboutApp(question), note: appL10n.askAiNoGuide);
  if (route == GuideRoute.none) return fallback;
  final useEnglish = english ?? AppLocale.usesEnglishFallback;
  final String guide;
  try {
    guide = await read(guideAsset(english: useEnglish));
  } catch (_) {
    return fallback;
  }
  final file = DraftAttachment.sniff(guideAttachmentName(english: useEnglish), Uint8List.fromList(utf8.encode(guide)));
  return ComposeRequest(text: appL10n.askAiWithGuide(question), attachments: [file]);
}

/// Whether 「问 AI」 entries show: not in 网页模式, where the home is the web
/// page and the native composer isn't there to take the question.
final askAiAvailableProvider = Provider<bool>((ref) => !ref.watch(uiModeProvider.select((s) => s.web)));
