// An external agent's permission mode: the capsule above the composer (beside
// the run strip while a turn runs) and the sheet it opens, DSH's 「本对话的权限」.
//
// ```
//                    ───
//   权限模式                               (×)
//   ╭──────────────────────────────────╮
//   │ 默认                           ✓ │
//   │ 改文件、跑命令前都先问你            │
//   │ 计划模式                          │
//   │ 只读，先拿出方案，你同意后再动手      │
//   │ 跳过权限确认                     ⚠ │
//   ╰──────────────────────────────────╯
//          新对话默认：默认
//          设为新对话默认 ›
// ```

import 'dart:async';

import 'package:dsh_client/dsh_client.dart' show AgentOption;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../feel/feel.dart';
import '../../../l10n/l10n.dart';
import '../../../state/agent_backend_state.dart';
import '../../../state/agent_settings_state.dart';
import '../../../state/hosts_state.dart';
import '../../common/app_sheet.dart';
import '../../common/fluid_bits.dart';
import '../../common/list_page_row.dart';
import '../../common/risk_notice.dart';
import '../../common/sheet_title_bar.dart';
import '../../common/smooth_size.dart';
import '../../theme/app_icons.dart';
import '../../theme/theme.dart';
import '../widgets/permission_pill.dart' show StripRiskChip;

/// The modes that skip approvals: DSH's 「完全权限」 tone, asked before.
bool agentModeRisky(String mode) => agentModeIsBypass(mode);

/// The safe default mode for [backendId] among [modes], used as fallback display
/// and when tapping quick-reset on a bypass capsule.
String agentSafeDefaultMode(String backendId, [List<AgentOption> modes = const []]) {
  final preferred = backendId == 'codex' ? 'auto' : 'default';
  if (modes.any((o) => o.id == preferred)) return preferred;
  final nonBypass = modes.where((o) => !agentModeIsBypass(o.id)).firstOrNull;
  return nonBypass?.id ?? preferred;
}

/// Resolves the currently displayed mode option for [view], falling back to the
/// backend's default option so the permission entry stays visible on new chats.
AgentOption? agentActiveModeOption(AgentChatView view) {
  final modes = view.capabilities.modes;
  if (modes.isEmpty && view.mode == null) return null;
  final target = view.mode ?? agentSafeDefaultMode(view.backendId, modes);
  return modes.where((o) => o.id == target).firstOrNull ?? AgentOption(id: target, label: target);
}

/// Localized display title for a known permission mode [option] on [backend],
/// falling back to the backend's own label for custom or unknown modes.
String agentModeLabel(L10n l10n, String backend, AgentOption option) =>
    agentModeLabelFor(l10n, backend, option.id, option.label);

/// Localized display title for permission mode [id] on [backend], falling back
/// to [fallback] (the backend's own label) or [id].
String agentModeLabelFor(L10n l10n, String backend, String id, [String? fallback]) {
  final known = switch ((backend, id)) {
    (_, 'default') => l10n.commonDefault,
    (_, 'acceptEdits' || 'accept-edits') => l10n.agentModeAcceptEdits,
    (_, 'plan') => l10n.agentModePlan,
    (_, 'auto') => l10n.agentModeAuto,
    (_, 'dontAsk') => l10n.agentModeDontAsk,
    (_, 'bypassPermissions') => l10n.agentModeBypass,
    (_, 'read-only') => l10n.agentModeReadOnly,
    (_, 'full-access' || 'danger-full-access') => l10n.agentModeFullAccess,
    ('codex', 'custom') => l10n.agentModeCustom,
    _ => null,
  };
  if (known != null) return known;
  final trimmed = fallback?.trim();
  return (trimmed != null && trimmed.isNotEmpty) ? trimmed : id;
}

/// What a mode does, for DSH, Claude, Codex, agy and generic ACP backends.
String? agentModeHint(L10n l10n, String backend, String mode) => switch ((backend, mode)) {
  ('claude', 'default') => l10n.agentControlModeDefault,
  ('claude', 'acceptEdits') => l10n.agentControlModeAcceptEdits,
  ('claude', 'plan') => l10n.agentControlModePlan,
  ('claude', 'auto') => l10n.agentControlModeAuto,
  ('claude', 'dontAsk') => l10n.agentControlModeDontAsk,
  ('claude', 'bypassPermissions') => l10n.agentControlModeBypass,
  ('codex', 'read-only') => l10n.agentControlModeReadOnly,
  ('codex', 'auto') => l10n.agentControlModeWorkspace,
  ('codex', 'full-access' || 'danger-full-access') => l10n.agentControlModeFullAccess,
  ('codex', 'plan') => l10n.agentControlModeCodexPlan,
  ('codex', 'custom') => l10n.agentControlModeCustom,
  ('acp:agy', 'default') => l10n.agentControlModeAgyDefault,
  ('acp:agy', 'accept-edits') => l10n.agentControlModeAcceptEdits,
  ('acp:agy', 'auto') => l10n.agentControlModeAgyAuto,
  ('acp:agy', 'plan') => l10n.agentControlModePlan,
  ('acp:agy', 'bypassPermissions') => l10n.agentControlModeBypass,
  (_, 'default') => l10n.agentControlModeDefault,
  (_, 'acceptEdits' || 'accept-edits') => l10n.agentControlModeAcceptEdits,
  (_, 'plan') => l10n.agentControlModePlan,
  (_, 'auto') => l10n.agentControlModeAuto,
  (_, 'dontAsk') => l10n.agentControlModeDontAsk,
  (_, 'bypassPermissions') => l10n.agentControlModeBypass,
  (_, 'read-only') => l10n.agentControlModeReadOnly,
  (_, 'full-access' || 'danger-full-access') => l10n.agentControlModeFullAccess,
  _ => null,
};

/// Whether [option] on [backend] is a host-synthesized proxy auto-approval
/// mode (auto-approves prompts without lifting the backend's own sandbox).
bool agentModeIsSyntheticBypass(String backend, AgentOption option) =>
    agentModeIsBypass(option.id) && (option.synthetic || backend == 'acp:dsh');

/// Subtitle for [option] on [backend]: prefers the phone-specific Codex warning
/// on `auto`, then the synthetic-bypass sandbox note when applicable, then the
/// localized [agentModeHint] for known modes so English-only ACP descriptions
/// do not override the app language, else any backend description.
String? agentModeSubtitle(
  L10n l10n,
  String backend,
  AgentOption option, {
  required bool phone,
  bool syntheticBypass = false,
}) {
  if (phone && backend == 'codex' && option.id == 'auto') return l10n.agentControlModeCodexPhone;
  if (agentModeIsSyntheticBypass(backend, option) || (syntheticBypass && agentModeIsBypass(option.id))) {
    return l10n.agentControlModeSyntheticNote;
  }
  final hint = agentModeHint(l10n, backend, option.id);
  if (hint != null) return hint;
  final desc = option.description?.trim();
  return (desc != null && desc.isNotEmpty) ? desc : null;
}

/// Whether the permission mode entry should appear for [view]: always visible
/// whenever the backend exposes modes (including default / auto).
bool agentShowsMode(AgentChatView view) => view.capabilities.modes.isNotEmpty || view.mode != null;

/// The permission mode above the composer: calm and subtle on default, accent
/// on plan, and warning-tinted with a one-tap reset key on bypass/full-access.
class AgentModeCapsule extends ConsumerStatefulWidget {
  const AgentModeCapsule({super.key, required this.view});

  final AgentChatView view;

  static const height = 34.0;

  @override
  ConsumerState<AgentModeCapsule> createState() => _AgentModeCapsuleState();
}

class _AgentModeCapsuleState extends ConsumerState<AgentModeCapsule> {
  bool _resetting = false;

  Future<void> _resetBypass() async {
    if (_resetting) return;
    Feel.tick();
    final safe = agentSafeDefaultMode(widget.view.backendId, widget.view.capabilities.modes);
    setState(() => _resetting = true);
    final error = await pickAgentMode(ref, safe);
    if (!mounted) return;
    setState(() => _resetting = false);
    if (error != null && error.trim().isNotEmpty) {
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(error.trim())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final view = widget.view;
    final option = agentActiveModeOption(view);
    if (option == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final label = agentModeLabel(l10n, view.backendId, option);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dsh = DshColors.of(context);
    final risky = agentModeIsBypass(option.id);
    final calm = option.id == 'default' || (view.backendId == 'codex' && option.id == 'auto');
    final (icon, glyph, text, chevron) = risky
        ? (AppIcons.permissionRisky, dsh.onWarningContainer, dsh.onWarningContainer, dsh.onWarningContainer)
        : option.id == 'plan'
        ? (AppIcons.planMode, scheme.primary, scheme.primary, dsh.textTertiary)
        : calm
        ? (AppIcons.permissions, dsh.textTertiary, scheme.onSurfaceVariant, dsh.textTertiary)
        : (AppIcons.permissions, scheme.onSurfaceVariant, scheme.onSurface, dsh.textTertiary);
    void open() => unawaited(showAgentModeSheet(context));

    final Widget capsule;
    if (risky) {
      final fg = dsh.onWarningContainer;
      capsule = Material(
        color: Color.alphaBlend(dsh.warningContainer.withValues(alpha: 0.94), scheme.surface),
        shape: StadiumBorder(side: BorderSide(color: dsh.warning.withValues(alpha: 0.35), width: 0.5)),
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          height: AgentModeCapsule.height,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Semantics(
                  button: true,
                  label: l10n.agentControlModeSemantics(label),
                  onTap: open,
                  excludeSemantics: true,
                  child: InkWell(
                    onTap: open,
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 6, 0),
                      child: SizedBox(
                        height: AgentModeCapsule.height,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, size: 16, color: glyph),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                label,
                                maxLines: 1,
                                softWrap: false,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelMedium?.copyWith(color: text, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Tooltip(
                message: l10n.agentControlModeResetBypass,
                child: Semantics(
                  button: true,
                  label: l10n.agentControlModeResetBypass,
                  onTap: _resetting ? null : () => unawaited(_resetBypass()),
                  excludeSemantics: true,
                  child: InkWell(
                    key: const ValueKey('agent-mode-quick-reset'),
                    onTap: _resetting ? null : () => unawaited(_resetBypass()),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(2, 0, 8, 0),
                      child: SizedBox(
                        height: AgentModeCapsule.height,
                        child: Center(
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(color: fg.withValues(alpha: 0.14), shape: BoxShape.circle),
                            child: Center(
                              child: _resetting
                                  ? SizedBox.square(
                                      dimension: 10,
                                      child: CircularProgressIndicator(strokeWidth: 1.6, color: fg),
                                    )
                                  : Icon(AppIcons.close, size: 11, color: fg),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      final content = SizedBox(
        height: AgentModeCapsule.height,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: calm ? 15 : 16, color: glyph),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(color: text),
                ),
              ),
              const SizedBox(width: 4),
              SizedBox.square(dimension: 16, child: Icon(AppIcons.disclosure, size: 13, color: chevron)),
            ],
          ),
        ),
      );
      capsule = Semantics(
        button: true,
        label: l10n.agentControlModeSemantics(label),
        onTap: open,
        excludeSemantics: true,
        child: GlassSurface(tier: GlassTier.chrome, stadium: true, onTap: open, child: content),
      );
    }

    return SmoothSize(
      duration: AppMotion.of(context, AppMotion.standard),
      curve: AppMotion.std,
      alignment: Alignment.centerLeft,
      child: AnimatedSwitcher(
        duration: AppMotion.of(context, AppMotion.quick),
        layoutBuilder: (current, previous) => Stack(alignment: Alignment.centerLeft, children: [...previous, ?current]),
        child: KeyedSubtree(key: ValueKey('${option.id}-$risky'), child: capsule),
      ),
    );
  }
}

/// The mode right of the run strip while a turn runs, as high as it: DSH's
/// 「⚠ 完全权限」 chip for the modes that skip approvals, else the mode's glyph
/// on the strip's glass. Either opens the sheet.
class AgentModeStripChip extends StatelessWidget {
  const AgentModeStripChip({super.key, required this.view});

  final AgentChatView view;

  @override
  Widget build(BuildContext context) {
    final option = agentActiveModeOption(view);
    if (option == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final label = agentModeLabel(l10n, view.backendId, option);
    void open() => unawaited(showAgentModeSheet(context));
    if (agentModeIsBypass(option.id)) {
      return StripRiskChip(
        icon: AppIcons.permissionRisky,
        label: label,
        semanticsLabel: l10n.agentControlModeSemantics(label),
        onTap: open,
      );
    }
    final scheme = Theme.of(context).colorScheme;
    final plan = option.id == 'plan';
    return Semantics(
      button: true,
      label: l10n.agentControlModeSemantics(label),
      onTap: open,
      excludeSemantics: true,
      child: GlassSurface(
        tier: GlassTier.chrome,
        stadium: true,
        onTap: open,
        child: SizedBox.square(
          dimension: StripRiskChip.height,
          child: Icon(
            plan ? AppIcons.planMode : AppIcons.permissions,
            size: StripRiskChip.glyph,
            color: plan ? scheme.primary : scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

Future<void> showAgentModeSheet(BuildContext context) =>
    showAppSheet<void>(context, isScrollControlled: true, builder: (_) => const _ModeSheet());

class _ModeSheet extends ConsumerStatefulWidget {
  const _ModeSheet();

  @override
  ConsumerState<_ModeSheet> createState() => _ModeSheetState();
}

class _ModeSheetState extends ConsumerState<_ModeSheet> {
  /// Picked here and not yet switched.
  String? _picked;

  /// Inline error from the last live `setMode` attempt.
  String? _error;

  bool _savingDefault = false;

  Future<void> _pick(AgentOption option, String? current, String backendId) async {
    final mode = option.id;
    if (_picked != null) return;
    if (mode == current) {
      Navigator.of(context).pop();
      return;
    }
    if (agentModeIsBypass(mode) && !await confirmRisk(context, RiskNotices.fullAccess)) return;
    if (!mounted) return;
    final alreadyShownSynthetic = agentModeIsSyntheticBypass(backendId, option);
    Feel.tick();
    setState(() {
      _picked = mode;
      _error = null;
    });
    final error = await pickAgentMode(ref, mode);
    if (!mounted) return;
    if (error != null && error.trim().isNotEmpty) {
      setState(() {
        _picked = null;
        _error = error.trim();
      });
      return;
    }
    final fellBackToSynthetic =
        agentModeIsBypass(mode) && !alreadyShownSynthetic && ref.read(agentChatProvider).syntheticBypass;
    final messenger = fellBackToSynthetic ? ScaffoldMessenger.maybeOf(context) : null;
    final note = fellBackToSynthetic ? context.l10n.agentControlModeSyntheticNote : null;
    Navigator.of(context).pop();
    if (messenger != null && note != null) {
      messenger.showSnackBar(SnackBar(content: Text(note)));
    }
  }

  Future<void> _saveAsDefault(String backendId, String mode) async {
    if (_savingDefault || _picked != null) return;
    if (agentModeIsBypass(mode) && !await confirmRisk(context, RiskNotices.fullAccess)) return;
    if (!mounted) return;
    Feel.tick();
    setState(() => _savingDefault = true);
    await ref.read(agentChatDefaultsProvider(backendId).notifier).pick(mode: mode);
    if (mounted) setState(() => _savingDefault = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final dsh = DshColors.of(context);
    // Before a session: what new chats start on (or an asleep chat's own mode).
    final view = ref.watch(agentPickerControlsProvider).view;
    final modes = view.capabilities.modes;
    final phone = ref.watch(activeHostProvider).isLocal;
    final asleep = !view.started && view.saved != null;
    final current = _picked ?? view.mode ?? (asleep ? null : agentSafeDefaultMode(view.backendId, modes));
    // What new chats start on (agent_settings_page's 新对话默认值).
    final defaults = ref.watch(agentChatDefaultsProvider(view.backendId));
    final startsOn = switch (defaults.mode) {
      final id? => agentModeLabelFor(l10n, view.backendId, id, modes.where((o) => o.id == id).firstOrNull?.label),
      null => l10n.agentSettingsDefaultChoice,
    };
    final canDefault =
        (view.started || asleep) && current != null && current != defaults.mode && _picked == null && !_savingDefault;

    Widget busyGlyph() => AppMotion.fluid(context)
        ? QuietArc(size: 18, color: theme.colorScheme.primary)
        : SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.primary),
          );

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SheetTitleBar(l10n.agentControlMode),
            if (asleep)
              Padding(
                padding: const EdgeInsets.fromLTRB(kSheetGutter, 0, kSheetGutter, 10),
                child: Text(
                  l10n.agentControlModeAsleepHint,
                  key: const ValueKey('agent-mode-asleep-hint'),
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
            if (_error case final error?)
              Padding(
                padding: const EdgeInsets.fromLTRB(kSheetGutter, 0, kSheetGutter, 10),
                child: DecoratedBox(
                  key: const ValueKey('agent-mode-error'),
                  decoration: BoxDecoration(
                    color: dsh.danger.withValues(alpha: 0.10),
                    borderRadius: AppShape.radiusSm,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 1),
                          child: Icon(AppIcons.error, size: 15, color: dsh.danger),
                        ),
                        Expanded(
                          child: Text(
                            error,
                            style: theme.textTheme.bodySmall?.copyWith(color: dsh.danger, height: 1.35),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            SheetGroup(
              children: [
                for (final option in modes)
                  Semantics(
                    selected: option.id == current,
                    inMutuallyExclusiveGroup: true,
                    child: ListPageRow(
                      title: agentModeLabel(l10n, view.backendId, option),
                      subtitle: agentModeSubtitle(
                        l10n,
                        view.backendId,
                        option,
                        phone: phone,
                        syntheticBypass: view.syntheticBypass,
                      ),
                      subtitleMaxLines: 2,
                      onTap: _picked == null ? () => unawaited(_pick(option, current, view.backendId)) : null,
                      trailing: _picked == option.id
                          ? busyGlyph()
                          : option.id == current
                          ? Icon(AppIcons.selected, size: 22, color: theme.colorScheme.primary)
                          : agentModeIsBypass(option.id)
                          ? Icon(AppIcons.permissionRisky, size: 18, color: dsh.warning)
                          : const SizedBox.square(dimension: 22),
                    ),
                  ),
              ],
            ),
            if (view.syntheticBypass && !modes.any((o) => agentModeIsBypass(o.id)))
              Padding(
                padding: const EdgeInsets.fromLTRB(kSheetGutter, 10, kSheetGutter, 0),
                child: Text(
                  l10n.agentControlModeSyntheticNote,
                  key: const ValueKey('agent-mode-synthetic-note'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(color: dsh.textTertiary),
                ),
              ),
            const SizedBox(height: 8),
            Text(
              l10n.nearbyNewChatDefault(startsOn),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(color: dsh.textTertiary),
            ),
            if (canDefault)
              Center(
                child: TextButton(
                  key: const ValueKey('agent-mode-set-default'),
                  onPressed: () => unawaited(_saveAsDefault(view.backendId, current)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.nearbySetAsDefault),
                      const SizedBox(width: 2),
                      const Icon(AppIcons.disclosure, size: 14),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
