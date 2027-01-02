import 'package:dsh_app/state/agent_drawer_view_state.dart';
import 'package:dsh_app/state/drawer_view_state.dart' show DrawerFolder, DrawerSort;
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

AgentSessionSummary _s(String id, {int? created, int? updated, bool archived = false}) => AgentSessionSummary(
  id: id,
  title: id,
  cwd: '/work',
  createdAt: created == null ? null : DateTime.fromMillisecondsSinceEpoch(created),
  updatedAt: updated == null ? null : DateTime.fromMillisecondsSinceEpoch(updated),
  archived: archived,
);

void main() {
  test('AgentDrawerView round-trips folders, pins, and sort order', () {
    const view = AgentDrawerView(
      loaded: true,
      folders: [
        DrawerFolder(id: 'f1', name: 'Work', tint: 2, sessionIds: ['s1', 's2']),
        DrawerFolder(id: 'f2', name: 'Notes', emoji: '📝', collapsed: true, sessionIds: ['s3']),
      ],
      pinnedIds: ['s2', 's4'],
      sort: DrawerSort.created,
    );
    final decoded = AgentDrawerView.fromJson(view.toJson());
    expect(decoded.loaded, isTrue);
    expect(decoded.sort, DrawerSort.created);
    expect(decoded.pinnedIds, ['s2', 's4']);
    expect(decoded.folders.map((f) => (f.id, f.name, f.collapsed)).toList(), [
      ('f1', 'Work', false),
      ('f2', 'Notes', true),
    ]);
    expect(decoded.folders[0].sessionIds, ['s1', 's2']);
    expect(decoded.folders[1].sessionIds, ['s3']);
  });

  test('buildAgentDrawerBlocks groups pins, folders, sorts by activity/created, and skips collapsed in selectable', () {
    final rows = [
      _s('s1', created: 1000, updated: 5000),
      _s('s2', created: 4000, updated: 2000),
      _s('s3', created: 3000, updated: 6000),
      _s('s4', created: 2000, updated: 3000),
      _s('s5', created: 5000, updated: 1000),
    ];
    const view = AgentDrawerView(
      loaded: true,
      folders: [
        DrawerFolder(id: 'f1', name: 'Open', sessionIds: ['s1', 's2']),
        DrawerFolder(id: 'f2', name: 'Closed', collapsed: true, sessionIds: ['s3']),
      ],
      pinnedIds: ['s2', 's4'],
      sort: DrawerSort.activity,
    );
    final blocks = buildAgentDrawerBlocks(rows, view, sessionOf: (s) => s, isCurrent: (_) => false);
    expect(blocks.pinned.map((s) => s.id), ['s4']);
    // Inside f1, s2 is pinned so it floats above s1 even though s1 has newer updatedAt.
    expect(blocks.folders[0].items.map((s) => s.id), ['s2', 's1']);
    expect(blocks.folders[0].pinnedIds, {'s2'});
    expect(blocks.folders[1].items.map((s) => s.id), ['s3']);
    expect(blocks.unfiled.map((s) => s.id), ['s5']);
    // Collapsed folder f2 (s3) is excluded from selectable IDs.
    expect(agentSelectableIds(blocks, idOf: (s) => s.id), ['s4', 's2', 's1', 's5']);

    // Sort by createdAt reverses order of unfiled items when both are unfiled.
    final byCreated = buildAgentDrawerBlocks(
      [_s('a', created: 1000, updated: 9000), _s('b', created: 5000, updated: 2000)],
      const AgentDrawerView(loaded: true, sort: DrawerSort.created),
      sessionOf: (s) => s,
      isCurrent: (_) => false,
    );
    expect(byCreated.unfiled.map((s) => s.id), ['b', 'a']);
  });

  test('agentSupportsArchivedCatalog and AgentSessionSummary.fromJson', () {
    expect(agentSupportsArchivedCatalog('acp:agy'), isTrue);
    expect(agentSupportsArchivedCatalog('acp:dsh'), isTrue);
    expect(agentSupportsArchivedCatalog('codex'), isFalse);
    expect(agentSupportsArchivedCatalog('claude'), isFalse);
    expect(agentSupportsArchivedCatalog(null), isFalse);

    final parsed = AgentSessionSummary.fromJson({
      'id': 's9',
      'title': 'Archived',
      'cwd': '/work',
      'createdAt': 1700000000000,
      'updatedAt': 1700000005000,
      'archived': true,
    });
    expect(parsed.createdAt?.millisecondsSinceEpoch, 1700000000000);
    expect(parsed.updatedAt?.millisecondsSinceEpoch, 1700000005000);
    expect(parsed.archived, isTrue);
  });

  test('resolveAgentSessionMenuAvailability maps capabilities and disabled reasons', () {
    // Current ACP session with messages: rename & share enabled; archive host-only; hide disabled (current); delete unsupported.
    final agyCurrent = resolveAgentSessionMenuAvailability(
      isCurrent: true,
      isLive: true,
      connected: true,
      hasRenameAction: true,
      currentHasMessages: true,
      canArchiveBackend: false,
      canDeleteBackend: false,
    );
    expect(agyCurrent.rename, isNull);
    expect(agyCurrent.share, isNull);
    expect(agyCurrent.archive, AgentSessionActionDisable.hostOnly);
    expect(agyCurrent.showHide, isTrue);
    expect(agyCurrent.hide, AgentSessionActionDisable.currentChat);
    expect(agyCurrent.delete, AgentSessionActionDisable.unsupported);

    // Non-current idle ACP session: share needs opening; hide enabled.
    final agyIdle = resolveAgentSessionMenuAvailability(
      isCurrent: false,
      isLive: false,
      connected: true,
      hasRenameAction: true,
      currentHasMessages: false,
      canArchiveBackend: false,
      canDeleteBackend: false,
    );
    expect(agyIdle.rename, isNull);
    expect(agyIdle.share, AgentSessionActionDisable.openFirst);
    expect(agyIdle.archive, AgentSessionActionDisable.hostOnly);
    expect(agyIdle.showHide, isTrue);
    expect(agyIdle.hide, isNull);
    expect(agyIdle.delete, AgentSessionActionDisable.unsupported);

    // Current session with no messages yet: share disabled as emptyContent.
    final emptyCurrent = resolveAgentSessionMenuAvailability(
      isCurrent: true,
      isLive: false,
      connected: true,
      hasRenameAction: false,
      currentHasMessages: false,
      canArchiveBackend: true,
      canDeleteBackend: false,
    );
    expect(emptyCurrent.rename, AgentSessionActionDisable.unsupported);
    expect(emptyCurrent.share, AgentSessionActionDisable.emptyContent);
    expect(emptyCurrent.archive, AgentSessionActionDisable.currentChat);
    expect(emptyCurrent.showHide, isFalse);

    // Codex non-current idle: archive enabled, no hide row, rename openFirst.
    final codexIdle = resolveAgentSessionMenuAvailability(
      isCurrent: false,
      isLive: false,
      connected: true,
      hasRenameAction: false,
      currentHasMessages: false,
      canArchiveBackend: true,
      canDeleteBackend: false,
    );
    expect(codexIdle.rename, AgentSessionActionDisable.openFirst);
    expect(codexIdle.archive, isNull);
    expect(codexIdle.showHide, isFalse);
    expect(codexIdle.delete, AgentSessionActionDisable.unsupported);

    // Claude non-current idle vs running vs disconnected.
    final claudeIdle = resolveAgentSessionMenuAvailability(
      isCurrent: false,
      isLive: false,
      connected: true,
      hasRenameAction: false,
      currentHasMessages: false,
      canArchiveBackend: false,
      canDeleteBackend: true,
    );
    expect(claudeIdle.delete, isNull);

    final claudeLive = resolveAgentSessionMenuAvailability(
      isCurrent: false,
      isLive: true,
      connected: true,
      hasRenameAction: false,
      currentHasMessages: false,
      canArchiveBackend: false,
      canDeleteBackend: true,
    );
    expect(claudeLive.delete, AgentSessionActionDisable.running);
    expect(claudeLive.hide, AgentSessionActionDisable.running);

    final claudeOffline = resolveAgentSessionMenuAvailability(
      isCurrent: false,
      isLive: false,
      connected: false,
      hasRenameAction: false,
      currentHasMessages: false,
      canArchiveBackend: false,
      canDeleteBackend: true,
    );
    expect(claudeOffline.delete, AgentSessionActionDisable.disconnected);
    expect(claudeOffline.hide, isNull);
  });
}
