import 'package:dsh_client/dsh_client.dart';
import 'package:test/test.dart';

import 'support/fake_dsh.dart';

const _fastMux = MuxOptions(readyTimeout: Duration(seconds: 2), retryCaps: [Duration(milliseconds: 20)]);

Map<String, Object?> _turnEndPage(int seq, {bool hasMore = false}) => {
  'cursor': seq,
  'hasMore': hasMore,
  'records': [
    {
      'type': 'event',
      'event': {
        'type': 'turn/end',
        'seq': seq,
        'time': 1792700000000 + seq,
        'data': {
          'turn': 1,
          'reason': {'kind': 'completed'},
        },
      },
    },
  ],
};

Map<String, Object?> _okPage(int seq, {bool hasMore = false}) => {
  'ok': true,
  'value': _turnEndPage(seq, hasMore: hasMore),
};

Future<DshClient> _connect(FakeDsh host) =>
    DshClient.connect(baseUri: host.baseUri, token: FakeDsh.token, muxOptions: _fastMux, startMux: false);

void main() {
  test('history reads session/events on a 0.3.0-rc.3+ Host', () async {
    final host = await FakeDsh.start();
    addTearDown(host.close);
    Map<String, Object?>? seen;
    host.handlers['session/events'] = (args) {
      seen = args;
      return _okPage(5, hasMore: true);
    };
    final client = await _connect(host);
    addTearDown(client.close);

    final page = await client.history(
      'S',
      throughSeq: 5,
      beforeSeq: 2,
      maxMessages: 4,
      turnWindow: const TurnWindow(4, 2),
    );

    expect(seen, {
      'request': {
        'address': {'kind': 'session', 'sessionId': 'S'},
        'throughSeq': 5,
        'beforeSeq': 2,
        'maxMessages': 4,
        'turnWindow': {'minMessages': 4, 'minTurns': 2},
      },
    });
    expect(page.hasMore, isTrue);
    expect(page.events.single, isA<TurnEndedEvent>());
    final end = page.events.single as TurnEndedEvent;
    expect(end.seq, 5);
    expect(end.reason.kind, 'completed');
    expect(host.rpcCalls.map((call) => call['method']), ['session/events']);
  });

  for (final absence in ['http', 'gateway']) {
    test('history falls back to session/page on an old Host ($absence absence) and remembers it', () async {
      final host = await FakeDsh.start();
      addTearDown(host.close);
      if (absence == 'gateway') {
        host.handlers['session/events'] = (_) => {
          'ok': false,
          'error': {
            'code': 'gateway/invocation-unavailable',
            'message': 'not exported',
            'details': {'endpoint': 'session/events'},
          },
        };
      }
      host.handlers['session/page'] = (args) {
        final request = args['request'] as Map;
        return _okPage(request['throughSeq'] as int);
      };
      final client = await _connect(host);
      addTearDown(client.close);

      final first = await client.history('S', throughSeq: 5);
      final second = await client.history('S', throughSeq: 4);

      expect(first.events.single.seq, 5);
      expect(second.events.single.seq, 4);
      expect(host.rpcCalls.map((call) => call['method']), ['session/events', 'session/page', 'session/page']);
    });
  }

  test('history keeps a business failure from session/events', () async {
    final host = await FakeDsh.start();
    addTearDown(host.close);
    host.handlers['session/events'] = (_) => {
      'ok': false,
      'error': {'code': 'session/not-found', 'message': 'gone', 'details': <String, Object?>{}},
    };
    host.handlers['session/page'] = (_) => _okPage(1);
    final client = await _connect(host);
    addTearDown(client.close);

    await expectLater(
      client.history('S', throughSeq: 1),
      throwsA(isA<DshRemoteException>().having((error) => error.code, 'code', 'session/not-found')),
    );
    expect(host.rpcCalls.map((call) => call['method']), ['session/events']);
  });

  test('history follows a Host that stops exporting its remembered endpoint', () async {
    final host = await FakeDsh.start();
    addTearDown(host.close);
    host.handlers['session/events'] = (_) => _okPage(1);
    final client = await _connect(host);
    addTearDown(client.close);

    expect((await client.history('S', throughSeq: 1)).events.single.seq, 1);

    host.handlers.remove('session/events');
    host.handlers['session/page'] = (_) => _okPage(2);

    expect((await client.history('S', throughSeq: 2)).events.single.seq, 2);
    expect((await client.history('S', throughSeq: 2)).events.single.seq, 2);
    expect(host.rpcCalls.map((call) => call['method']), [
      'session/events',
      'session/events',
      'session/page',
      'session/page',
    ]);
  });
}
