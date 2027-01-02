// External-agent drawer controls: the 「对话列表」 overflow sheet (sort,
// folders, archived, hidden, multi-select), folder flows, archived/hidden
// pickers, and multi-select header + action bar.

import 'dart:async';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../feel/feel.dart';
import '../../../l10n/l10n.dart';
import '../../../state/agent_backend_state.dart';
import '../../../state/agent_drawer_view_state.dart';
import '../../../state/drawer_view_state.dart' show DrawerFolder, DrawerSort, sameWorkspacePath;
import '../../../state/workspaces_state.dart';
import '../../common/app_dialog.dart';
import '../../common/app_sheet.dart';
import '../../common/brief_notice.dart';
import '../../common/empty_view.dart';
import '../../common/list_page_row.dart';
import '../../common/segmented_pill.dart';
import '../../common/sheet_title_bar.dart';
import '../../session/agent_session_rename.dart' show agentSessionAliasesProvider;
import '../../share/share_entry.dart' show shareAgentConversation;
import '../../theme/app_icons.dart';
import '../../theme/theme.dart';
import 'agent_session_list.dart';
import 'folder_mark.dart';
import 'folder_sheets.dart';
import 'selection_bars.dart' show DoneButton, SelectionActionBar;

const _groupMargin = EdgeInsets.fromLTRB(SheetTitleBar.inset, 0, SheetTitleBar.inset, 12);

enum _AgentDrawerAction { newFolder, manageFolders, archived, hidden, select }

/// Active folder scope for the external agent drawer (`null` = all projects).
String? _activeAgentCwd(WidgetRef ref) {
  final history = ref.read(agentHistoryFoldersProvider).selected;
  return history == null ? ref.read(selectedWorkspaceProvider)?.path : null;
}

List<AgentSessionRow> _scopedRows(WidgetRef ref, List<AgentSessionRow> items) {
  final history = ref.read(agentHistoryFoldersProvider).selected;
  return history == null ? items : items.where((row) => sameWorkspacePath(row.session.cwd, history)).toList();
}

void _toast(ScaffoldMessengerState? messenger, String text, {String? undoLabel, VoidCallback? onUndo}) {
  if (messenger == null) return;
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text(text),
      persist: false,
      action: onUndo == null ? null : SnackBarAction(label: undoLabel ?? appL10n.shellUndo, onPressed: onUndo),
    ),
  );
}

/// Opens the 「对话列表」 sheet for the active external agent.
Future<void> openAgentDrawerViewOptions(BuildContext context, WidgetRef ref, {VoidCallback? onClose}) async {
  final backend = ref.read(activeAgentBackendProvider);
  if (backend == null) return;
  final cwd = _activeAgentCwd(ref);
  final visible = _scopedRows(ref, ref.read(agentSessionRowsProvider(cwd)));
  final hidden = _scopedRows(ref, ref.read(agentHiddenSessionRowsProvider(cwd)));
  final supportsCreatedSort = visible.any((r) => r.session.createdAt != null);
  final supportsArchived = agentSupportsArchivedCatalog(backend);

  final action = await showAppSheet<_AgentDrawerAction>(
    context,
    builder: (_) => _AgentDrawerViewSheet(
      supportsCreatedSort: supportsCreatedSort,
      supportsArchived: supportsArchived,
      hiddenCount: hidden.length,
      canSelect: visible.isNotEmpty,
    ),
  );
  if (!context.mounted || action == null) return;
  switch (action) {
    case _AgentDrawerAction.newFolder:
      await createAgentFolderFlow(context, ref);
    case _AgentDrawerAction.manageFolders:
      await showAgentManageFolders(context, ref);
    case _AgentDrawerAction.archived:
      await showAgentArchivedSheet(context, ref, onClose: onClose);
    case _AgentDrawerAction.hidden:
      await showAgentHiddenSheet(context, ref, onClose: onClose);
    case _AgentDrawerAction.select:
      ref.read(agentDrawerSelectionProvider.notifier).start();
  }
}

class _AgentDrawerViewSheet extends ConsumerWidget {
  const _AgentDrawerViewSheet({
    required this.supportsCreatedSort,
    required this.supportsArchived,
    required this.hiddenCount,
    required this.canSelect,
  });

  final bool supportsCreatedSort;
  final bool supportsArchived;
  final int hiddenCount;
  final bool canSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final sort = ref.watch(agentDrawerViewProvider.select((v) => v.sort));
    final hasFolders = ref.watch(agentDrawerViewProvider.select((v) => v.folders.isNotEmpty));
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SheetTitleBar(l10n.shellChatList),
          if (supportsCreatedSort) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(SheetTitleBar.inset + 8, 0, SheetTitleBar.inset, 8),
              child: Semantics(header: true, child: Text(l10n.shellSort, style: groupTitleStyle(context))),
            ),
            Padding(
              padding: _groupMargin.copyWith(bottom: 16),
              child: SegmentedPill<DrawerSort>(
                segments: [
                  PillSegment(DrawerSort.activity, l10n.shellRecentActivity),
                  PillSegment(DrawerSort.created, l10n.shellCreatedTime),
                ],
                selected: sort,
                onChanged: (value) => unawaited(ref.read(agentDrawerViewProvider.notifier).setSort(value)),
              ),
            ),
          ],
          SheetGroup(
            margin: _groupMargin,
            children: [
              ListPageRow(
                icon: AppIcons.newFolder,
                title: l10n.shellNewFolder,
                chevron: false,
                onTap: () => Navigator.of(context).pop(_AgentDrawerAction.newFolder),
              ),
              if (hasFolders)
                ListPageRow(
                  icon: AppIcons.manageFolders,
                  title: l10n.shellManageFolders,
                  onTap: () => Navigator.of(context).pop(_AgentDrawerAction.manageFolders),
                ),
              if (supportsArchived)
                ListPageRow(
                  icon: AppIcons.archive,
                  title: l10n.shellArchived,
                  onTap: () => Navigator.of(context).pop(_AgentDrawerAction.archived),
                ),
              if (hiddenCount > 0)
                ListPageRow(
                  icon: AppIcons.hideSecret,
                  title: l10n.agentHiddenSection,
                  meta: '$hiddenCount',
                  onTap: () => Navigator.of(context).pop(_AgentDrawerAction.hidden),
                ),
              if (canSelect)
                ListPageRow(
                  icon: AppIcons.multiSelect,
                  title: l10n.shellMultiSelect,
                  chevron: false,
                  onTap: () => Navigator.of(context).pop(_AgentDrawerAction.select),
                ),
            ],
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

// ── Folder flows ─────────────────────────────────────────────────────────────

Future<String?> createAgentFolderFlow(
  BuildContext context,
  WidgetRef ref, {
  List<String> sessionIds = const [],
}) async {
  final scope = ref.read(agentHistoryScopeProvider);
  bool owned() => context.mounted && ref.read(agentHistoryScopeProvider) == scope;
  final draft = await showFolderEditor(
    context,
    takenNames: ref.read(agentDrawerViewProvider).folders.map((f) => f.name),
  );
  if (!owned() || draft == null) return null;
  return ref
      .read(agentDrawerViewProvider.notifier)
      .createFolder(draft.name, tint: draft.tint, emoji: draft.emoji, sessionIds: sessionIds, isCurrent: owned);
}

Future<void> editAgentFolderFlow(BuildContext context, WidgetRef ref, DrawerFolder folder) async {
  final draft = await showFolderEditor(
    context,
    initial: folder,
    takenNames: ref.read(agentDrawerViewProvider).folders.where((f) => f.id != folder.id).map((f) => f.name),
  );
  if (draft == null || !context.mounted) return;
  await ref
      .read(agentDrawerViewProvider.notifier)
      .updateFolder(folder.id, name: draft.name, tint: () => draft.tint, emoji: () => draft.emoji);
}

Future<void> agentFolderActionsFlow(BuildContext context, WidgetRef ref, DrawerFolder folder) async {
  final scope = ref.read(agentHistoryScopeProvider);
  final messenger = ScaffoldMessenger.maybeOf(context);
  bool owned() => context.mounted && ref.read(agentHistoryScopeProvider) == scope;
  final action = await showFolderActionSheet(context, folder, allowNewChat: false);
  if (!context.mounted || !owned() || action == null) return;
  switch (action) {
    case FolderAction.newChat:
      return;
    case FolderAction.edit:
      await editAgentFolderFlow(context, ref, folder);
    case FolderAction.delete:
      Feel.thud();
      final notifier = ref.read(agentDrawerViewProvider.notifier);
      final removed = await notifier.deleteFolder(folder.id, isCurrent: owned);
      if (removed == null || !owned() || messenger == null || !messenger.mounted) return;
      Future<void>? undo;
      final notice = messenger.showUndoNotice(
        appL10n.shellFolderDeleted(folder.name),
        undoLabel: appL10n.shellUndo,
        window: const Duration(seconds: 4),
        onUndo: () {
          if (!owned()) return;
          undo = notifier.restoreFolder(removed.$1, removed.$2, isCurrent: owned);
        },
      );
      await notice.closed;
      await undo;
  }
}

Future<void> moveAgentSessionsToFolderFlow(BuildContext context, WidgetRef ref, List<String> sessionIds) async {
  if (sessionIds.isEmpty) return;
  final view = ref.read(agentDrawerViewProvider);
  final notifier = ref.read(agentDrawerViewProvider.notifier);
  final selection = ref.read(agentDrawerSelectionProvider.notifier);
  final cwd = _activeAgentCwd(ref);
  final listedIds = {for (final r in _scopedRows(ref, ref.read(agentSessionRowsProvider(cwd)))) r.session.id};
  final folderOf = view.folderOf;
  final counts = <String, int>{};
  for (final id in listedIds) {
    final folderId = folderOf[id];
    if (folderId != null) counts.update(folderId, (c) => c + 1, ifAbsent: () => 1);
  }
  final homes = {for (final id in sessionIds) folderOf[id]};
  final pick = await showMoveToFolderSheet(
    context,
    folders: view.folders,
    counts: counts,
    currentFolder: homes.length == 1 ? homes.first : null,
    anyFiled: homes.any((h) => h != null),
  );
  if (!context.mounted || pick == null) return;
  final messenger = ScaffoldMessenger.maybeOf(context);
  switch (pick) {
    case PickFolder(:final folderId):
      final previous = await notifier.moveSessions(sessionIds, folderId);
      selection.end();
      final name = ref.read(agentDrawerViewProvider).byId(folderId)?.name ?? '';
      _toast(messenger, appL10n.shellMovedToFolder(name), onUndo: () => notifier.restoreAssignments(previous));
    case PickNoFolder():
      final previous = await notifier.moveSessions(sessionIds, null);
      selection.end();
      _toast(messenger, appL10n.shellMovedOutOfFolder, onUndo: () => notifier.restoreAssignments(previous));
    case PickNewFolder():
      final before = {for (final id in sessionIds) id: folderOf[id]};
      final created = await createAgentFolderFlow(context, ref, sessionIds: sessionIds);
      if (created == null) return;
      selection.end();
      final name = ref.read(agentDrawerViewProvider).byId(created)?.name ?? '';
      _toast(messenger, appL10n.shellMovedToFolder(name), onUndo: () => notifier.restoreAssignments(before));
  }
}

Future<void> showAgentManageFolders(BuildContext context, WidgetRef ref) => showAppSheet<void>(
  context,
  isScrollControlled: true,
  builder: (_) => _AgentManageFoldersSheet(onEdit: (folder) => unawaited(editAgentFolderFlow(context, ref, folder))),
);

class _AgentManageFoldersSheet extends ConsumerWidget {
  const _AgentManageFoldersSheet({required this.onEdit});

  final void Function(DrawerFolder folder) onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final folders = ref.watch(agentDrawerViewProvider.select((v) => v.folders));
    final scheme = Theme.of(context).colorScheme;
    final colors = DshColors.of(context);
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SheetTitleBar(l10n.shellManageFolders),
            Flexible(
              child: Padding(
                padding: _groupMargin,
                child: GlassSurface(
                  tier: GlassTier.card,
                  borderRadius: AppShape.radiusLg,
                  child: Material(
                    type: MaterialType.transparency,
                    clipBehavior: Clip.antiAlias,
                    shape: const RoundedSuperellipseBorder(borderRadius: AppShape.radiusLg),
                    child: ReorderableListView.builder(
                      shrinkWrap: true,
                      buildDefaultDragHandles: false,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      itemCount: folders.length,
                      proxyDecorator: (child, _, animation) => AnimatedBuilder(
                        animation: animation,
                        builder: (context, child) => Material(
                          color: scheme.surface.withValues(alpha: 0.92),
                          elevation: 6 * animation.value,
                          shadowColor: Colors.black26,
                          shape: Squircle.border(AppShape.md),
                          clipBehavior: Clip.antiAlias,
                          child: child,
                        ),
                        child: child,
                      ),
                      onReorderStart: (_) => Feel.press(),
                      onReorderItem: (from, to) {
                        Feel.tick();
                        unawaited(ref.read(agentDrawerViewProvider.notifier).reorderFolders(from, to));
                      },
                      itemBuilder: (context, i) {
                        final f = folders[i];
                        return ListPageRow(
                          key: ValueKey(f.id),
                          leading: FolderMarkGlyph.of(f),
                          title: f.name,
                          trailing: ReorderableDragStartListener(
                            index: i,
                            child: Semantics(
                              label: l10n.shellDragToReorder,
                              child: SizedBox.square(
                                dimension: 32,
                                child: Icon(AppIcons.dragHandle, size: 20, color: colors.textTertiary),
                              ),
                            ),
                          ),
                          onTap: () => onEdit(f),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}

// ── Archived & Hidden sheets ─────────────────────────────────────────────────

Future<void> showAgentArchivedSheet(BuildContext context, WidgetRef ref, {VoidCallback? onClose}) {
  final cwd = _activeAgentCwd(ref);
  final history = ref.read(agentHistoryFoldersProvider).selected;
  return showAppSheet<void>(
    context,
    isScrollControlled: true,
    builder: (sheet) => _AgentArchivedSheet(
      cwd: cwd,
      historyFilter: history,
      onPick: (session) {
        Navigator.of(sheet).pop();
        unawaited(ref.read(agentChatProvider.notifier).resume(session));
        onClose?.call();
      },
    ),
  );
}

class _AgentArchivedSheet extends ConsumerStatefulWidget {
  const _AgentArchivedSheet({required this.cwd, required this.historyFilter, required this.onPick});

  final String? cwd;
  final String? historyFilter;
  final ValueChanged<AgentSessionSummary> onPick;

  @override
  ConsumerState<_AgentArchivedSheet> createState() => _AgentArchivedSheetState();
}

class _AgentArchivedSheetState extends ConsumerState<_AgentArchivedSheet> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final async = ref.watch(agentArchivedSessionsProvider(widget.cwd));
    final aliases = ref.watch(agentSessionAliasesProvider);
    final q = _query.text.trim().toLowerCase();
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SheetTitleBar(
              l10n.shellArchived,
              actions: [
                SheetIconButton(
                  icon: AppIcons.refresh,
                  tooltip: l10n.webRefresh,
                  onPressed: () => ref.invalidate(agentArchivedSessionsProvider(widget.cwd)),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(SheetTitleBar.inset, 0, SheetTitleBar.inset, 8),
              child: Text(
                l10n.agentArchivedReadOnlyHint,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: DshColors.of(context).textTertiary),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(SheetTitleBar.inset, 0, SheetTitleBar.inset, 12),
              child: TextField(
                controller: _query,
                decoration: InputDecoration(
                  isDense: true,
                  prefixIcon: const Icon(AppIcons.search, size: 18),
                  hintText: l10n.shellSearchChats,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
            Flexible(
              child: async.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                ),
                error: (_, _) => Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  child: EmptyView(
                    compact: true,
                    icon: AppIcons.offline,
                    title: l10n.agentBackendHistoryFailed,
                    actionLabel: l10n.commonRetry,
                    onAction: () => ref.invalidate(agentArchivedSessionsProvider(widget.cwd)),
                  ),
                ),
                data: (raw) {
                  final scoped = widget.historyFilter == null
                      ? raw
                      : raw.where((s) => sameWorkspacePath(s.cwd, widget.historyFilter!)).toList();
                  final filtered = q.isEmpty
                      ? scoped
                      : [
                          for (final s in scoped)
                            if ((aliases[s.id] ?? s.title).toLowerCase().contains(q) || s.cwd.toLowerCase().contains(q))
                              s,
                        ];
                  if (filtered.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                      child: EmptyView(compact: true, icon: AppIcons.archive, title: l10n.agentArchivedEmpty),
                    );
                  }
                  return SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: SheetGroup(
                      margin: _groupMargin,
                      children: [
                        for (final session in filtered)
                          ListPageRow(
                            title: aliases[session.id] ?? agentSessionTitle(session, empty: l10n.commonNewChat),
                            subtitle: agentSessionDetail(session, folder: widget.cwd == null && widget.historyFilter == null),
                            onTap: () => widget.onPick(session),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showAgentHiddenSheet(BuildContext context, WidgetRef ref, {VoidCallback? onClose}) {
  final cwd = _activeAgentCwd(ref);
  final history = ref.read(agentHistoryFoldersProvider).selected;
  return showAppSheet<void>(
    context,
    isScrollControlled: true,
    builder: (sheet) => _AgentHiddenSheet(
      cwd: cwd,
      historyFilter: history,
      onOpen: (session) {
        Navigator.of(sheet).pop();
        unawaited(ref.read(agentChatProvider.notifier).resume(session));
        onClose?.call();
      },
    ),
  );
}

class _AgentHiddenSheet extends ConsumerWidget {
  const _AgentHiddenSheet({required this.cwd, required this.historyFilter, required this.onOpen});

  final String? cwd;
  final String? historyFilter;
  final ValueChanged<AgentSessionSummary> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final raw = ref.watch(agentHiddenSessionRowsProvider(cwd));
    final rows = historyFilter == null
        ? raw
        : raw.where((r) => sameWorkspacePath(r.session.cwd, historyFilter!)).toList();
    final aliases = ref.watch(agentSessionAliasesProvider);
    final hiddenKey = ref.watch(agentHiddenKeyProvider);
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.75),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SheetTitleBar(l10n.agentHiddenSection),
            if (rows.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                child: EmptyView(compact: true, icon: AppIcons.hideSecret, title: l10n.shellNoChatsYet),
              )
            else
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: SheetGroup(
                    margin: _groupMargin,
                    children: [
                      for (final row in rows)
                        ListPageRow(
                          title: aliases[row.session.id] ?? agentSessionTitle(row.session, empty: l10n.commonNewChat),
                          subtitle: agentSessionDetail(row.session, folder: true),
                          trailing: TextButton(
                            onPressed: () async {
                              if (await updateAgentHiddenIds(hiddenKey, [row.session.id], hide: false)) {
                                ref.invalidate(agentHiddenIdsProvider(hiddenKey));
                              }
                            },
                            child: Text(l10n.execHostShowHidden),
                          ),
                          onTap: () => onOpen(row.session),
                        ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Multi-select header & action bar ─────────────────────────────────────────

class AgentDrawerSelectionHeader extends ConsumerWidget {
  const AgentDrawerSelectionHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final history = ref.watch(agentHistoryFoldersProvider.select((s) => s.selected));
    final cwd = history == null ? ref.watch(selectedWorkspaceProvider)?.path : null;
    final visible = ref.watch(agentSessionRowsProvider(cwd));
    final scoped = history == null
        ? visible
        : visible.where((row) => sameWorkspacePath(row.session.cwd, history)).toList();
    final view = ref.watch(agentDrawerViewProvider);
    final blocks = buildAgentDrawerBlocks(scoped, view, sessionOf: (r) => r.session, isCurrent: (r) => r.current);
    final selectable = agentSelectableIds(blocks, idOf: (r) => r.session.id);

    final selected = ref.watch(agentDrawerSelectionProvider) ?? const <String>{};
    final notifier = ref.read(agentDrawerSelectionProvider.notifier);
    final all = selectable.isNotEmpty && selectable.every(selected.contains);
    final count = selected.length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 10),
      child: SizedBox(
        height: 36,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Semantics(
              liveRegion: true,
              child: AnimatedSwitcher(
                duration: AppMotion.of(context, AppMotion.quick),
                child: Text(
                  count == 0 ? l10n.shellSelectChats : l10n.shellSelectedCount(count),
                  key: ValueKey(count),
                  style: AppType.tabular(theme.textTheme.titleSmall!),
                ),
              ),
            ),
            Row(
              children: [
                InkWell(
                  onTap: selectable.isEmpty ? null : () => notifier.setAll(all ? const [] : selectable),
                  customBorder: const StadiumBorder(),
                  child: SizedBox(
                    height: 36,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Center(
                        child: Text(
                          all ? l10n.shellDeselectAll : l10n.shellSelectAll,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: selectable.isEmpty
                                ? DshColors.of(context).textTertiary
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                DoneButton(onTap: notifier.end),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AgentSelectionActionBar extends ConsumerStatefulWidget {
  const AgentSelectionActionBar({super.key});

  @override
  ConsumerState<AgentSelectionActionBar> createState() => _AgentSelectionActionBarState();
}

class _AgentSelectionActionBarState extends ConsumerState<AgentSelectionActionBar> {
  var _busy = false;

  Future<void> _bulkPin(List<String> ids, bool unpin) async {
    final notifier = ref.read(agentDrawerViewProvider.notifier);
    if (unpin) {
      await notifier.unpinSessions(ids);
    } else {
      await notifier.pinSessions(ids);
    }
    ref.read(agentDrawerSelectionProvider.notifier).end();
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(context)?.showBriefNotice(
      unpin ? appL10n.shellChatsUnpinned(ids.length) : appL10n.shellChatsPinned(ids.length),
    );
  }

  Future<void> _bulkHide(List<String> ids) async {
    final key = ref.read(agentHiddenKeyProvider);
    final ok = await updateAgentHiddenIds(key, ids, hide: true);
    if (!ok || !mounted) return;
    ref.invalidate(agentHiddenIdsProvider(key));
    ref.read(agentDrawerSelectionProvider.notifier).end();
    _toast(
      ScaffoldMessenger.maybeOf(context),
      appL10n.agentChatsHidden(ids.length),
      onUndo: () async {
        if (await updateAgentHiddenIds(key, ids, hide: false)) {
          ref.invalidate(agentHiddenIdsProvider(key));
        }
      },
    );
  }

  Future<void> _bulkRemove(List<AgentSessionSummary> targets, {required bool delete, required String? cwd}) async {
    if (targets.isEmpty) return;
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(delete ? l10n.shellDeletePermanently : l10n.shellArchive),
        content: Text(delete ? l10n.shellDeleteNoUndo : l10n.shellArchiveStopsTurn),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(l10n.commonCancel)),
          FilledButton(
            style: delete
                ? FilledButton.styleFrom(backgroundColor: scheme.error, foregroundColor: scheme.onError)
                : null,
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(delete ? l10n.shellDeletePermanently : l10n.shellArchive),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    var done = 0;
    try {
      final controller = ref.read(agentSessionsProvider(cwd).notifier);
      for (final session in targets) {
        try {
          await controller.remove(session, delete: delete);
          done++;
        } catch (_) {}
      }
      if (!mounted) return;
      ref.invalidate(agentSessionsProvider);
      unawaited(ref.read(agentSessionsProvider(cwd).notifier).refresh());
      ref.read(agentDrawerSelectionProvider.notifier).end();
      final messenger = ScaffoldMessenger.maybeOf(context);
      if (done == 0) {
        _toast(messenger, delete ? l10n.shellDeleteFailed : l10n.shellArchiveFailed);
      } else {
        messenger?.showBriefNotice(delete ? l10n.shellChatsDeleted(done) : l10n.shellChatsArchived(done));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final backend = ref.watch(activeAgentBackendProvider);
    final selected = ref.watch(agentDrawerSelectionProvider) ?? const <String>{};
    final view = ref.watch(agentDrawerViewProvider);
    final history = ref.watch(agentHistoryFoldersProvider.select((s) => s.selected));
    final cwd = history == null ? ref.watch(selectedWorkspaceProvider)?.path : null;
    final visible = ref.watch(agentSessionRowsProvider(cwd));
    final live = ref.watch(agentDrawerLiveSessionsProvider);
    final (canArchive, canDelete) = ref.watch(
      agentBackendsProvider.select((snapshot) {
        final info = snapshot.value?.backends.where((b) => b.id == backend).firstOrNull;
        final ready = info != null && info.installed;
        return (
          ready && backend == 'codex' && info.canArchiveSessions,
          ready && backend == 'claude' && info.canDeleteSessions,
        );
      }),
    );

    final byId = {for (final row in visible) row.session.id: row};
    final ids = [
      for (final id in selected)
        if (byId.containsKey(id)) id,
    ];
    final removable = [
      for (final id in ids)
        if (byId[id] case final row? when !row.current && !live.containsKey(id)) row.session,
    ];
    final none = ids.isEmpty;
    final allPinned = !none && ids.every(view.isPinned);

    Widget actionKey({
      required IconData icon,
      required String label,
      required VoidCallback? onTap,
      bool destructive = false,
      bool busy = false,
    }) {
      final theme = Theme.of(context);
      final on = onTap != null;
      final color = destructive ? theme.colorScheme.error : theme.colorScheme.onSurface;
      return Expanded(
        child: Semantics(
          button: true,
          enabled: on,
          label: label,
          onTap: onTap,
          excludeSemantics: true,
          child: AnimatedOpacity(
            opacity: on ? 1 : 0.38,
            duration: AppMotion.of(context, AppMotion.quick),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onTap,
                customBorder: Squircle.border(AppShape.md),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: SelectionActionBar.keyHeight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (busy)
                        SizedBox.square(dimension: 22, child: CircularProgressIndicator(strokeWidth: 2, color: color))
                      else
                        Icon(icon, size: 22, color: color),
                      const SizedBox(height: 2),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall?.copyWith(color: color, fontSize: 11, height: 1.2),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          actionKey(
            icon: AppIcons.moveToFolder,
            label: l10n.shellMoveToFolder,
            onTap: none || _busy ? null : () => unawaited(moveAgentSessionsToFolderFlow(context, ref, ids)),
          ),
          const SizedBox(width: 8),
          actionKey(
            icon: allPinned ? AppIcons.pinActive : AppIcons.pin,
            label: allPinned ? l10n.shellUnpin : l10n.commonPin,
            onTap: none || _busy ? null : () => unawaited(_bulkPin(ids, allPinned)),
          ),
          const SizedBox(width: 8),
          if (canArchive)
            actionKey(
              icon: AppIcons.archive,
              label: l10n.shellArchive,
              busy: _busy,
              onTap: removable.isEmpty || _busy
                  ? null
                  : () => unawaited(_bulkRemove(removable, delete: false, cwd: cwd)),
            )
          else
            actionKey(
              icon: AppIcons.hideSecret,
              label: l10n.commonHide,
              onTap: removable.isEmpty || _busy ? null : () => unawaited(_bulkHide([for (final s in removable) s.id])),
            ),
          if (canDelete) ...[
            const SizedBox(width: 8),
            actionKey(
              icon: AppIcons.delete,
              label: _busy ? l10n.shellDeletingChats : l10n.commonDelete,
              destructive: true,
              busy: _busy,
              onTap: removable.isEmpty || _busy
                  ? null
                  : () => unawaited(_bulkRemove(removable, delete: true, cwd: cwd)),
            ),
          ],
        ],
      ),
    );
  }
}

enum _AgentSessionSheetAction { pin, rename, folder, share, select, archive, hide, delete }

String _disableLabel(L10n l10n, AgentSessionActionDisable reason, {required bool forRename}) => switch (reason) {
  AgentSessionActionDisable.openFirst => forRename ? l10n.agentActionRenameOpenFirst : l10n.agentActionShareOpenFirst,
  AgentSessionActionDisable.emptyContent => l10n.agentActionShareEmpty,
  AgentSessionActionDisable.unsupported =>
    forRename ? l10n.agentActionRenameUnsupported : l10n.agentActionDeleteUnsupported,
  AgentSessionActionDisable.hostOnly => l10n.agentActionArchiveHostOnly,
  AgentSessionActionDisable.currentChat => l10n.agentActionCurrentChat,
  AgentSessionActionDisable.running => l10n.agentActionSessionRunning,
  AgentSessionActionDisable.disconnected => l10n.agentActionDisconnected,
};

/// DSH-aligned bottom action sheet for long-pressing one external-agent
/// session in the drawer: Pin, Rename, Move to folder, Share, Multi-select,
/// Archive (plus Hide from list for backends without remote archiving), and
/// Permanent delete — with unsupported or unavailable items disabled and
/// explained inline.
Future<void> showAgentSessionActionSheet(
  BuildContext context,
  WidgetRef ref, {
  required AgentSessionRow row,
  required String title,
  required bool isPinned,
  required bool inFolder,
  required bool isLive,
  required bool connected,
  required bool canArchiveBackend,
  required bool canDeleteBackend,
  required Future<void> Function()? onRename,
  required Future<void> Function() onTogglePin,
  required Future<void> Function() onMoveToFolder,
  required VoidCallback onStartSelect,
  required Future<void> Function() onHide,
  required Future<void> Function() onArchive,
  required Future<void> Function() onDelete,
}) async {
  final chatView = row.current ? ref.read(agentChatProvider) : null;
  final currentMatches = chatView != null && chatView.sessionId == row.session.id;
  final availability = resolveAgentSessionMenuAvailability(
    isCurrent: row.current,
    isLive: isLive,
    connected: connected,
    hasRenameAction: onRename != null,
    currentHasMessages: currentMatches && chatView.items.isNotEmpty,
    canArchiveBackend: canArchiveBackend,
    canDeleteBackend: canDeleteBackend,
  );

  final action = await showAppSheet<_AgentSessionSheetAction>(
    context,
    isScrollControlled: true,
    builder: (sheet) {
      final l10n = sheet.l10n;
      final errorColor = Theme.of(sheet).colorScheme.error;
      final deleteEnabled = availability.delete == null;
      return SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.8),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SheetHeader(title),
                SheetGroup(
                  children: [
                    ListTile(
                      leading: Icon(isPinned ? AppIcons.pinActive : AppIcons.pin),
                      title: Text(isPinned ? l10n.shellUnpin : l10n.commonPin),
                      onTap: () => Navigator.pop(sheet, _AgentSessionSheetAction.pin),
                    ),
                    ListTile(
                      enabled: availability.rename == null,
                      leading: const Icon(AppIcons.rename),
                      title: Text(l10n.commonRename),
                      subtitle: availability.rename == null
                          ? null
                          : Text(_disableLabel(l10n, availability.rename!, forRename: true)),
                      onTap: availability.rename == null
                          ? () => Navigator.pop(sheet, _AgentSessionSheetAction.rename)
                          : null,
                    ),
                    ListTile(
                      leading: const Icon(AppIcons.moveToFolder),
                      title: Text(inFolder ? l10n.shellMoveToOtherFolder : l10n.shellMoveToFolder),
                      onTap: () => Navigator.pop(sheet, _AgentSessionSheetAction.folder),
                    ),
                    ListTile(
                      enabled: availability.share == null,
                      leading: const Icon(AppIcons.share),
                      title: Text(l10n.commonShare),
                      subtitle: availability.share == null
                          ? null
                          : Text(_disableLabel(l10n, availability.share!, forRename: false)),
                      onTap: availability.share == null
                          ? () => Navigator.pop(sheet, _AgentSessionSheetAction.share)
                          : null,
                    ),
                    ListTile(
                      leading: const Icon(AppIcons.multiSelect),
                      title: Text(l10n.shellMultiSelect),
                      onTap: () => Navigator.pop(sheet, _AgentSessionSheetAction.select),
                    ),
                    ListTile(
                      enabled: availability.archive == null,
                      leading: const Icon(AppIcons.archive),
                      title: Text(l10n.shellArchive),
                      subtitle: Text(
                        availability.archive == null
                            ? l10n.shellArchiveStopsTurn
                            : _disableLabel(l10n, availability.archive!, forRename: false),
                      ),
                      onTap: availability.archive == null
                          ? () => Navigator.pop(sheet, _AgentSessionSheetAction.archive)
                          : null,
                    ),
                    if (availability.showHide)
                      ListTile(
                        enabled: availability.hide == null,
                        leading: const Icon(AppIcons.hideSecret),
                        title: Text(l10n.agentActionHideFromList),
                        subtitle: Text(
                          availability.hide == null
                              ? l10n.agentActionHideLocalHint
                              : _disableLabel(l10n, availability.hide!, forRename: false),
                        ),
                        onTap: availability.hide == null
                            ? () => Navigator.pop(sheet, _AgentSessionSheetAction.hide)
                            : null,
                      ),
                    ListTile(
                      enabled: deleteEnabled,
                      leading: Icon(AppIcons.delete, color: deleteEnabled ? errorColor : null),
                      title: Text(l10n.shellDeletePermanently, style: TextStyle(color: deleteEnabled ? errorColor : null)),
                      subtitle: Text(
                        deleteEnabled
                            ? l10n.shellDeleteNoUndo
                            : _disableLabel(l10n, availability.delete!, forRename: false),
                      ),
                      onTap: deleteEnabled ? () => Navigator.pop(sheet, _AgentSessionSheetAction.delete) : null,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      );
    },
  );
  if (!context.mounted || action == null) return;
  switch (action) {
    case _AgentSessionSheetAction.pin:
      await onTogglePin();
    case _AgentSessionSheetAction.rename:
      await onRename?.call();
    case _AgentSessionSheetAction.folder:
      await onMoveToFolder();
    case _AgentSessionSheetAction.share:
      final latest = ref.read(agentChatProvider);
      if (latest.sessionId != row.session.id || latest.items.isEmpty) return;
      await shareAgentConversation(
        context,
        title: title,
        items: latest.items,
        turns: latest.turns,
        transcript: latest.transcript,
        model: latest.model,
        agentSessionKey: latest.session?.key,
      );
    case _AgentSessionSheetAction.select:
      onStartSelect();
    case _AgentSessionSheetAction.hide:
      await onHide();
    case _AgentSessionSheetAction.archive || _AgentSessionSheetAction.delete:
      final delete = action == _AgentSessionSheetAction.delete;
      final l10n = context.l10n;
      final scheme = Theme.of(context).colorScheme;
      final confirmed = await showAppDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
          content: Text(delete ? l10n.shellDeleteNoUndo : l10n.shellArchiveStopsTurn),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialog), child: Text(l10n.commonCancel)),
            FilledButton(
              style: delete
                  ? FilledButton.styleFrom(backgroundColor: scheme.error, foregroundColor: scheme.onError)
                  : null,
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(delete ? l10n.shellDeletePermanently : l10n.shellArchive),
            ),
          ],
        ),
      );
      if (confirmed == true && context.mounted) await (delete ? onDelete() : onArchive());
  }
}
