// Permanent deletion is separate from archive and never has an undo window.
import 'dart:async';

import 'package:dsh_client/dsh_client.dart' show SessionSummary;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../feel/feel.dart';
import '../../../l10n/l10n.dart';
import '../../../state/drawer_view_state.dart';
import '../../../state/session_deletion_state.dart';
import '../../../state/sessions_state.dart';
import '../../chat/widgets/action_dialog.dart';
import '../../chat/widgets/clip_words.dart';
import '../../common/app_dialog.dart';
import '../../common/app_sheet.dart';
import '../../settings/settings_widgets.dart' show SettingsTile;
import '../../theme/app_icons.dart';
import '../../theme/theme.dart';
import '../sessions_drawer.dart' show sessionTitle;

/// A disabled destructive control always explains why it cannot be used.
///
/// Three distinct situations, three different answers: still finding out
/// ("checking" / "temporarily unavailable"), the Host's own refusal, and a
/// deletion that is fine to offer. "Not answered yet" is never reported as
/// "this host does not support it".
String? sessionDeletionDisabledReason(
  BuildContext context, {
  required AsyncValue<SessionDeletionSupport> available,
  required bool busy,
  required Iterable<SessionSummary> sessions,
  required Iterable<String> ids,
}) {
  final l10n = context.l10n;
  if (busy) return l10n.shellDeletingChats;
  if (available.hasError) return l10n.shellDeleteUnavailable;
  if (available.isLoading) return l10n.shellDeleteChecking;
  // Exhaustive on purpose: a new capability state must decide its copy here,
  // and "not asked yet" can never quietly borrow the Host's refusal.
  final String? capability = switch (available.value) {
    null || SessionDeletionSupport.unknown =>
      // No live connection or no ready mux generation: nothing was asked, so
      // say "try again once connected", not "unsupported".
      l10n.shellDeleteUnavailable,
    SessionDeletionSupport.supported => null,
    SessionDeletionSupport.unsupported => l10n.shellDeleteUnsupported,
  };
  if (capability != null) return capability;
  final rows = {for (final row in sessions) row.sessionId: row};
  if (ids.any((id) => rows[id] == null)) return l10n.shellDeleteInventoryChanged;
  if (ids.any((id) => rows[id]!.running)) return l10n.shellDeleteRunning;
  return null;
}

class SessionDeleteTile extends ConsumerWidget {
  const SessionDeleteTile({
    super.key,
    required this.ids,
    required this.onTap,
    required this.owner,
    this.archived = false,
  });

  final List<String> ids;
  final VoidCallback onTap;
  final SessionDeletionOwner? owner;

  /// Validate against the live archive instead of the drawer's visible rows.
  final bool archived;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scope = ref.watch(drawerScopeProvider);
    final reason = sessionDeletionDisabledReason(
      context,
      available: ref.watch(sessionDeletionAvailableProvider),
      busy: ref.watch(sessionDeletionBusyProvider),
      sessions: archived
          ? ref.read(sessionsProvider.notifier).archivedSessions
          : scope?.sessions ?? const <SessionSummary>[],
      ids: ids,
    );
    final current = owner?.isCurrent(ref) == true;
    final enabled = current && reason == null && scope?.readOnly == false;
    final tile = SettingsTile(
      key: const ValueKey('session-delete-action'),
      icon: AppIcons.delete,
      tinted: false,
      chevron: false,
      danger: enabled,
      title: context.l10n.shellDeletePermanently,
      subtitle: !current ? context.l10n.shellDeleteOwnerChanged : reason ?? context.l10n.shellDeleteNoUndo,
      onTap: enabled ? onTap : null,
    );
    return Semantics(
      enabled: enabled,
      child: Opacity(opacity: enabled ? 1 : 0.6, child: tile),
    );
  }
}

Future<void> deleteSelectionFlow(BuildContext context, WidgetRef ref) async {
  final chosen = ref.read(drawerSelectionProvider);
  if (chosen == null || chosen.isEmpty) return;
  final owner = captureSessionDeletionOwner(ref);
  if (owner == null) return;
  try {
    await deleteSessionsFlow(context, ref, chosen.toList(), owner: owner, selection: chosen);
  } finally {
    owner.close();
  }
}

/// [owner] must predate every sheet in the intent (including a row's action
/// sheet). Its irrevocable lease prevents A -> B -> A from reviving consent.
Future<void> deleteSessionsFlow(
  BuildContext context,
  WidgetRef ref,
  List<String> ids, {
  required SessionDeletionOwner owner,
  Set<String>? selection,
  bool archived = false,
}) async {
  if (ids.isEmpty || !owner.isCurrent(ref)) return;
  final scope = ref.read(drawerScopeProvider);
  if (scope == null || scope.readOnly) return;
  final rows = archived ? ref.read(sessionsProvider.notifier).archivedSessions : scope.sessions;
  final reason = sessionDeletionDisabledReason(
    context,
    available: ref.read(sessionDeletionAvailableProvider),
    busy: ref.read(sessionDeletionBusyProvider),
    sessions: rows,
    ids: ids,
  );
  if (reason != null) return;
  final titles = {for (final row in rows) row.sessionId: sessionTitle(row)};
  final confirmed = await showAppDialog<bool>(
    context: context,
    builder: (dialog) => Consumer(
      builder: (context, ref, _) {
        // Rebuild on capability/connection changes; confirmation itself still
        // checks the lease synchronously immediately before it returns consent.
        final available = ref.watch(sessionDeletionAvailableProvider);
        final busy = ref.watch(sessionDeletionBusyProvider);
        final scope = ref.watch(drawerScopeProvider);
        final reason = sessionDeletionDisabledReason(
          context,
          available: available,
          busy: busy,
          sessions: archived
              ? ref.read(sessionsProvider.notifier).archivedSessions
              : scope?.sessions ?? const <SessionSummary>[],
          ids: ids,
        );
        final current = owner.isCurrent(ref);
        final problem = current ? reason : null;
        final colors = DshColors.of(context);
        return ActionDialog(
          key: const ValueKey('session-delete-confirmation'),
          title: ids.length == 1
              ? context.l10n.shellDeleteChatConfirmation(clipWords(titles[ids.single] ?? ids.single))
              : context.l10n.shellDeleteChatsConfirmation(ids.length),
          body: current ? context.l10n.shellDeleteWarning : context.l10n.shellDeleteOwnerChanged,
          content: problem == null
              ? null
              : Text(
                  problem,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.danger),
                ),
          action: context.l10n.commonDelete,
          actionKey: const ValueKey('session-delete-confirm'),
          danger: true,
          onAction: current && reason == null && scope?.readOnly == false
              ? () => Navigator.pop(dialog, owner.isCurrent(ref))
              : null,
        );
      },
    ),
  );
  if (!context.mounted || confirmed != true || !owner.isCurrent(ref)) return;
  // Do not reinterpret an old selection as a newly created selection with the
  // same IDs while the confirmation was open.
  if (selection != null && !identical(ref.read(drawerSelectionProvider), selection)) return;
  // One thud for the lot, however many were picked.
  Feel.thud();
  final navigator = Navigator.of(context, rootNavigator: true);
  final progress = DialogRoute<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => PopScope(
      canPop: false,
      child: AlertDialog(
        key: const ValueKey('session-delete-progress'),
        content: Row(
          children: [
            const SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2)),
            const SizedBox(width: 16),
            Expanded(child: Text(context.l10n.shellDeletingChats)),
          ],
        ),
      ),
    ),
  );
  unawaited(navigator.push(progress));
  List<String> deleted;
  Map<String, String> failures;
  Map<String, String> blockers = const {};
  try {
    final result = await ref.read(sessionDeletionProvider.notifier).delete(ids, owner: owner);
    if (!context.mounted || result.retired || !owner.isCurrent(ref)) return;
    deleted = result.deleted;
    failures = result.failures;
    blockers = result.blockers;
  } catch (_) {
    if (!context.mounted || !owner.isCurrent(ref)) return;
    deleted = const [];
    failures = {for (final id in ids) id: 'failed'};
  } finally {
    // Remove only our own route, never a host switcher's or another dialog.
    if (navigator.mounted && progress.isActive) navigator.removeRoute(progress);
  }
  if (!context.mounted || !owner.isCurrent(ref)) return;
  if (selection != null) {
    if (!identical(ref.read(drawerSelectionProvider), selection)) return;
    final notifier = ref.read(drawerSelectionProvider.notifier);
    if (failures.isEmpty) {
      notifier.end();
    } else {
      // Successful rows disappear only after server acknowledgement. Failed
      // rows stay selected so they can be inspected or explicitly retried.
      notifier.setAll(failures.keys);
    }
    if (!context.mounted || !owner.isCurrent(ref)) return;
    final current = ref.read(drawerSelectionProvider);
    final selectionChanged = failures.isEmpty
        ? current != null
        : current == null || current.length != failures.length || !current.containsAll(failures.keys);
    if (selectionChanged) return;
  }
  if (failures.isEmpty) {
    _showDeletionReceipt(context, deleted.length);
    return;
  }
  await showAppSheet<void>(
    context,
    isScrollControlled: true,
    builder: (sheet) => SafeArea(
      key: const ValueKey('session-delete-failures'),
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SheetHeader(sheet.l10n.shellDeletePartial(deleted.length, failures.length), maxLines: null),
          Flexible(
            child: SingleChildScrollView(
              child: SheetGroup(
                children: [
                  for (final MapEntry(key: id, value: code) in failures.entries)
                    _FailureRow(
                      key: ValueKey('session-delete-failure-$id'),
                      title: titles[id] ?? id,
                      reason: sessionDeletionFailureText(sheet, code, blockers[id]),
                      detail: '$id ($code)',
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(kSheetGutter, 10, kSheetGutter, 16),
            child: FilledButton(onPressed: () => Navigator.pop(sheet), child: Text(sheet.l10n.commonDone)),
          ),
        ],
      ),
    ),
  );
}

/// One conversation the Host kept: its title, why, and quietly its ID and the Host's code.
class _FailureRow extends StatelessWidget {
  const _FailureRow({super.key, required this.title, required this.reason, required this.detail});

  final String title;
  final String reason;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        // As wide as the card, so every row starts at its edge.
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 2,
        children: [
          Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyLarge),
          Text(reason, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          SelectableText(detail, style: theme.textTheme.bodySmall?.copyWith(color: DshColors.of(context).textTertiary)),
        ],
      ),
    );
  }
}

// This receipt belongs at the top: a bottom snackbar covers the composer
// as soon as the person closes the drawer to continue chatting.
void _showDeletionReceipt(BuildContext context, int count) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger
    ..clearMaterialBanners()
    ..removeCurrentMaterialBanner();
  var current = true;
  late final ScaffoldFeatureController<MaterialBanner, MaterialBannerClosedReason> receipt;
  void close() {
    if (current && messenger.mounted) receipt.close();
  }

  receipt = messenger.showMaterialBanner(
    MaterialBanner(
      content: _DeletionReceiptText(text: context.l10n.shellChatsDeleted(count), onTimeout: close),
      actions: [TextButton(onPressed: close, child: Text(context.l10n.commonClose))],
    ),
  );
  unawaited(receipt.closed.then((_) => current = false));
}

class _DeletionReceiptText extends StatefulWidget {
  const _DeletionReceiptText({required this.text, required this.onTimeout});

  final String text;
  final VoidCallback onTimeout;

  @override
  State<_DeletionReceiptText> createState() => _DeletionReceiptTextState();
}

class _DeletionReceiptTextState extends State<_DeletionReceiptText> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 4), widget.onTimeout);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Text(widget.text);
}

String sessionDeletionFailureText(BuildContext context, String code, [String? blocker]) => switch (code) {
  'session-related' when blocker == 'schedule' => context.l10n.shellDeleteSchedule,
  'session-related' when blocker == 'subagent' => context.l10n.shellDeleteSubagent,
  'session-active' when blocker == 'goal' => context.l10n.shellDeleteGoal,
  'session-active' => context.l10n.shellDeleteRunning,
  'session-related' => context.l10n.shellDeleteRelated,
  'writer-held' => context.l10n.shellDeleteWriterHeld,
  'storage-full' => context.l10n.shellDeleteStorageFull,
  'storage-denied' => context.l10n.shellDeleteStorageDenied,
  'not-found' => context.l10n.shellDeleteNotFound,
  'unavailable' => context.l10n.shellDeleteUnavailable,
  'connection-lost' => context.l10n.shellDeleteConnectionLost,
  'busy' => context.l10n.shellDeletingChats,
  'archive-pending' => context.l10n.shellDeleteArchivePending,
  'inventory-changed' => context.l10n.shellDeleteInventoryChanged,
  'protocol-error' => context.l10n.shellDeleteProtocolError,
  'not-attempted' => context.l10n.shellDeleteNotAttempted,
  _ => context.l10n.shellDeleteFailed,
};
