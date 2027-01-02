import 'package:dsh_app/state/agent_workspace.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('createAgentWorkspaceClient unwraps location.path for list/stat/read/readBytes and search', () async {
    const scopeId = 'agent-workspace:["ssh","h1","acp:agy/s1","inst1",1,"/work"]';
    final recorded = <Map<String, Object?>>[];
    final client = createAgentWorkspaceClient(scopeId, (args) async {
      recorded.add(args);
      return switch (args['method']) {
        'list' => {
          'path': '',
          'entries': [
            {'name': 'README.md', 'type': 'file', 'size': 42},
          ],
          'truncated': false,
        },
        'stat' => {'absolutePath': '/work/README.md', 'bytes': 42, 'version': '1:2:42:1000000000:1000000000'},
        'read' => {'text': '# hi', 'lines': 1, 'offset': 1, 'eof': true, 'absolutePath': '/work/README.md'},
        'readBytes' => {'data': 'aGk=', 'offset': 0, 'eof': true, 'bytes': 2, 'absolutePath': '/work/README.md'},
        'search' => [
          {'path': 'README.md', 'kind': 'file'},
        ],
        _ => throw StateError('unexpected method ${args['method']}'),
      };
    });
    addTearDown(client.close);

    final listing = await client.listWorkspace(scopeId, '/work');
    expect(listing.entries.single.name, 'README.md');
    expect(recorded.last, {'method': 'list', 'path': '/work'});

    final stat = await client.statFile(scopeId, '/work/README.md');
    expect(stat.bytes, 42);
    expect(recorded.last, {'method': 'stat', 'path': '/work/README.md'});

    final text = await client.readWorkspaceText(scopeId, '/work/README.md', offset: 1, limit: 10);
    expect(text.text, '# hi');
    expect(recorded.last, {
      'method': 'read',
      'path': '/work/README.md',
      'range': {'offset': 1, 'limit': 10},
    });

    final bytes = await client.readWorkspaceWindow(scopeId, '/work/README.md', offset: 0, length: 16);
    expect(bytes.data, [104, 105]);
    expect(recorded.last, {
      'method': 'readBytes',
      'path': '/work/README.md',
      'range': {'offset': 0, 'length': 16},
    });

    final hits = await client.workspaceFileCandidates(scopeId, 'read');
    expect(hits.single.path, 'README.md');
    expect(recorded.last, {'method': 'search', 'query': 'read'});
  });
}
