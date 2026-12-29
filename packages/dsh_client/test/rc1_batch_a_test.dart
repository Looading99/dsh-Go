import 'dart:async';

import 'package:dsh_client/dsh_client.dart';
import 'package:test/test.dart';

class _BatchACarrier extends DshCarrier {
  _BatchACarrier({String? version = '0.4.0-rc.1'}) : _version = version;

  final String? _version;
  final calls = <(String, Map<String, Object?>)>[];
  final links = <_BatchALink>[];
  Map<String, Object?> Function(String endpoint, Map<String, Object?> args)? rpcHandler;

  @override
  String get kind => 'memory';

  @override
  String? get hostVersion => _version;

  @override
  DshTracer? get tracer => null;

  @override
  Future<RpcResult> call(String endpoint, Map<String, Object?> args, {Duration? timeout}) async {
    calls.add((endpoint, args));
    if (rpcHandler case final handler?) {
      return RpcOk(handler(endpoint, args));
    }
    return switch (endpoint) {
      'session/resumeQueue' => const RpcOk(null),
      'userQuestions/holdTimeout' => const RpcOk(true),
      'pluginManager/readBundleDetail' => const RpcOk({
        'status': 'found',
        'origin': 'package',
        'path': 'README.md',
        'markdown': '# Hello Plugin',
      }),
      _ => RpcError(DshRemoteException('gateway/not-found', 'missing', {'endpoint': endpoint})),
    };
  }

  @override
  Future<DshMuxLink> openLink(MuxOptions options) async {
    final link = _BatchALink();
    links.add(link);
    return link;
  }

  @override
  Future<void> close() async {}
}

class _BatchALink implements DshMuxLink {
  DshMuxFrameHandler? _onFrame;
  final opened = <(String, String, Map<String, Object?>)>[];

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
    } else if (endpoint == 'userQuestions/watchTimeout') {
      scheduleMicrotask(() {
        _onFrame?.call({
          'type': 'item',
          'streamId': streamId,
          'value': {'remainingMs': 5000},
        });
        _onFrame?.call({
          'type': 'item',
          'streamId': streamId,
          'value': {'held': true},
        });
        _onFrame?.call({'type': 'end', 'streamId': streamId});
      });
    }
  }

  @override
  void sendItem(String streamId, Object? value) {}

  @override
  void endUplink(String streamId) {}

  @override
  void cancel(String streamId) {}

  @override
  Future<void> close(int code, String reason) async {}
}

void main() {
  test('supportsQueueResume reflects Host release >= 0.4.0-rc.1', () async {
    final modern = DshClient.withCarrier(_BatchACarrier(version: '0.4.0-rc.1'));
    addTearDown(modern.close);
    await modern.mux.start();
    await modern.mux.ready();
    expect(await modern.supportsQueueResume(), isTrue);

    final rc2 = DshClient.withCarrier(_BatchACarrier(version: '0.4.0-rc.2'));
    addTearDown(rc2.close);
    await rc2.mux.start();
    await rc2.mux.ready();
    expect(await rc2.supportsQueueResume(), isTrue);

    final old = DshClient.withCarrier(_BatchACarrier(version: '0.3.0-rc.4'));
    addTearDown(old.close);
    await old.mux.start();
    await old.mux.ready();
    expect(await old.supportsQueueResume(), isFalse);
  });

  test('resumeQueue sends sessionId without mutating inbox', () async {
    final carrier = _BatchACarrier();
    final client = DshClient.withCarrier(carrier);
    addTearDown(client.close);
    await client.resumeQueue('s1');
    expect(carrier.calls.single.$1, 'session/resumeQueue');
    expect(carrier.calls.single.$2, {
      'request': {'sessionId': 's1'},
    });
  });

  test('UserQuestionRequest parses timeout.id and streams watchTimeout/holdTimeout', () async {
    final req = UserQuestionRequest.fromWaterfall('e1', 's1', {
      'questions': <Object?>[],
      'timeout': {'id': 't1'},
    });
    expect(req.timeoutId, 't1');

    final carrier = _BatchACarrier();
    final client = DshClient.withCarrier(carrier);
    addTearDown(client.close);
    await client.mux.start();
    await client.mux.ready();

    final events = await client.watchQuestionTimeout('s1', 't1').toList();
    expect(events, [const Duration(milliseconds: 5000), null]);
    expect(await client.holdQuestionTimeout('s1', 't1'), isTrue);
    expect(carrier.calls.last.$1, 'userQuestions/holdTimeout');
    expect(carrier.calls.last.$2, {'agentId': 's1', 'id': 't1'});
  });

  test('readBundleDetail parses found, none, and invalid payloads', () async {
    final carrier = _BatchACarrier();
    final client = DshClient.withCarrier(carrier);
    addTearDown(client.close);

    final doc = await client.readBundleDetail('pkg', 'zh-CN');
    expect(doc, (origin: 'package', path: 'README.md', markdown: '# Hello Plugin'));

    carrier.rpcHandler = (_, _) => const {'status': 'none'};
    expect(await client.readBundleDetail('pkg', 'en'), isNull);

    carrier.rpcHandler = (_, _) => const {'status': 'weird'};
    await expectLater(client.readBundleDetail('pkg', 'en'), throwsA(isA<DshProtocolException>()));
  });
}
