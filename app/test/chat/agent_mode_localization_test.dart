import 'package:dsh_app/l10n/gen/app_localizations_en.dart';
import 'package:dsh_app/l10n/gen/app_localizations_zh.dart';
import 'package:dsh_app/ui/chat/agent/agent_mode_sheet.dart';
import 'package:dsh_client/dsh_client.dart' show AgentOption;
import 'package:flutter_test/flutter_test.dart';

void main() {
  final zh = L10nZh();
  final en = L10nEn();

  group('agentModeLabel & agentModeSubtitle', () {
    test('acp:agy English backend labels and descriptions localize in zh', () {
      const options = [
        AgentOption(
          id: 'default',
          label: 'Default',
          description: 'Ask before edits and commands, per your permission settings.',
        ),
        AgentOption(
          id: 'accept-edits',
          label: 'Accept edits',
          description: 'Approve file edits in the workspace without asking.',
        ),
        AgentOption(
          id: 'auto',
          label: 'Auto',
          description: 'Approve edits and safe commands; ask before irreversible actions.',
        ),
        AgentOption(
          id: 'plan',
          label: 'Plan',
          description: 'Plan carefully before executing a task.',
        ),
        AgentOption(
          id: 'bypassPermissions',
          label: 'Bypass permissions',
          description: 'Allows every permission request without asking',
        ),
      ];

      expect(
        [for (final o in options) agentModeLabel(zh, 'acp:agy', o)],
        ['默认', '接受编辑', '自动', '计划模式', '跳过权限'],
      );
      expect(
        [for (final o in options) agentModeSubtitle(zh, 'acp:agy', o, phone: false)],
        [
          zh.agentControlModeAgyDefault,
          zh.agentControlModeAcceptEdits,
          zh.agentControlModeAgyAuto,
          zh.agentControlModePlan,
          zh.agentControlModeBypass,
        ],
      );
      expect(zh.agentControlModeAgyDefault, '改文件、跑命令前都先问你');
      expect(en.agentControlModeAgyDefault, 'Asks before editing files or running commands');
    });

    test('acp:dsh synthetic English options localize and show sandbox note before switching', () {
      const def = AgentOption(id: 'default', label: 'Default');
      const bypass = AgentOption(id: 'bypassPermissions', label: 'Bypass permissions');
      const explicitSynthetic = AgentOption(id: 'bypassPermissions', label: 'Bypass permissions', synthetic: true);

      expect(agentModeLabel(zh, 'acp:dsh', def), '默认');
      expect(agentModeSubtitle(zh, 'acp:dsh', def, phone: false), zh.agentControlModeDefault);
      expect(agentModeLabel(zh, 'acp:dsh', bypass), '跳过权限');
      expect(agentModeIsSyntheticBypass('acp:dsh', bypass), isTrue);
      expect(agentModeSubtitle(zh, 'acp:dsh', bypass, phone: false), zh.agentControlModeSyntheticNote);
      expect(agentModeIsSyntheticBypass('acp:custom-1', explicitSynthetic), isTrue);
      expect(agentModeSubtitle(zh, 'acp:custom-1', explicitSynthetic, phone: false), zh.agentControlModeSyntheticNote);
      expect(agentModeIsSyntheticBypass('acp:agy', bypass), isFalse);
      expect(agentModeSubtitle(zh, 'acp:agy', bypass, phone: false), zh.agentControlModeBypass);
      expect(
        agentModeSubtitle(zh, 'acp:custom-1', bypass, phone: false, syntheticBypass: true),
        zh.agentControlModeSyntheticNote,
      );

      expect(agentModeLabel(en, 'acp:dsh', def), 'Default');
      expect(agentModeLabel(en, 'acp:dsh', bypass), 'Bypass permissions');
      expect(agentModeSubtitle(en, 'acp:dsh', bypass, phone: false), en.agentControlModeSyntheticNote);
    });

    test('AgentOption preserves synthetic flag in JSON round-trip', () {
      final parsed = AgentOption.fromJson({'id': 'bypassPermissions', 'label': 'Bypass permissions', 'synthetic': true});
      expect(parsed.synthetic, isTrue);
      expect(parsed.toJson()['synthetic'], isTrue);

      final plain = AgentOption.fromJson({'id': 'default', 'label': 'Default'});
      expect(plain.synthetic, isFalse);
      expect(plain.toJson().containsKey('synthetic'), isFalse);
    });

    test('unknown custom ACP mode falls back to backend label and description', () {
      const custom = AgentOption(
        id: 'review-only',
        label: 'Review Only',
        description: 'Inspect code without modifying files.',
      );

      expect(agentModeLabel(zh, 'acp:custom-1', custom), 'Review Only');
      expect(
        agentModeSubtitle(zh, 'acp:custom-1', custom, phone: false),
        'Inspect code without modifying files.',
      );
    });

    test('codex phone auto keeps phone-specific no-sandbox warning', () {
      const auto = AgentOption(id: 'auto', label: 'Auto', description: 'Workspace write');
      expect(agentModeLabel(zh, 'codex', auto), '自动');
      expect(agentModeSubtitle(zh, 'codex', auto, phone: true), zh.agentControlModeCodexPhone);
      expect(agentModeSubtitle(zh, 'codex', auto, phone: false), zh.agentControlModeWorkspace);
    });

    test('default-choice and synthetic bypass notes use clear non-misleading copy', () {
      expect(zh.agentSettingsDefaultChoice, '跟随后端默认');
      expect(en.agentSettingsDefaultChoice, 'Follow backend default');
      expect(zh.agentSettingsDefaultsHint, contains('跟随后端启动默认'));
      expect(zh.agentControlModeSyntheticNote, contains('沙箱限制'));
      expect(en.agentControlModeSyntheticNote, contains('sandbox'));
    });
  });
}
