// Local drawer organization for external agents: per-(host, backend) folders,
// pins, sort order, multi-select, hidden IDs, and archived catalog lookup.
// Reuses [DrawerFolder] and [DrawerSort] from drawer_view_state.dart while
// staying completely isolated from DSH's own drawer state.

import 'dart:async';
import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/widgets.dart' show StringCharacters;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import 'agent_backend_state.dart';
import 'drawer_view_state.dart' show DrawerFolder, DrawerSort, DrawerViewController;
import 'hosts_state.dart' show HostRef;

/// Whether [backend] can list archived conversations from the Host.
bool agentSupportsArchivedCatalog(String? backend) => backend == 'acp:agy' || backend == 'acp:dsh';

/// Stored view of one external agent on one host: folders, pins and sort order.
class AgentDrawerView {
  const AgentDrawerView({
    this.loaded = false,
    this.folders = const [],
    this.pinnedIds = const [],
    this.sort = DrawerSort.activity,
  });

  factory AgentDrawerView.fromJson(Object? json) {
    final map = json is Map ? json : const {};
    final folders = map['folders'];
    final pinned = map['pinned'];
    final seenFolders = <String>{};
    final seenPinned = <String>{};
    return AgentDrawerView(
      loaded: true,
      folders: [
        if (folders is List)
          for (final raw in folders)
            if (DrawerFolder.fromJson(raw) case final f? when seenFolders.add(f.id)) f,
      ],
      pinnedIds: [
        if (pinned is List)
          for (final raw in pinned)
            if (raw is String && raw.isNotEmpty && seenPinned.add(raw)) raw,
      ],
      sort: map['sort'] == 'created' ? DrawerSort.created : DrawerSort.activity,
    );
  }

  final bool loaded;
  final List<DrawerFolder> folders;

  /// Pinned session IDs, most recently pinned first.
  final List<String> pinnedIds;
  final DrawerSort sort;

  Map<String, Object?> toJson() => {
    'folders': [for (final f in folders) f.toJson()],
    'pinned': pinnedIds,
    'sort': sort.name,
  };

  DrawerFolder? byId(String? id) {
    if (id == null) return null;
    for (final f in folders) {
      if (f.id == id) return f;
    }
    return null;
  }

  Map<String, String> get folderOf => {
    for (final f in folders)
      for (final id in f.sessionIds) id: f.id,
  };

  bool isPinned(String id) => pinnedIds.contains(id);

  AgentDrawerView copyWith({List<DrawerFolder>? folders, List<String>? pinnedIds, DrawerSort? sort}) => AgentDrawerView(
    loaded: loaded,
    folders: folders ?? this.folders,
    pinnedIds: pinnedIds ?? this.pinnedIds,
    sort: sort ?? this.sort,
  );
}

/// Manages [AgentDrawerView] for the active external agent on the active host.
class AgentDrawerViewController extends Notifier<AgentDrawerView> {
  String _key = '';
  Future<void> _loading = Future.value();
  int _seq = 0;

  static String keyFor({required HostRef host, String? sshTarget, String? backend}) =>
      'agent.drawer.view.v1.${jsonEncode([host.kind.name, host.id, sshTarget, backend])}';

  @override
  AgentDrawerView build() {
    final scope = ref.watch(agentHistoryScopeProvider);
    if (scope.backend == null) {
      _key = '';
      _loading = Future.value();
      return const AgentDrawerView(loaded: true);
    }
    final key = keyFor(host: scope.host, sshTarget: scope.sshTarget, backend: scope.backend);
    _key = key;
    _loading = _load(key);
    return const AgentDrawerView();
  }

  Future<void> ready() => _loading;

  Future<void> _load(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(key);
      if (!ref.mounted || _key != key || state.loaded) return;
      state = raw == null ? const AgentDrawerView(loaded: true) : AgentDrawerView.fromJson(jsonDecode(raw));
    } catch (_) {
      if (ref.mounted && _key == key && !state.loaded) state = const AgentDrawerView(loaded: true);
    }
  }

  Future<void> _update(AgentDrawerView Function(AgentDrawerView view) change, {bool Function()? isCurrent}) async {
    final loading = _loading;
    final key = _key;
    await loading;
    if (!ref.mounted || !identical(loading, _loading) || key.isEmpty || _key != key) return;
    if (isCurrent != null && !isCurrent()) return;
    final next = change(state);
    if (identical(next, state)) return;
    state = next;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, jsonEncode(next.toJson()));
    } catch (_) {}
  }

  String _newId() {
    final taken = {for (final f in state.folders) f.id};
    String id;
    do {
      id = 'af${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${(_seq++).toRadixString(36)}';
    } while (taken.contains(id));
    return id;
  }

  static String _clean(String name) => name.trim().characters.take(DrawerViewController.maxName).toString();

  static DrawerFolder _without(DrawerFolder folder, Set<String> ids) {
    final kept = [
      for (final id in folder.sessionIds)
        if (!ids.contains(id)) id,
    ];
    return kept.length == folder.sessionIds.length ? folder : folder.copyWith(sessionIds: kept);
  }

  Future<void> setSort(DrawerSort sort) => _update((view) => view.sort == sort ? view : view.copyWith(sort: sort));

  Future<String?> createFolder(
    String name, {
    int? tint,
    String? emoji,
    Iterable<String> sessionIds = const [],
    bool Function()? isCurrent,
  }) async {
    String? id;
    await _update((view) {
      final created = _newId();
      id = created;
      final members = sessionIds.toSet();
      return view.copyWith(
        folders: [
          DrawerFolder(id: created, name: _clean(name), tint: tint, emoji: emoji, sessionIds: members.toList()),
          for (final f in view.folders) _without(f, members),
        ],
      );
    }, isCurrent: isCurrent);
    return id;
  }

  Future<void> updateFolder(String id, {String? name, int? Function()? tint, String? Function()? emoji}) => _update(
    (view) => view.copyWith(
      folders: [
        for (final f in view.folders)
          if (f.id == id) f.copyWith(name: name == null ? null : _clean(name), tint: tint, emoji: emoji) else f,
      ],
    ),
  );

  Future<(DrawerFolder, int)?> deleteFolder(String id, {bool Function()? isCurrent}) async {
    (DrawerFolder, int)? removed;
    await _update((view) {
      final index = view.folders.indexWhere((f) => f.id == id);
      if (index < 0) return view;
      removed = (view.folders[index], index);
      return view.copyWith(folders: [...view.folders]..removeAt(index));
    }, isCurrent: isCurrent);
    return removed;
  }

  Future<void> restoreFolder(DrawerFolder folder, int index, {bool Function()? isCurrent}) => _update((view) {
    if (view.byId(folder.id) != null) return view;
    final members = folder.sessionIds.toSet();
    final others = [for (final f in view.folders) _without(f, members)];
    others.insert(index.clamp(0, others.length), folder);
    return view.copyWith(folders: others);
  }, isCurrent: isCurrent);

  Future<void> toggleCollapsed(String id) => _update(
    (view) => view.copyWith(
      folders: [
        for (final f in view.folders)
          if (f.id == id) f.copyWith(collapsed: !f.collapsed) else f,
      ],
    ),
  );

  Future<void> reorderFolders(int from, int to) => _update((view) {
    if (from < 0 || from >= view.folders.length || to < 0 || to > view.folders.length) return view;
    final next = [...view.folders];
    final moved = next.removeAt(from);
    next.insert(to > from ? to - 1 : to, moved);
    return view.copyWith(folders: next);
  });

  /// Moves [sessionIds] into [folderId] (null: out of any folder). Returns
  /// previous assignments for undo.
  Future<Map<String, String?>> moveSessions(Iterable<String> sessionIds, String? folderId) async {
    final ids = sessionIds.toList();
    final previous = <String, String?>{};
    await _update((view) {
      final current = view.folderOf;
      for (final id in ids) {
        previous[id] = current[id];
      }
      final set = ids.toSet();
      return view.copyWith(
        folders: [
          for (final f in view.folders)
            if (f.id == folderId)
              f.copyWith(sessionIds: [...ids, for (final id in f.sessionIds) if (!set.contains(id)) id])
            else
              _without(f, set),
        ],
      );
    });
    return previous;
  }

  Future<void> restoreAssignments(Map<String, String?> assignments) => _update((view) {
    final set = assignments.keys.toSet();
    final additions = <String, List<String>>{};
    for (final MapEntry(:key, :value) in assignments.entries) {
      if (value != null) (additions[value] ??= []).add(key);
    }
    return view.copyWith(
      folders: [
        for (final f in view.folders)
          if (additions[f.id] case final added?)
            f.copyWith(sessionIds: [...added, for (final id in f.sessionIds) if (!set.contains(id)) id])
          else
            _without(f, set),
      ],
    );
  });

  Future<void> pinSessions(Iterable<String> sessionIds) => _update((view) {
    final added = [
      for (final id in sessionIds)
        if (id.isNotEmpty) id,
    ];
    if (added.isEmpty) return view;
    final set = added.toSet();
    return view.copyWith(pinnedIds: [...added, for (final id in view.pinnedIds) if (!set.contains(id)) id]);
  });

  Future<void> unpinSessions(Iterable<String> sessionIds) => _update((view) {
    final set = sessionIds.toSet();
    final kept = [
      for (final id in view.pinnedIds)
        if (!set.contains(id)) id,
    ];
    return kept.length == view.pinnedIds.length ? view : view.copyWith(pinnedIds: kept);
  });

  Future<void> togglePin(String id) => state.isPinned(id) ? unpinSessions([id]) : pinSessions([id]);
}

final agentDrawerViewProvider = NotifierProvider<AgentDrawerViewController, AgentDrawerView>(
  AgentDrawerViewController.new,
);

/// Multi-select set for the active external agent's drawer list.
/// `null` means normal browsing; a non-null set means multi-select is active.
class AgentDrawerSelectionController extends Notifier<Set<String>?> {
  @override
  Set<String>? build() {
    ref.watch(agentHistoryScopeProvider);
    return null;
  }

  void start([String? initial]) => state = initial == null ? const {} : {initial};
  void end() => state = null;

  void toggle(String id) {
    final current = state;
    if (current == null) return;
    final next = {...current};
    next.contains(id) ? next.remove(id) : next.add(id);
    state = next;
  }

  void setAll(Iterable<String> ids) {
    if (state == null) return;
    state = ids.toSet();
  }

  void deselect(Iterable<String> ids) {
    final current = state;
    if (current == null || current.isEmpty) return;
    final remove = ids.toSet();
    final next = {
      for (final id in current)
        if (!remove.contains(id)) id,
    };
    if (next.length != current.length) state = next;
  }
}

final agentDrawerSelectionProvider = NotifierProvider<AgentDrawerSelectionController, Set<String>?>(
  AgentDrawerSelectionController.new,
);

/// SharedPreferences key for locally hidden session IDs of the active external agent.
final agentHiddenKeyProvider = Provider<String>((ref) {
  final (:host, :backend, :sshTarget, client: _) = ref.watch(agentHistoryScopeProvider);
  return 'agent.hidden.${jsonEncode([host.kind.name, host.id, sshTarget, backend])}';
});

final agentHiddenIdsProvider = FutureProvider.autoDispose.family<Set<String>, String>((ref, key) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getStringList(key)?.toSet() ?? const {};
});

/// Updates locally hidden session IDs for [key]. Returns true on success.
Future<bool> updateAgentHiddenIds(String key, Iterable<String> ids, {required bool hide}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final next = prefs.getStringList(key)?.toSet() ?? <String>{};
    if (hide) {
      next.addAll(ids);
    } else {
      next.removeAll(ids);
    }
    return next.isEmpty ? await prefs.remove(key) : await prefs.setStringList(key, next.toList());
  } catch (_) {
    return false;
  }
}

/// Archived sessions reported by the Host for `acp:agy` / `acp:dsh`.
final agentArchivedSessionsProvider = FutureProvider.autoDispose
    .family<List<AgentSessionSummary>, String?>((ref, cwd) async {
      final (:host, :backend, :client, sshTarget: _) = ref.watch(agentHistoryScopeProvider);
      if (client == null || !agentSupportsArchivedCatalog(backend)) return const [];
      final lang = appL10n.localeName.startsWith('zh') ? 'zh' : 'en';
      final sessions = await client.agentBackendSessions(backend!, cwd: cwd, lang: lang, archived: true);
      final sorted = [...sessions]
        ..sort((a, b) => (b.updatedAt ?? DateTime(0)).compareTo(a.updatedAt ?? DateTime(0)));
      return sorted;
    });

/// One grouped view of an external agent's visible session rows.
typedef AgentDrawerFolderSection<T> = ({DrawerFolder folder, List<T> items, Set<String> pinnedIds});

typedef AgentDrawerBlocks<T> = ({
  List<T> pinned,
  List<AgentDrawerFolderSection<T>> folders,
  List<T> unfiled,
});

DateTime? _validTime(DateTime? at) => at != null && at.millisecondsSinceEpoch > 0 ? at : null;

/// Groups and sorts [rows] according to [view] (folders, pins, sort order).
AgentDrawerBlocks<T> buildAgentDrawerBlocks<T>(
  List<T> rows,
  AgentDrawerView view, {
  required AgentSessionSummary Function(T row) sessionOf,
  required bool Function(T row) isCurrent,
}) {
  DateTime sortTime(T row) {
    final s = sessionOf(row);
    final chosen = view.sort == DrawerSort.created ? (_validTime(s.createdAt) ?? _validTime(s.updatedAt)) : _validTime(s.updatedAt);
    return chosen ?? (isCurrent(row) ? DateTime(9999) : DateTime(0));
  }

  final sorted = [...rows]..sort((a, b) => sortTime(b).compareTo(sortTime(a)));
  final byId = {for (final row in sorted) sessionOf(row).id: row};
  final pinOrder = {for (final (i, id) in view.pinnedIds.indexed) id: i};
  final folderOf = view.folderOf;

  int comparePinned(T a, T b) {
    final pa = pinOrder[sessionOf(a).id];
    final pb = pinOrder[sessionOf(b).id];
    if (pa != null && pb != null) return pa.compareTo(pb);
    if (pa != null) return -1;
    if (pb != null) return 1;
    return sortTime(b).compareTo(sortTime(a));
  }

  final folders = <AgentDrawerFolderSection<T>>[];
  final filed = <String>{};
  for (final folder in view.folders) {
    final members = <T>[];
    final memberPins = <String>{};
    for (final id in folder.sessionIds) {
      final row = byId[id];
      if (row == null || !filed.add(id)) continue;
      members.add(row);
      if (pinOrder.containsKey(id)) memberPins.add(id);
    }
    members.sort(comparePinned);
    folders.add((folder: folder, items: members, pinnedIds: memberPins));
  }

  final pinned = <T>[];
  final unfiled = <T>[];
  for (final row in sorted) {
    final id = sessionOf(row).id;
    if (filed.contains(id) || folderOf.containsKey(id) && byId.containsKey(id) && filed.contains(id)) continue;
    if (pinOrder.containsKey(id)) {
      pinned.add(row);
    } else {
      unfiled.add(row);
    }
  }
  pinned.sort(comparePinned);
  return (pinned: pinned, folders: folders, unfiled: unfiled);
}

/// Every session ID currently visible (skipping collapsed folders) for 「全选」.
List<String> agentSelectableIds<T>(
  AgentDrawerBlocks<T> blocks, {
  required String Function(T row) idOf,
}) => [
  for (final row in blocks.pinned) idOf(row),
  for (final section in blocks.folders)
    if (!section.folder.collapsed)
      for (final row in section.items) idOf(row),
  for (final row in blocks.unfiled) idOf(row),
];

/// Why an action in the external-agent session long-press sheet is unavailable.
enum AgentSessionActionDisable {
  openFirst,
  emptyContent,
  unsupported,
  hostOnly,
  currentChat,
  running,
  disconnected,
}

typedef AgentSessionMenuAvailability = ({
  AgentSessionActionDisable? rename,
  AgentSessionActionDisable? share,
  AgentSessionActionDisable? archive,
  AgentSessionActionDisable? hide,
  bool showHide,
  AgentSessionActionDisable? delete,
});

/// Computes enablement and disabled reasons for the DSH-aligned long-press
/// menu of one external-agent session.
AgentSessionMenuAvailability resolveAgentSessionMenuAvailability({
  required bool isCurrent,
  required bool isLive,
  required bool connected,
  required bool hasRenameAction,
  required bool currentHasMessages,
  required bool canArchiveBackend,
  required bool canDeleteBackend,
}) {
  final AgentSessionActionDisable? rename;
  if (hasRenameAction) {
    rename = null;
  } else if (!isCurrent) {
    rename = AgentSessionActionDisable.openFirst;
  } else if (!connected) {
    rename = AgentSessionActionDisable.disconnected;
  } else {
    rename = AgentSessionActionDisable.unsupported;
  }

  final AgentSessionActionDisable? share;
  if (!isCurrent) {
    share = AgentSessionActionDisable.openFirst;
  } else if (!currentHasMessages) {
    share = AgentSessionActionDisable.emptyContent;
  } else {
    share = null;
  }

  final AgentSessionActionDisable? archive;
  if (!canArchiveBackend) {
    archive = AgentSessionActionDisable.hostOnly;
  } else if (isCurrent) {
    archive = AgentSessionActionDisable.currentChat;
  } else if (isLive) {
    archive = AgentSessionActionDisable.running;
  } else if (!connected) {
    archive = AgentSessionActionDisable.disconnected;
  } else {
    archive = null;
  }

  final showHide = !canArchiveBackend;
  final AgentSessionActionDisable? hide;
  if (!showHide) {
    hide = null;
  } else if (isCurrent) {
    hide = AgentSessionActionDisable.currentChat;
  } else if (isLive) {
    hide = AgentSessionActionDisable.running;
  } else {
    hide = null;
  }

  final AgentSessionActionDisable? delete;
  if (!canDeleteBackend) {
    delete = AgentSessionActionDisable.unsupported;
  } else if (isCurrent) {
    delete = AgentSessionActionDisable.currentChat;
  } else if (isLive) {
    delete = AgentSessionActionDisable.running;
  } else if (!connected) {
    delete = AgentSessionActionDisable.disconnected;
  } else {
    delete = null;
  }

  return (rename: rename, share: share, archive: archive, hide: hide, showHide: showHide, delete: delete);
}
