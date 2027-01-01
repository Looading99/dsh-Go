// The drawer's workspace switcher: one quiet row above the conversations
// (「全部对话 ⌄」 / 「dsh-app ⌄」) that opens a sheet of the host's workspaces —
// pinned first, then groups, then the rest — with 「添加工作区」 and
// 「管理工作区」. Picking one filters the drawer and new conversations start
// there (official sidebar: `dsh-client-ui-workspace`).

import 'package:dsh_client/dsh_client.dart' show Workspace;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../feel/feel.dart';
import '../../l10n/l10n.dart';
import '../../state/agent_backend_state.dart';
import '../../state/agent_known_state.dart' show knownAgentsProvider;
import '../../state/agent_saved_folders_state.dart';
import '../../state/connection_state.dart';
import '../../state/drawer_view_state.dart';
import '../../state/session_search.dart' show folderLabel;
import '../../state/sessions_state.dart';
import '../../state/workspaces_state.dart';
import '../chat/agent/agent_mark.dart';
import '../common/app_sheet.dart';
import '../common/empty_view.dart';
import '../common/list_page_row.dart';
import '../common/row_marks.dart';
import '../common/search_capsule.dart';
import '../common/sheet_title_bar.dart';
import '../theme/app_icons.dart';
import '../theme/theme.dart';
import 'workspace_actions.dart';
import 'workspace_format.dart';

/// Includes directories from the current agent's history or locally saved
/// folders on agents-only hosts (which have no DSH workspace registry).
bool hasAgentFolders(WidgetRef ref) {
  if (ref.watch(activeAgentBackendProvider) == null) return false;
  if (ref.watch(agentHistoryFoldersProvider.select((s) => s.counts.isNotEmpty || s.selected != null))) return true;
  if (ref.watch(agentSavedFoldersProvider.select((paths) => paths.isNotEmpty))) return true;
  return ref.watch(activeConnectionProvider.select((c) => c.value != null && !c.value!.hasDsh));
}

/// The row in the drawer. Hidden until the host's workspace list arrives
/// (or on an agents-only host with folder browsing / history).
class WorkspaceSwitcher extends ConsumerWidget {
  const WorkspaceSwitcher({super.key, required this.onManage});

  /// Opens the management page (the drawer closes behind it).
  final VoidCallback onManage;

  /// Row height; the label sits on the drawer's 20 text line, the pressed
  /// highlight on its 10 edge line.
  static const height = 36.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final agentFolders = hasAgentFolders(ref);
    final agentPath = agentFolders ? ref.watch(agentHistoryFoldersProvider.select((s) => s.selected)) : null;
    final ready = agentFolders || ref.watch(workspacesProvider.select((s) => s.ready));
    final scope = !ready && ref.watch(activeAgentBackendProvider) == null ? ref.watch(drawerScopeProvider) : null;
    final retained = scope?.readOnly == true ? scope : null;
    if (!ready && retained == null) return const SizedBox(width: double.infinity);
    final selected = ref.watch(selectedWorkspaceProvider);
    final theme = Theme.of(context);
    final tertiary = DshColors.of(context).textTertiary;
    final retainedLabel = retained?.workspaceLabel;
    final label = agentPath != null
        ? folderLabel(agentPath) ?? agentPath
        : retainedLabel != null
        ? retainedLabel == 'default-workspace'
              ? defaultWorkspaceTitle
              : retainedLabel
        : selected == null
        ? l10n.remoteWorkspaceAllChats
        : workspaceTitle(selected);
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Semantics(
          button: true,
          enabled: ready,
          label: l10n.remoteWorkspaceSwitcherSemantics(label),
          excludeSemantics: true,
          child: InkWell(
            onTap: ready ? () => showWorkspaceSheet(context, onManage: onManage) : null,
            customBorder: Squircle.border(AppShape.md),
            child: SizedBox(
              height: height,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      agentPath == null && selected == null && retained?.scoped != true
                          ? AppIcons.conversations
                          : AppIcons.workspace,
                      size: 18,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(AppIcons.expand, size: 18, color: tertiary),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _SheetAction { add, manage }

/// 「工作区」: 全部对话, the host's workspaces, 「添加工作区」, 「管理工作区」.
Future<void> showWorkspaceSheet(BuildContext context, {required VoidCallback onManage}) async {
  final action = await showAppSheet<_SheetAction>(
    context,
    isScrollControlled: true,
    builder: (_) => const WorkspaceSheet(),
  );
  if (!context.mounted) return;
  switch (action) {
    case _SheetAction.add:
      final conn = ProviderScope.containerOf(context, listen: false).read(activeConnectionProvider).value;
      if (conn != null && !conn.hasDsh) {
        await addAgentFolder(context);
      } else {
        await addWorkspace(context);
      }
    case _SheetAction.manage:
      onManage();
    case null:
      break;
  }
}

class WorkspaceSheet extends ConsumerStatefulWidget {
  const WorkspaceSheet({super.key});

  @override
  ConsumerState<WorkspaceSheet> createState() => _WorkspaceSheetState();
}

class _WorkspaceSheetState extends ConsumerState<WorkspaceSheet> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final conn = ref.watch(activeConnectionProvider).value;
    final hasDsh = conn?.hasDsh ?? true;
    final workspaces = hasDsh ? ref.watch(workspacesProvider.select((s) => s.workspaces)) : const <Workspace>[];
    final workspacesReady = hasDsh && ref.watch(workspacesProvider.select((s) => s.ready));
    final history = hasAgentFolders(ref) ? ref.watch(agentHistoryFoldersProvider) : null;
    final savedFolders = !hasDsh ? ref.watch(agentSavedFoldersProvider) : const <String>[];
    final historyFolders = [
      if (history != null)
        for (final path in history.counts.keys)
          if (!workspaces.any((w) => sameWorkspacePath(w.path, path)) &&
              !savedFolders.any((saved) => sameWorkspacePath(saved, path)))
            path,
    ];
    final searchable = workspaces.length + savedFolders.length + historyFolders.length >= 5 || _search.text.isNotEmpty;
    final query = _search.text.trim().toLowerCase();
    final filteredSaved = [
      for (final path in savedFolders)
        if (query.isEmpty ||
            path.toLowerCase().contains(query) ||
            (folderLabel(path)?.toLowerCase().contains(query) ?? false))
          path,
    ];
    if (query.isNotEmpty) {
      historyFolders.removeWhere(
        (path) => !path.toLowerCase().contains(query) && !(folderLabel(path)?.toLowerCase().contains(query) ?? false),
      );
    }
    var sections = hasDsh ? ref.watch(workspaceSectionsProvider) : const <WorkspaceSection>[];
    final selected = hasDsh ? ref.watch(selectedWorkspaceProvider)?.workspaceId : null;
    final counts = hasDsh ? ref.watch(workspaceCountsProvider) : const <String, int>{};
    final total = hasDsh ? ref.watch(sessionsProvider.select((s) => s.value?.length ?? 0)) : 0;
    final local = conn?.isLocal ?? true;
    final scope = history == null ? null : ref.watch(agentHistoryScopeProvider);
    final backend = scope?.backend;
    final label = backend == null
        ? null
        : (ref.exists(agentBackendsProvider)
                  ? ref.watch(agentBackendsProvider).value?.backends.where((b) => b.id == backend).firstOrNull?.label
                  : null) ??
              ref.watch(knownAgentsProvider.select((a) => a.where((e) => e.id == backend).firstOrNull?.label)) ??
              backend;
    final prefs = ref.read(workspacePrefsProvider.notifier);

    if (query.isNotEmpty && hasDsh) {
      // Filtering before grouping could reorder groups. Pinned rows still match their saved group.
      final groups = ref.watch(workspacePrefsProvider.select((p) => p.groups));
      bool matches(String? text) => text?.toLowerCase().contains(query) ?? false;
      final filtered = <WorkspaceSection>[];
      for (final section in sections) {
        final items = [
          for (final w in section.items)
            if (matches(workspaceTitle(w)) ||
                matches(w.path) ||
                matches(displayPath(w.path, local: local)) ||
                matches(groups[w.workspaceId]))
              w,
        ];
        if (items.isNotEmpty) filtered.add(WorkspaceSection(section.kind, section.title, items));
      }
      sections = filtered;
    }

    void pick(String? id) {
      if (history != null) ref.read(agentHistoryFoldersProvider.notifier).select(null);
      if (hasDsh) prefs.select(id);
      Navigator.of(context).pop();
    }

    void pickAgentFolder(String path) {
      if (scope != null && ref.read(agentHistoryScopeProvider) != scope) return;
      ref.read(agentHistoryFoldersProvider.notifier).select(path);
      Navigator.of(context).pop();
    }

    const margin = EdgeInsets.fromLTRB(SheetTitleBar.inset, 0, SheetTitleBar.inset, 12);
    final height = MediaQuery.sizeOf(context).height * 0.8;
    return SafeArea(
      top: false,
      minimum: EdgeInsets.only(bottom: searchable ? MediaQuery.viewInsetsOf(context).bottom : 0),
      child: ConstrainedBox(
        // Keep the field still as the result list shrinks.
        constraints: BoxConstraints(minHeight: searchable ? height : 0, maxHeight: height),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SheetTitleBar(l10n.remoteWorkspace),
              if (searchable)
                Padding(
                  padding: margin,
                  child: SearchCapsule(
                    controller: _search,
                    hint: MaterialLocalizations.of(context).searchFieldLabel,
                    onChanged: (_) => setState(() {}),
                    onClear: () => setState(_search.clear),
                  ),
                ),
              if (query.isEmpty)
                SheetGroup(
                  margin: margin,
                  children: [
                    _ChoiceRow(
                      icon: AppIcons.conversations,
                      title: hasDsh ? l10n.remoteWorkspaceAllChats : l10n.viewEmptyHostDefaultDirectory,
                      count: total,
                      selected: history?.selected == null && selected == null,
                      onTap: () => pick(null),
                    ),
                  ],
                )
              else if (sections.isEmpty && filteredSaved.isEmpty && historyFolders.isEmpty)
                EmptyView(
                  icon: AppIcons.noResults,
                  title: l10n.botsNoResults,
                  compact: true,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                ),
              for (final section in sections)
                SheetGroup(
                  title: section.title,
                  margin: margin,
                  children: [
                    for (final w in section.items)
                      _ChoiceRow(
                        icon: AppIcons.workspace,
                        title: workspaceTitle(w),
                        subtitle: displayPath(w.path, local: local),
                        count: counts[w.workspaceId] ?? 0,
                        selected: history?.selected != null
                            ? sameWorkspacePath(history!.selected!, w.path)
                            : selected == w.workspaceId,
                        onTap: () => pick(w.workspaceId),
                        onLongPress: feelPress(() => showWorkspaceActions(context, w)),
                      ),
                  ],
                ),
              if (filteredSaved.isNotEmpty)
                SheetGroup(
                  margin: margin,
                  children: [
                    for (final path in filteredSaved)
                      _ChoiceRow(
                        icon: AppIcons.workspace,
                        title: folderLabel(path) ?? path,
                        subtitle: path,
                        count: history?.counts[path] ?? 0,
                        selected: history?.selected != null && sameWorkspacePath(history!.selected!, path),
                        onTap: () => pickAgentFolder(path),
                        onLongPress: feelPress(() => removeAgentFolder(context, path)),
                      ),
                  ],
                ),
              if (historyFolders.isNotEmpty && history != null && backend != null && label != null)
                SheetGroup(
                  title: l10n.agentBackendHistoryTitle(label),
                  margin: margin,
                  children: [
                    for (final path in historyFolders)
                      _ChoiceRow(
                        leading: AgentMark(id: backend, label: label, size: 24),
                        title: folderLabel(path) ?? path,
                        subtitle: path,
                        count: history.counts[path]!,
                        selected: history.selected != null && sameWorkspacePath(history.selected!, path),
                        onTap: () => pickAgentFolder(path),
                      ),
                  ],
                ),
              if (workspacesReady || (!hasDsh && conn != null))
                SheetGroup(
                  margin: margin,
                  children: [
                    ListPageRow(
                      icon: AppIcons.newFolder,
                      title: l10n.remoteWorkspaceAdd,
                      chevron: false,
                      onTap: () => Navigator.of(context).pop(_SheetAction.add),
                    ),
                    if (workspacesReady && workspaces.isNotEmpty)
                      ListPageRow(
                        icon: AppIcons.configure,
                        title: l10n.remoteWorkspaceManage,
                        onTap: () => Navigator.of(context).pop(_SheetAction.manage),
                      ),
                  ],
                ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}

/// A row of the switcher: glyph, title (+ path), conversation count, and a
/// check on the one shown.
class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    this.icon,
    this.leading,
    required this.title,
    required this.count,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.onLongPress,
  });

  final IconData? icon;
  final Widget? leading;
  final String title;
  final String? subtitle;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: GestureDetector(
        onLongPress: onLongPress,
        child: ListPageRow(
          icon: icon,
          leading: leading,
          title: title,
          subtitle: subtitle,
          meta: count == 0 ? null : '$count',
          // The ✓'s ink ends on the edge 「管理工作区」's › ends on.
          trailing: RowCheck(visible: selected),
          onTap: onTap,
        ),
      ),
    );
  }
}
