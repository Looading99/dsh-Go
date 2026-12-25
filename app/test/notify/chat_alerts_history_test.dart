import 'dart:async';

import 'package:dsh_app/notify/chat_alerts.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../packages/dsh_client/test/support/fake_dsh.dart';

const _fastMux = MuxOptions(readyTimeout: Duration(seconds: 2), retryCaps: [Duration(milliseconds: 20)]);

Map<String, Object?> _summary({bool running = false}) => {
  'sessionId': 'S',
  'updatedAt': 1792700000000,
  'running': running,
  'blank': false,
  'agentAvailable': true,
  'projections': {
    'kind': 'sequenced',
    'asOfSeq': 5,
    'values': {'title': 'Probe'},
  },
};

Future<void> _until(bool Function() ready) async {
  final deadline = DateTime.now().add(const Duration(seconds: 3));
  while (!ready()) {
    if (DateTime.now().isAfter(deadline)) fail('Timed out waiting for the completion alert');
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

Future<DshClient> _connect(FakeDsh host) async {
  final connection = DshConnection(host.baseUri);
  await connection.login(FakeDsh.token);
  final client = DshClient(connection, muxOptions: _fastMux);
  await client.mux.ready();
  return client;
}

void main() {
  test('a turn completing on a session/events Host raises the done alert', () async {
    final host = await FakeDsh.start();
    addTearDown(host.close);
    final listed = Completer<void>();
    host.handlers['session/list'] = (_) {
      if (!listed.isCompleted) listed.complete();
      return {
        'ok': true,
        'value': {
          'items': [_summary()],
        },
      };
    };
    host.handlers['session/projections'] = (_) => {
      'ok': true,
      'value': {
        'kind': 'sequenced',
        'asOfSeq': 5,
        'values': {'title': 'Probe'},
      },
    };
    final historyCalls = <String>[];
    host.handlers['session/events'] = (args) {
      historyCalls.add('session/events');
      final request = args['request'] as Map;
      expect(request['throughSeq'], 5);
      expect(request['maxMessages'], 1);
      return {
        'ok': true,
        'value': {
          'cursor': 5,
          'hasMore': false,
          'records': [
            {
              'type': 'event',
              'event': {
                'type': 'turn/end',
                'seq': 5,
                'time': 1792700000005,
                'data': {
                  'turn': 1,
                  'reason': {'kind': 'completed'},
                },
              },
            },
          ],
        },
      };
    };

    final client = await _connect(host);
    addTearDown(client.close);
    final alerts = <ChatAlert>[];
    final tracker = HostAlertTracker(
      host: const HostRef.ssh('probe'),
      source: DshAlertSource(client),
      onAlert: alerts.add,
      onWithdraw: (_, _, _) {},
      onSessionGone: (_, _) {},
      announceDelay: Duration.zero,
      reconcileDelay: const Duration(milliseconds: 50),
      retryDelays: const [],
    );
    addTearDown(tracker.dispose);
    tracker.start();
    await listed.future;
    await Future<void>.delayed(const Duration(milliseconds: 20));

    final socket = host.sockets.last;
    socket.event({
      'type': 'emit',
      'event': 'api-session/status',
      'args': ['S', true],
    });
    await Future<void>.delayed(Duration.zero);
    socket.event({
      'type': 'emit',
      'event': 'api-session/status',
      'args': ['S', false],
    });
    await _until(() => alerts.isNotEmpty);

    final alert = alerts.single;
    expect(alert.kind, AlertKind.done);
    expect(alert.title, 'Probe');
    expect(alert.endSeq, 5);
    expect(alert.turn, 1);
    expect(alert.sessionId, 'S');
    expect(historyCalls, ['session/events']);
    expect(host.rpcCalls.where((call) => call['method'] == 'session/page'), isEmpty);
  });
}
