import 'dart:async';
import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';
import 'package:test/test.dart';

/// A Host that validates the exact `workspaceFiles` argument shape: the old
/// flat `path` (legacy) or 0.4.0-rc.1's `location: {path}` with absolute paths.
class _Host extends DshCarrier {
  _Host({required this.modern});

  final bool modern;
  final String cwd = '/root/work';
  final calls = <(String, Map<String, Object?>)>[];
  final links = <_Link>[];

  @override
  String get kind => 'memory';

  @override
  DshTracer? get tracer => null;

  @override
  Future<RpcResult> call(String endpoint, Map<String, Object?> args, {Duration? timeout}) async {
    calls.add((endpoint, args));
    if (endpoint == 'session/list') {
      return RpcOk({
        'items': [
          {'sessionId': 's1', 'cwd': cwd, 'updatedAt': 1},
        ],
      });
    }
    final rejected = _shapeRejection(endpoint, args, modern: modern);
    if (rejected != null) return RpcError(rejected);
    return switch (endpoint) {
      'workspaceFiles/list' => const RpcOk({
        'path': '',
        'entries': [
          {'name': 'a.txt', 'type': 'file', 'size': 1},
        ],
        'truncated': false,
      }),
      'workspaceFiles/read' => const RpcOk({
        'absolutePath': '/root/work/a.txt',
        'version': 'v1',
        'bytes': 1,
        'offset': 1,
        'text': 'a',
        'lines': 1,
        'eof': true,
      }),
      'workspaceFiles/stat' => const RpcOk({'absolutePath': '/root/work/a.txt', 'version': 'v1', 'bytes': 1}),
      'workspaceFiles/readBytes' => RpcOk({
        'absolutePath': '/root/work/a.txt',
        'version': 'v1',
        'bytes': 1,
        'offset': 0,
        'data': base64Encode([97]),
        'eof': true,
      }),
      _ => RpcError(DshRemoteException('gateway/not-found', 'missing', {'endpoint': endpoint})),
    };
  }

  @override
  Future<DshMuxLink> openLink(MuxOptions options) async {
    final link = _Link(this);
    links.add(link);
    return link;
  }

  @override
  Future<void> close() async {}
}

DshRemoteException? _shapeRejection(String endpoint, Map<String, Object?> args, {required bool modern}) {
  final hasLocation = args['location'] is Map;
  final hasPath = args.containsKey('path');
  if (modern) {
    if (!hasLocation || hasPath) {
      return DshRemoteException(
        'gateway/arguments-invalid',
        'typert gateway: $endpoint: args fields do not match the descriptor: missing "location"; unexpected "path"',
        {'endpoint': endpoint},
      );
    }
    final path = (args['location'] as Map)['path'];
    if (path is! String || !path.startsWith('/')) {
      return const DshRemoteException('gateway/bad-request', 'path must be an absolute path', {});
    }
    return null;
  }
  if (!hasPath || hasLocation) {
    return DshRemoteException(
      'gateway/arguments-invalid',
      'typert gateway: $endpoint: args fields do not match the descriptor: missing "path"; unexpected "location"',
      {'endpoint': endpoint},
    );
  }
  return null;
}

class _Link implements DshMuxLink {
  _Link(this.host);

  final _Host host;
  DshMuxFrameHandler? _onFrame;
  final opened = <(String, String, Map<String, Object?>)>[];
  final cancelled = <String>[];

  @override
  void start({required DshMuxFrameHandler onFrame, required DshMuxLossHandler onLost}) {
    _onFrame = onFrame;
  }

  @override
  void open(String streamId, String endpoint, Map<String, Object?> payload) {
    opened.add((streamId, endpoint, payload));
    if (endpoint == r'$events') {
      scheduleMicrotask(
        () => _onFrame?.call({
          'type': 'item',
          'streamId': streamId,
          'value': {
            'type': 'ready',
            'clientId': 'c1',
            'host': {'home': '/root'},
          },
        }),
      );
      return;
    }
    if (endpoint != 'workspaceFiles/changes') return;
    final raw = payload['args'];
    final args = raw is Map ? raw.cast<String, Object?>() : const <String, Object?>{};
    final rejected = _shapeRejection(endpoint, args, modern: host.modern);
    if (rejected != null) {
      scheduleMicrotask(
        () => _onFrame?.call({
          'type': 'error',
          'streamId': streamId,
          'error': {'code': rejected.code, 'message': rejected.message, 'details': rejected.details},
        }),
      );
      return;
    }
    scheduleMicrotask(
      () => _onFrame?.call({
        'type': 'item',
        'streamId': streamId,
        'value': {'kind': 'ready'},
      }),
    );
  }

  @override
  void sendItem(String streamId, Object? value) => throw StateError('unexpected uplink');

  @override
  void endUplink(String streamId) => throw StateError('unexpected half-close');

  @override
  void cancel(String streamId) => cancelled.add(streamId);

  @override
  Future<void> close(int code, String reason) async {}
}

Future<void> _settle() => Future<void>.delayed(const Duration(milliseconds: 30));

void main() {
  test('modern Host uses location directly for absolute paths without resolving cwd', () async {
    final host = _Host(modern: true);
    final client = DshClient.withCarrier(host);
    addTearDown(client.close);
    final listing = await client.listWorkspace('s1', '/root/work');
    expect(listing.entries.single.name, 'a.txt');
    await client.readWorkspaceText('s1', '/root/work/a.txt');
    await client.readWorkspaceWindow('s1', '/root/work/a.txt', length: 1);
    await client.statFile('s1', '/root/work/a.txt');
    expect(host.calls.map((call) => call.$1), [
      'workspaceFiles/list',
      'workspaceFiles/read',
      'workspaceFiles/readBytes',
      'workspaceFiles/stat',
    ]);
    expect(host.calls[0].$2, {
      'workspaceFileScopeId': 's1',
      'location': {'path': '/root/work'},
    });
    expect(host.calls[1].$2['location'], {'path': '/root/work/a.txt'});
    expect(host.calls[1].$2['range'], {'offset': 1, 'limit': 500});
    expect(host.calls[1].$2.containsKey('path'), isFalse);
    expect(host.calls[2].$2['location'], {'path': '/root/work/a.txt'});
    expect(host.calls[2].$2['options'], {
      'range': {'offset': 0, 'length': 1},
    });
    expect(host.calls[3].$2, {
      'workspaceFileScopeId': 's1',
      'location': {'path': '/root/work/a.txt'},
    });
    expect(host.calls.where((call) => call.$1 == 'session/list'), isEmpty);
  });

  test('modern Host resolves relative paths from the Session cwd once', () async {
    final host = _Host(modern: true);
    final client = DshClient.withCarrier(host);
    addTearDown(client.close);
    await client.listWorkspace('s1', '');
    expect(host.calls.map((call) => call.$1), ['session/list', 'workspaceFiles/list']);
    expect(host.calls[0].$2, {'_request': <String, Object?>{}});
    expect(host.calls[1].$2, {
      'workspaceFileScopeId': 's1',
      'location': {'path': '/root/work'},
    });
    await client.readWorkspaceText('s1', 'a.txt');
    expect(host.calls.last.$2['location'], {'path': '/root/work/a.txt'});
    await client.statFile('s1', 'a.txt');
    expect(host.calls.last.$2['location'], {'path': '/root/work/a.txt'});
    expect(host.calls.where((call) => call.$1 == 'session/list'), hasLength(1));
  });

  test('modern Host readFile uses absolute locations for stat and byte windows', () async {
    final host = _Host(modern: true);
    final client = DshClient.withCarrier(host);
    addTearDown(client.close);
    final bytes = await client.readFileBytes('s1', 'a.txt');
    expect(bytes, [97]);
    expect(host.calls.map((call) => call.$1), [
      'session/list',
      'workspaceFiles/stat',
      'workspaceFiles/readBytes',
    ]);
    expect(host.calls[1].$2['location'], {'path': '/root/work/a.txt'});
    expect(host.calls[2].$2['location'], {'path': '/root/work/a.txt'});
    expect(host.calls[2].$2['options'], {
      'range': {'offset': 0, 'length': fileWindowBytes},
    });
  });

  test('modern Host opens a changes watch with location and an absolute path first', () async {
    final host = _Host(modern: true);
    final client = DshClient.withCarrier(host, muxOptions: const MuxOptions(retryCaps: [Duration(milliseconds: 1)]));
    addTearDown(client.close);
    await client.mux.start();
    await _settle();
    final frames = <DshWorkspaceWatchFrame>[];
    final errors = <Object>[];
    final sub = client.watchWorkspace('s1', 'sub').listen(frames.add, onError: errors.add);
    await _settle();
    expect(errors, isEmpty);
    expect(frames, [isA<DshWorkspaceWatchReady>()]);
    final link = host.links.single;
    final watches = link.opened.where((entry) => entry.$2 == 'workspaceFiles/changes').toList();
    expect(watches, hasLength(1));
    expect(watches.single.$3, {
      'args': {
        'workspaceFileScopeId': 's1',
        'location': {'path': '/root/work/sub'},
      },
    });
    expect(host.calls.where((call) => call.$1 == 'session/list'), hasLength(1));
    await sub.cancel();
    await _settle();
  });

  test('legacy Host falls back to flat path after refused location and caches it', () async {
    final host = _Host(modern: false);
    final client = DshClient.withCarrier(host);
    addTearDown(client.close);
    await client.listWorkspace('s1', '');
    await client.readWorkspaceText('s1', 'a.txt');
    await client.statFile('s1', 'a.txt');
    await client.readWorkspaceWindow('s1', 'a.txt', length: 1);
    expect(host.calls.map((call) => call.$1), [
      'session/list',
      'workspaceFiles/list',
      'workspaceFiles/list',
      'workspaceFiles/read',
      'workspaceFiles/stat',
      'workspaceFiles/readBytes',
    ]);
    expect(host.calls[1].$2, {
      'workspaceFileScopeId': 's1',
      'location': {'path': '/root/work'},
    });
    expect(host.calls[2].$2, {'workspaceFileScopeId': 's1', 'path': '.'});
    expect(host.calls[3].$2, {
      'workspaceFileScopeId': 's1',
      'path': 'a.txt',
      'range': {'offset': 1, 'limit': 500},
    });
    expect(host.calls[4].$2, {'workspaceFileScopeId': 's1', 'path': 'a.txt'});
    expect(host.calls[5].$2, {
      'workspaceFileScopeId': 's1',
      'path': 'a.txt',
      'options': {
        'range': {'offset': 0, 'length': 1},
      },
    });
  });

  test('legacy Host reopens a changes watch with flat path after refused location', () async {
    final host = _Host(modern: false);
    final client = DshClient.withCarrier(host, muxOptions: const MuxOptions(retryCaps: [Duration(milliseconds: 1)]));
    addTearDown(client.close);
    await client.mux.start();
    await _settle();
    final frames = <DshWorkspaceWatchFrame>[];
    final errors = <Object>[];
    final sub = client.watchWorkspace('s1', '').listen(frames.add, onError: errors.add);
    await _settle();
    expect(errors, isEmpty);
    expect(frames, [isA<DshWorkspaceWatchReady>()]);
    final link = host.links.single;
    final watches = link.opened.where((entry) => entry.$2 == 'workspaceFiles/changes').toList();
    expect(watches, hasLength(2));
    expect(watches.first.$3, {
      'args': {
        'workspaceFileScopeId': 's1',
        'location': {'path': '/root/work'},
      },
    });
    expect(watches.last.$3, {
      'args': {'workspaceFileScopeId': 's1', 'path': '.'},
    });
    await sub.cancel();
    await _settle();
  });
}
