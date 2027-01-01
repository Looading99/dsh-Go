// Agent 设置: one external agent on the active Host. How it signs in, what new
// chats with it start with, what its open conversation has loaded, and its
// version.
//
// ```
//   [✳]  Claude Agent                              [用它聊天]
//        ● 可用 · 2.0.30
//     账号与登录
//   ╭ ◯ 登录                              已用账号登录 ● ╮
//   ╰────────────────────────────────────────────────────╯
//     新对话默认值
//   ╭ ▣ 模型                                   默认 › ╮
//   │ ◌ 思考深度                                 高 › │
//   ╰ ⛨ 权限模式                             计划模式 › ╯
//     扩展与指令                    (agent_inventory_pages.dart)
//   ╭ ⧉ MCP 服务器                             3 个 › ╮
//   │ ✦ 技能与子代理                             5 个 › │
//   ╰ ▤ 指令文件                                1 个 › ╯
//   ╭ ⓘ 版本                                 2.0.30 ╮
//   ╰────────────────────────────────────────────────────╯
// ```

import 'dart:async';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../feel/feel.dart';
import '../../l10n/l10n.dart';
import '../../state/agent_backend_state.dart';
import '../../state/agent_settings_state.dart';
import '../../state/hosts_state.dart';
import '../bots/bots_page.dart' show BotTag;
import '../chat/agent/agent_mark.dart';
import '../chat/agent/agent_mode_sheet.dart' show agentModeSubtitle;
import '../chat/agent/agent_model_sheet.dart' show agentShortModel;
import '../chat/model_sheet.dart' show effortLabel;
import '../common/app_dialog.dart';
import '../common/list_page_row.dart';
import '../common/page_hero.dart';
import '../common/risk_notice.dart';
import '../common/status_chip.dart';
import '../common/think_glyph.dart';
import '../features/feature_widgets.dart';
import '../features/schedule_editor/schedule_pickers.dart';
import '../plugins/plugin_widgets.dart' show PluginCommandBox;
import '../providers/provider_widgets.dart' show ProviderDot;
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import '../theme/theme.dart';
import 'agent_custom_page.dart';
import 'agent_inventory_pages.dart';
import 'agent_scan_widgets.dart';

/// The host sheet's dot and word for [backend].
(StatusTone, String) agentBackendStatus(L10n l10n, AgentBackendInfo backend) {
  if (backend.isChecking) return (StatusTone.busy, l10n.agentBackendChecking);
  if (backend.stale) return (StatusTone.warn, l10n.agentBackendStale);
  if (backend.isBroken) return (StatusTone.error, l10n.agentBackendBroken);
  if (backend.isNeedsComponent) return (StatusTone.warn, l10n.agentBackendNeedsComponent);
  if (!backend.installed) return (StatusTone.idle, l10n.agentBackendNotInstalled);
  if (backend.signInMissing) return (StatusTone.warn, l10n.agentBackendNeedsLogin);
  return (StatusTone.ok, l10n.agentBackendReady);
}

/// What detection found of the account [backend] runs on: signed in, still
/// missing, or only known once a chat asks (most ACP agents).
({String text, StatusTone tone}) agentAuthStatus(L10n l10n, AgentBackendInfo backend) => switch (backend.auth) {
  'ok' => (text: l10n.agentSignInAccount, tone: StatusTone.ok),
  'missing' => (text: l10n.agentSignInMissing, tone: StatusTone.warn),
  _ => (text: l10n.agentSignInUnknown, tone: StatusTone.idle),
};

// ACP can supply a labelled npm command plus a separate sign-in instruction.
// Older Hosts send a bare command, which needs no parsing.
final _labelledInstall = RegExp(r'^Install [^:\r\n]+: *(npm (?:i|install) [^\r\n]+?)(?:\. (Run .+))?$');

List<Widget> _installHint(String hint) {
  final text = hint.trim();
  final match = _labelledInstall.firstMatch(text);
  if (match == null && text.startsWith('Install ')) return [FeatureNote(text)];
  return [
    Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: PluginCommandBox(command: match?[1] ?? text),
    ),
    if (match?[2] case final note?) FeatureNote(note),
  ];
}

class AgentSettingsPage extends ConsumerStatefulWidget {
  const AgentSettingsPage({super.key, required this.backendId});

  static Route<void> route(String backendId) =>
      MaterialPageRoute<void>(builder: (_) => AgentSettingsPage(backendId: backendId));

  final String backendId;

  @override
  ConsumerState<AgentSettingsPage> createState() => _AgentSettingsPageState();
}

class _AgentSettingsPageState extends ConsumerState<AgentSettingsPage> {
  String get _id => widget.backendId;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) unawaited(ref.read(agentBackendsScanProvider.notifier).maybeRefresh());
    });
  }

  /// Chats run on this agent from now on; back to the conversation. A missing
  /// sign-in is done on the host or in the chat, so it only adds a hint here.
  Future<void> _use(BuildContext context, AgentBackendInfo backend) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    final hint = backend.signInMissing ? context.l10n.agentBackendLoginHint(backend.label) : null;
    Feel.tick();
    await ref.read(agentBackendChoiceProvider.notifier).select(_id);
    if (hint != null && mounted) {
      messenger?.showSnackBar(SnackBar(content: Text(hint)));
    }
    if (navigator.mounted) navigator.popUntil((route) => route.isFirst);
  }

  bool _removing = false;

  ({String title, String message}) _removalText(L10n l10n, AgentBackendInfo backend) => switch (backend.id) {
    'claude' => (title: l10n.agentRemoveSdk, message: l10n.agentRemoveSdkConfirm),
    'acp:agy' => (title: l10n.agentRemoveAgy, message: l10n.agentRemoveAgyConfirm),
    _ => (title: l10n.agentRemoveNpm(backend.label), message: l10n.agentRemoveNpmConfirm),
  };

  Future<void> _confirmRemove(AgentBackendInfo backend) async {
    final connection = ref.read(agentBackendsConnectionProvider);
    if (connection == null) return;
    final l10n = context.l10n;
    final removal = _removalText(l10n, backend);
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(removal.title),
        content: Text(removal.message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.pop(dialog, true), child: Text(l10n.agentRemoveComponent)),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    // The Host or chosen CLI may have changed under the dialog.
    if (!identical(connection, ref.read(agentBackendsConnectionProvider)) ||
        !_currentProbe(ref.read(agentBackendsScanProvider), backend)) {
      return;
    }
    setState(() => _removing = true);
    final channel = connection.client.openAgentChannel();
    try {
      await channel.removeComponent(backend.id);
    } catch (error) {
      if (mounted && identical(connection, ref.read(agentBackendsConnectionProvider))) {
        final reason = error is DshRemoteException && error.code == 'agent-backends/busy'
            ? l10n.agentComponentBusy
            : agentDetectErrorReason(l10n, error);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(reason)));
      }
    } finally {
      unawaited(channel.dispose());
      if (mounted) {
        setState(() => _removing = false);
        if (identical(connection, ref.read(agentBackendsConnectionProvider))) {
          ref.read(agentBackendsRefreshProvider.notifier).refresh();
        }
      }
    }
  }

  bool _currentProbe(AgentBackendsScanState scan, AgentBackendInfo backend) =>
      !scan.fromCache && !scan.isRescanning && scan.error == null && scan.snapshot?.backends.contains(backend) == true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = DshColors.of(context);
    void push(Route<void> route) => unawaited(Navigator.of(context).push(route));
    final connection = ref.watch(agentBackendsConnectionProvider);
    final snapshot = ref.watch(agentBackendsProvider);
    final backend = snapshot.value?.backends.where((b) => b.id == _id).firstOrNull;
    if (backend == null) {
      return AppPage.list(
        title: l10n.agentSettingsTitle,
        actions: [if (connection != null) const AgentRescanAction(buttonKey: ValueKey('agent-settings-rescan'))],
        children: [
          if (connection == null)
            const FeatureOffline()
          else if (snapshot.isLoading)
            const FeatureLoading()
          else if (snapshot.hasError) ...[
            FeatureMessage(
              icon: AppIcons.error,
              title: l10n.agentBackendDetectFailed,
              body: agentDetectErrorReason(l10n, snapshot.error!),
              action: (l10n.commonRetry, () => unawaited(ref.read(agentBackendsScanProvider.notifier).rescan())),
            ),
            ListPageCard(
              key: const ValueKey('agent-settings-manual-fallback-card'),
              children: [
                if (!_id.startsWith('acp:custom-'))
                  ListPageRow(
                    key: const ValueKey('agent-settings-error-manual-path'),
                    icon: AppIcons.enterPath,
                    title: l10n.agentScanCustomPath,
                    subtitle: l10n.agentScanManualConfigHint,
                    onTap: () => unawaited(showManualAgentPathSheet(context, ref, initialBackendId: _id)),
                  ),
                ListPageRow(
                  key: const ValueKey('agent-settings-error-custom-agent'),
                  icon: AppIcons.configure,
                  title: l10n.agentCustomTitle,
                  subtitle: l10n.agentCustomEntryHint,
                  onTap: () => push(AgentCustomAgentsPage.route()),
                ),
              ],
            ),
          ]
          else
            FeatureMessage(
              icon: AppIcons.unsupported,
              title: snapshot.value == null ? l10n.agentSettingsUnavailable : l10n.agentSettingsGone,
            ),
        ],
      );
    }

    final signIn = agentAuthStatus(l10n, backend);
    final (tone, state) = agentBackendStatus(l10n, backend);
    final current = ref.watch(agentBackendChoiceProvider) == _id;
    final allowOverride = !_id.startsWith('acp:custom-');
    final source = agentSourceLabel(l10n, backend.source);
    final isStale = backend.stale;
    final showBrokenCard = backend.isBroken && !isStale;
    final problem = showBrokenCard ? AgentCliProblem.detect(_id, backend.diagnostic ?? backend.hint) : null;
    const gap = SizedBox(height: 24);

    return AppPage(
      title: backend.label,
      actions: const [AgentRescanAction(buttonKey: ValueKey('agent-settings-rescan'))],
      hero: PageHero(
        leading: AgentMark(id: _id, label: backend.label, size: 56),
        title: backend.label,
        subtitle: Row(
          children: [
            if (backend.isChecking) const AgentRowSpinner() else ProviderDot(tone),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                [
                  state,
                  ?backend.version,
                  if (source != null && source != 'PATH') source,
                  if (backend.offPath) l10n.agentScanOffPathTag,
                  if (backend.acp) l10n.agentBackendAcp,
                ].join(' · '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        trailing: !backend.installed || backend.isChecking || showBrokenCard
            ? null
            : current
            ? BotTag(l10n.agentsInUse)
            : FilledButton.tonal(
                style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
                onPressed: () => unawaited(_use(context, backend)),
                child: Text(l10n.agentsUse),
              ),
      ),
      slivers: [
        SliverList.list(
          children: [
            if (showBrokenCard) ...[
              ListPageCard(
                children: [
                  ListPageRow(
                    key: const ValueKey('agent-broken-diagnostic'),
                    icon: AppIcons.error,
                    iconColor: colors.danger,
                    title: l10n.agentBackendBroken,
                    subtitle: backend.diagnostic ?? backend.hint ?? l10n.agentScanBrokenFallback,
                    subtitleColor: colors.danger,
                    subtitleMaxLines: 4,
                    trailing: TextButton(
                      onPressed: () => unawaited(ref.read(agentBackendsScanProvider.notifier).rescan()),
                      child: Text(l10n.commonRetry),
                    ),
                    chevron: false,
                  ),
                ],
              ),
              if (problem != null) FeatureNote(problem.hint(l10n)),
              gap,
            ],
            if (!backend.installed) ...[
              // Nothing else applies until it is on the Host.
              if (isStale) ...[
                FeatureNote(backend.diagnostic ?? l10n.agentSettingsUpdateHint),
                if (backend.hint case final hint? when hint.isNotEmpty) ..._installHint(hint),
              ] else if (!showBrokenCard && !backend.isChecking) ...[
                FeatureNote(l10n.agentBackendHowToInstall(backend.label)),
                if (backend.hint case final hint? when hint.isNotEmpty) ..._installHint(hint),
              ],
              gap,
              AgentCliDetailsSection(backend: backend, allowOverride: allowOverride),
            ] else ...[
              ListPageCard(
                title: l10n.agentSettingsSignInGroup,
                children: [
                  ListPageRow(
                    icon: AppIcons.account,
                    title: l10n.agentSettingsSignIn,
                    subtitle: signIn.text,
                    trailing: ProviderDot(signIn.tone),
                    chevron: false,
                  ),
                ],
              ),
              gap,
              _NewChatDefaults(backendId: _id, label: backend.label),
              AgentInventoryCard(backendId: _id),
              ListPageCard(
                children: [
                  ListPageRow(icon: AppIcons.info, title: l10n.commonVersion, value: backend.version ?? '—'),
                ],
              ),
              gap,
              AgentCliDetailsSection(backend: backend, allowOverride: allowOverride),
            ],
            if (backend.canRemoveComponent && _currentProbe(ref.watch(agentBackendsScanProvider), backend)) ...[
              gap,
              ListPageCard(
                children: [
                  ListPageRow(
                    key: const ValueKey('agent-remove-component'),
                    icon: AppIcons.delete,
                    title: _removalText(l10n, backend).title,
                    trailing: _removing ? const AgentRowSpinner() : null,
                    chevron: false,
                    onTap: _removing ? null : () => unawaited(_confirmRemove(backend)),
                  ),
                ],
              ),
            ],
            if (_id.startsWith('acp:custom-')) ...[
              gap,
              ListPageCard(
                children: [
                  ListPageRow(
                    icon: AppIcons.configure,
                    title: l10n.agentCustomTitle,
                    subtitle: l10n.agentCustomEntryHint,
                    onTap: () => push(AgentCustomAgentsPage.route()),
                  ),
                ],
              ),
            ],
          ],
        ),
      ],
    );
  }
}

/// 新对话默认值: the model, thinking depth and permission mode a new chat
/// with this agent starts on, picked from what its last session offered.
/// Left out once a session has shown the agent offers none of them.
class _NewChatDefaults extends ConsumerWidget {
  const _NewChatDefaults({required this.backendId, required this.label});

  final String backendId;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final defaults = ref.watch(agentChatDefaultsProvider(backendId));
    final phone = ref.watch(activeHostProvider).isLocal;
    final controller = ref.read(agentChatDefaultsProvider(backendId).notifier);
    if (defaults.learned && defaults.models.isEmpty && defaults.modes.isEmpty && defaults.efforts.isEmpty) {
      return const SizedBox.shrink();
    }

    // The choice sheet: 「默认」 first ('' stands for it; null is a dismissed sheet).
    Future<void> pick({
      required String title,
      required List<AgentOption> options,
      required String? current,
      required String Function(AgentOption option) labelOf,
      String? Function(AgentOption option)? subtitleOf,
      required FutureOr<void> Function(String? picked) onPicked,
    }) async {
      final picked = await showChoiceSheet<String>(
        context,
        title: title,
        selected: current ?? '',
        choices: [
          Choice('', l10n.commonDefault, subtitle: l10n.agentSettingsDefaultChoice(label)),
          for (final option in options)
            Choice(
              option.id,
              labelOf(option),
              subtitle: subtitleOf != null
                  ? subtitleOf(option)
                  : switch (option.description) {
                      final description? when description.isNotEmpty => description,
                      _ => null,
                    },
            ),
        ],
      );
      if (picked == null || picked == (current ?? '') || !context.mounted) return;
      Feel.tick();
      await onPicked(picked.isEmpty ? null : picked);
    }

    String valueOf(String? id, List<AgentOption> options, String Function(String id, String? label) name) =>
        id == null ? l10n.commonDefault : name(id, options.where((o) => o.id == id).firstOrNull?.label);

    final iconColor = Theme.of(context).colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListPageCard(
            title: l10n.agentSettingsDefaults,
            children: [
              if (!defaults.learned)
                ListPageRow(
                  icon: AppIcons.model,
                  iconColor: DshColors.of(context).textTertiary,
                  title: defaults.modes.isEmpty
                      ? l10n.agentSettingsDefaultsUnknown
                      : l10n.agentSettingsDefaultsUnknownModels,
                  subtitle: l10n.agentSettingsDefaultsLater,
                ),
              if (defaults.models.isNotEmpty)
                ListPageRow(
                  icon: AppIcons.model,
                  title: l10n.agentControlModel,
                  value: valueOf(defaults.model, defaults.models, (id, name) => name ?? agentShortModel(id) ?? id),
                  onTap: () => pick(
                    title: l10n.agentControlModel,
                    options: defaults.models,
                    current: defaults.model,
                    labelOf: (o) => o.label,
                    onPicked: (model) => unawaited(controller.pick(model: model)),
                  ),
                ),
              if (defaults.efforts.isNotEmpty)
                ListPageRow(
                  leading: ThinkGlyph(size: 20, color: iconColor),
                  title: l10n.engineFieldReasoningEffort,
                  value: valueOf(defaults.effort, defaults.efforts, effortLabel),
                  onTap: () => pick(
                    title: l10n.engineFieldReasoningEffort,
                    options: defaults.efforts,
                    current: defaults.effort,
                    labelOf: (o) => effortLabel(o.id, o.label),
                    onPicked: (effort) => unawaited(controller.pick(effort: effort)),
                  ),
                ),
              if (defaults.modes.isNotEmpty)
                ListPageRow(
                  icon: AppIcons.permissions,
                  title: l10n.agentControlMode,
                  value: valueOf(defaults.mode, defaults.modes, (id, name) => name ?? id),
                  onTap: () => unawaited(
                    pick(
                      title: l10n.agentControlMode,
                      options: defaults.modes,
                      current: defaults.mode,
                      labelOf: (o) => o.label,
                      subtitleOf: (o) => agentModeSubtitle(l10n, backendId, o, phone: phone),
                      onPicked: (mode) async {
                        if (agentModeIsBypass(mode) && !await confirmRisk(context, RiskNotices.fullAccess)) return;
                        await controller.pick(mode: mode);
                      },
                    ),
                  ),
                ),
            ],
          ),
          FeatureNote(l10n.agentSettingsDefaultsHint(label)),
        ],
      ),
    );
  }
}
