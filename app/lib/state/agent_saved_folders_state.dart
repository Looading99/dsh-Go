import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'draft_store.dart' show chatDraftOwnerProvider;
import 'drawer_view_state.dart' show sameWorkspacePath;
import 'hosts_state.dart' show HostKind;

/// Folders manually pinned on agents-only hosts (which have no DSH workspace
/// registry). Stored locally per host (and SSH target) so they survive restarts.
class AgentSavedFoldersController extends Notifier<List<String>> {
  static const _prefix = 'agent_saved_folders_v1';

  String _key = '';
  int _seq = 0;

  @override
  List<String> build() {
    final (:host, :sshTarget) = ref.watch(chatDraftOwnerProvider);
    final key = host.kind == HostKind.ssh
        ? '$_prefix.${host.kind.name}.${host.id}@${sshTarget ?? 'unbound'}'
        : '$_prefix.${host.kind.name}.${host.id}';
    _key = key;
    final seq = ++_seq;
    unawaited(_load(key, seq));
    return const [];
  }

  Future<void> _load(String key, int seq) async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(key);
      if (!ref.mounted || _key != key || _seq != seq || raw == null) return;
      final decoded = jsonDecode(raw);
      if (decoded is! List) return;
      state = [
        for (final item in decoded)
          if (item is String && item.trim().isNotEmpty) item,
      ];
    } catch (_) {}
  }

  Future<void> add(String path) async {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return;
    final key = _key;
    ++_seq;
    final next = [
      trimmed,
      for (final existing in state)
        if (!sameWorkspacePath(existing, trimmed)) existing,
    ];
    state = next;
    await _save(key, next);
  }

  Future<void> remove(String path) async {
    final key = _key;
    ++_seq;
    final next = [
      for (final existing in state)
        if (!sameWorkspacePath(existing, path)) existing,
    ];
    state = next;
    await _save(key, next);
  }

  Future<void> _save(String key, List<String> paths) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (paths.isEmpty) {
        await prefs.remove(key);
      } else {
        await prefs.setString(key, jsonEncode(paths));
      }
    } catch (_) {}
  }
}

final agentSavedFoldersProvider = NotifierProvider<AgentSavedFoldersController, List<String>>(
  AgentSavedFoldersController.new,
);
