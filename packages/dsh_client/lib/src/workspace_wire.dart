/// Wire compatibility for the Host's `workspaceFiles` service.
///
/// Host 0.4.0-rc.1 replaced the flat `path` argument with
/// `location: {path, hostId?}` and requires an absolute `path`. Older Hosts
/// only accept the flat form. These helpers try the old shape first, switch
/// once after a genuine argument-shape refusal, then remember the accepted
/// shape for this client. A relative path is resolved from the Session's cwd
/// only when the Host demands an absolute path.
library;

import 'dart:async';

import 'deliverables.dart' show resolveSessionPath;
import 'errors.dart';
import 'session_api.dart';

enum WorkspaceFilesWire { legacy, location }

/// One client's remembered `workspaceFiles` wire generation and session cwds.
class WorkspaceFilesWireState {
  WorkspaceFilesWire mode = WorkspaceFilesWire.legacy;

  final Map<String, String> _sessionCwds = {};
  bool _sessionsLoaded = false;
  Future<void>? _loadingSessions;

  Future<String?> sessionCwd(DshClient client, String sessionId) async {
    final known = _sessionCwds[sessionId];
    if (known != null) return known;
    if (!_sessionsLoaded) {
      final pending = _loadingSessions ??= _loadSessions(client);
      try {
        await pending;
      } catch (_) {
        return null;
      }
    }
    return _sessionCwds[sessionId];
  }

  Future<void> _loadSessions(DshClient client) async {
    try {
      final sessions = await client.listSessions();
      for (final session in sessions) {
        final cwd = session.cwd;
        if (session.sessionId.isNotEmpty && cwd != null && cwd.isNotEmpty) {
          _sessionCwds[session.sessionId] = cwd;
        }
      }
      _sessionsLoaded = true;
    } finally {
      _loadingSessions = null;
    }
  }
}

final Expando<WorkspaceFilesWireState> _states = Expando<WorkspaceFilesWireState>('workspaceFilesWire');

WorkspaceFilesWireState workspaceFilesWireState(DshClient client) => _states[client] ??= WorkspaceFilesWireState();

/// Whether [path] is absolute in one of the Host's accepted syntaxes.
bool isWorkspaceAbsolutePath(String path) =>
    path.startsWith('/') || path.startsWith(r'\\') || RegExp(r'^[A-Za-z]:[\\/]').hasMatch(path);

/// Whether [error] is the Host refusing the shape of a `workspaceFiles` target
/// argument (`path` vs `location`) rather than a missing service or another
/// invalid argument. The Gateway validates shapes before resolving the Session.
bool isWorkspaceFilesShapeError(Object error, String endpoint) {
  if (error is! DshRemoteException || error.code != 'gateway/arguments-invalid') return false;
  final at = error.details['endpoint'];
  if (at is String && at.isNotEmpty && at != endpoint) return false;
  final message = error.message;
  for (final field in const ['location', 'path']) {
    if (message.contains('missing "$field"') || message.contains('unexpected "$field"')) return true;
  }
  return false;
}

/// The `workspaceFiles` wire arguments for [path] under [mode].
Map<String, Object?> workspaceFilesArgs(
  String sessionId,
  String path,
  WorkspaceFilesWire mode, {
  Map<String, Object?> extra = const {},
}) => {
  'workspaceFileScopeId': sessionId,
  if (mode == WorkspaceFilesWire.location) 'location': {'path': path} else 'path': path,
  ...extra,
};

/// The target path sent on the wire. Legacy `list`/`changes` callers used `.`
/// for the workspace root; location-mode paths must be absolute instead.
Future<String> workspaceFilesWirePath(
  DshClient client,
  WorkspaceFilesWireState state,
  WorkspaceFilesWire mode,
  String sessionId,
  String path, {
  bool rootDot = false,
}) async {
  if (mode == WorkspaceFilesWire.legacy) return rootDot && path.isEmpty ? '.' : path;
  if (isWorkspaceAbsolutePath(path)) return path;
  final cwd = await state.sessionCwd(client, sessionId);
  if (cwd != null && cwd.startsWith('/')) return resolveSessionPath(path, cwd: cwd);
  // Without a POSIX cwd, let the Host answer the invalid path.
  return path;
}

/// Runs one unary `workspaceFiles/<method>` call, switching argument shapes
/// once if the Host does not know the current one.
Future<Object?> callWorkspaceFiles(
  DshClient client,
  String endpoint,
  String sessionId,
  String path, {
  Map<String, Object?> extra = const {},
  bool rootDot = false,
}) async {
  final state = workspaceFilesWireState(client);
  var mode = state.mode;
  var wirePath = await workspaceFilesWirePath(client, state, mode, sessionId, path, rootDot: rootDot);
  var switched = false;
  for (;;) {
    try {
      final value = await client.rpc.call(endpoint, workspaceFilesArgs(sessionId, wirePath, mode, extra: extra));
      state.mode = mode;
      return value;
    } on DshRemoteException catch (error) {
      if (!switched && isWorkspaceFilesShapeError(error, endpoint)) {
        switched = true;
        mode = mode == WorkspaceFilesWire.location ? WorkspaceFilesWire.legacy : WorkspaceFilesWire.location;
        state.mode = mode;
        wirePath = await workspaceFilesWirePath(client, state, mode, sessionId, path, rootDot: rootDot);
        continue;
      }
      rethrow;
    }
  }
}
