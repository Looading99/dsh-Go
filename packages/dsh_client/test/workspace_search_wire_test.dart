import 'package:dsh_client/dsh_client.dart';
import 'package:test/test.dart';

class _SearchHost extends DshCarrier {
  _SearchHost({
    this.projectionsPayload,
    this.searchHandler,
  });

  final Map<String, Object?>? projectionsPayload;
  final RpcResult Function(Map<String, Object?> args)? searchHandler;
  final calls = <(String, Map<String, Object?>)>[];

  @override
  String get kind => 'memory';

  @override
  DshTracer? get tracer => null;

  @override
  Future<RpcResult> call(String endpoint, Map<String, Object?> args, {Duration? timeout}) async {
    calls.add((endpoint, args));
    return switch (endpoint) {
      'session/projections' => RpcOk({
        'asOfSeq': 1,
        'values': ?projectionsPayload,
      }),
      'session/list' => const RpcOk({
        'items': [
          {'sessionId': 's1', 'cwd': '/root/work', 'updatedAt': 1},
        ],
      }),
      'workspaceFiles/search' =>
        searchHandler?.call(args) ??
            RpcError(
              const DshRemoteException(
                'gateway/invocation-unavailable',
                'missing',
                {'endpoint': 'workspaceFiles/search'},
              ),
            ),
      'fileReferences/list' => const RpcOk([
        {'path': 'legacy.txt', 'type': 'file'},
      ]),
      _ => RpcError(DshRemoteException('gateway/not-found', 'missing', {'endpoint': endpoint})),
    };
  }

  @override
  Future<DshMuxLink> openLink(MuxOptions options) => throw UnsupportedError('unused');

  @override
  Future<void> close() async {}
}

void main() {
  test('searchWorkspace tries DSH 0.4 location with hostId first', () async {
    final host = _SearchHost(
      projectionsPayload: {
        'workingDirectory': '/local/standin',
        'workingDirectoryHost': {'id': 'ssh-1', 'cwd': '/srv/project'},
      },
      searchHandler: (args) {
        expect(args['location'], {'path': '/srv/project', 'hostId': 'ssh-1'});
        expect(args['workspaceFileScopeId'], 's1');
        return const RpcOk({
          'matches': [
            {'path': 'src/main.dart', 'type': 'file'},
            {'path': 'src', 'type': 'directory'},
          ],
          'truncated': true,
          'incomplete': false,
        });
      },
    );
    final client = DshClient.withCarrier(host);
    addTearDown(client.close);

    final result = await client.searchWorkspace('s1', 'main');
    expect(host.calls.map((c) => c.$1), ['session/projections', 'workspaceFiles/search']);
    expect(result.matches.map((m) => (m.path, m.isDirectory)), [('src/main.dart', false), ('src', true)]);
    expect(result.truncated, isTrue);
    expect(result.incomplete, isFalse);
  });

  test('searchWorkspace falls back to legacy args when location is rejected', () async {
    final host = _SearchHost(
      projectionsPayload: {'workingDirectory': '/root/work'},
      searchHandler: (args) {
        if (args.containsKey('location')) {
          return RpcError(
            const DshRemoteException(
              'gateway/arguments-invalid',
              'typert gateway: workspaceFiles/search: unexpected "location"',
              {'endpoint': 'workspaceFiles/search'},
            ),
          );
        }
        return const RpcOk({
          'matches': [
            {'path': 'old.txt', 'type': 'file'},
          ],
        });
      },
    );
    final client = DshClient.withCarrier(host);
    addTearDown(client.close);

    final result = await client.searchWorkspace('s1', 'old');
    expect(host.calls.map((c) => c.$1), ['session/projections', 'workspaceFiles/search', 'workspaceFiles/search']);
    expect(host.calls[1].$2['location'], {'path': '/root/work'});
    expect(host.calls[2].$2.containsKey('location'), isFalse);
    expect(result.matches.single.path, 'old.txt');
  });

  test('workspaceFileCandidates falls back to fileReferences only when search is absent', () async {
    final host = _SearchHost(projectionsPayload: {'workingDirectory': '/root/work'});
    final client = DshClient.withCarrier(host);
    addTearDown(client.close);

    final hits = await client.workspaceFileCandidates('s1', 'leg');
    expect(hits.single.path, 'legacy.txt');
    expect(host.calls.map((c) => c.$1), ['session/projections', 'workspaceFiles/search', 'fileReferences/list']);
  });

  test('workspaceFileCandidates rethrows non-absence errors from workspaceFiles/search', () async {
    final host = _SearchHost(
      projectionsPayload: {'workingDirectory': '/root/work'},
      searchHandler: (_) => RpcError(const DshRemoteException('workspace-file/denied', 'forbidden', {})),
    );
    final client = DshClient.withCarrier(host);
    addTearDown(client.close);

    await expectLater(
      client.workspaceFileCandidates('s1', 'secret'),
      throwsA(isA<DshRemoteException>().having((e) => e.code, 'code', 'workspace-file/denied')),
    );
    expect(host.calls.where((c) => c.$1 == 'fileReferences/list'), isEmpty);
  });

  test('SessionProjections.executionDirectory prefers workingDirectoryHost.cwd', () {
    const remote = SessionProjections(1, {
      'workingDirectory': '/standin',
      'workingDirectoryHost': {'id': 'h1', 'cwd': '/remote/ws'},
    });
    const local = SessionProjections(1, {'workingDirectory': '/local/ws'});
    expect(remote.executionDirectory, '/remote/ws');
    expect(local.executionDirectory, '/local/ws');
  });
}
