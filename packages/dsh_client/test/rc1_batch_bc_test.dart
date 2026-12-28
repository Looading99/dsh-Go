import 'dart:async';

import 'package:dsh_client/dsh_client.dart';
import 'package:test/test.dart';

class _BatchBCCarrier extends DshCarrier {
  _BatchBCCarrier({String? version = '0.4.0-rc.1'}) : _version = version;

  final String? _version;
  final calls = <(String, Map<String, Object?>)>[];
  final links = <_BatchBCLink>[];
  bool streamAvailable = true;
  bool streamShouldDrop = false;
  String? subagentMode = 'continuable';

  @override
  String get kind => 'memory';

  @override
  String? get hostVersion => _version;

  @override
  DshTracer? get tracer => null;

  @override
  Future<RpcResult> call(String endpoint, Map<String, Object?> args, {Duration? timeout}) async {
    calls.add((endpoint, args));
    return switch (endpoint) {
      'session/search' => const RpcOk({
        'items': [
          {'sessionId': 's-old', 'snippet': 'old hit'},
        ],
        'hasMore': true,
      }),
      'subagents/list' => RpcOk({
        'items': [
          {'id': 'child-1', 'label': 'helper', 'mode': subagentMode ?? 'one-shot'},
        ],
      }),
      'subagents/selectModelByUser' => const RpcOk({
        'selected': {'provider': 'p1', 'model': 'm1', 'reasoningEffort': 'high'},
      }),
      'schedule/create' => const RpcOk({
        'id': 'sch-1',
        'title': 'Daily',
        'prompt': 'run',
        'status': 'active',
        'target': {
          'kind': 'new',
          'create': {'workspaceId': 'w1'},
        },
        'executionActive': true,
        'deliveryFloorEndsAt': '2026-12-28T05:00:00Z',
      }),
      'schedule/view' => const RpcOk({
        'id': 'sch-1',
        'title': 'Daily',
        'prompt': 'run',
        'status': 'paused',
        'target': {'kind': 'new'},
      }),
      'schedule/deliveryLimits' => const RpcOk({'newSessionIntervalSeconds': 60}),
      'schedule/deleteInactive' => const RpcOk({'deleted': 3}),
      _ => RpcError(DshRemoteException('gateway/not-found', 'missing', {'endpoint': endpoint})),
    };
  }

  @override
  Future<DshMuxLink> openLink(MuxOptions options) async {
    final link = _BatchBCLink(this);
    links.add(link);
    return link;
  }

  @override
  Future<void> close() async {}
}

class _BatchBCLink implements DshMuxLink {
  _BatchBCLink(this.carrier);

  final _BatchBCCarrier carrier;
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
      return;
    }
    if (endpoint == 'session/searchStream') {
      if (!carrier.streamAvailable) {
        scheduleMicrotask(
          () => _onFrame?.call({
            'type': 'error',
            'streamId': streamId,
            'error': {
              'code': 'gateway/invocation-unavailable',
              'message': 'absent',
              'details': {'endpoint': 'session/searchStream'},
            },
          }),
        );
        return;
      }
      if (carrier.streamShouldDrop) {
        scheduleMicrotask(() => _onFrame?.call({'type': 'end', 'streamId': streamId}));
        return;
      }
      final req = (payload['args'] as Map)['request'] as Map;
      final isCont = req['continuation'] == true;
      scheduleMicrotask(() {
        _onFrame?.call({
          'type': 'item',
          'streamId': streamId,
          'value': {
            'type': 'matches',
            'items': [
              {'sessionId': isCont ? 's2' : 's1', 'snippet': isCont ? 'hit2' : 'hit1'},
            ],
          },
        });
        _onFrame?.call({
          'type': 'item',
          'streamId': streamId,
          'value': {'type': 'done', 'available': true, 'hasMore': !isCont},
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
  test('searchSessionsWindow prefers session/searchStream and supports continuation', () async {
    final carrier = _BatchBCCarrier();
    final client = DshClient.withCarrier(carrier);
    addTearDown(client.close);
    await client.mux.start();
    await client.mux.ready();

    final first = await client.searchSessionsWindow('hello');
    expect(first.page.items.map((h) => h.sessionId), ['s1']);
    expect(first.canLoadMore, isTrue);

    final next = await client.searchSessionsWindow('hello', seen: const ['s1']);
    expect(next.page.items.map((h) => h.sessionId), ['s2']);
    expect(next.canLoadMore, isFalse);
    expect(carrier.calls.where((c) => c.$1 == 'session/search'), isEmpty);
  });

  test('searchSessionsWindow falls back to session/search when stream is absent', () async {
    final carrier = _BatchBCCarrier()..streamAvailable = false;
    final client = DshClient.withCarrier(carrier);
    addTearDown(client.close);
    await client.mux.start();
    await client.mux.ready();

    final res = await client.searchSessionsWindow('hello');
    expect(res.page.items.single.sessionId, 's-old');
    expect(res.canLoadMore, isFalse);
  });

  test('setModelResult routes continuable subagents through subagents/selectModelByUser', () async {
    final carrier = _BatchBCCarrier();
    final client = DshClient.withCarrier(carrier);
    addTearDown(client.close);
    client.routeSubagent(const SubagentAddress(parentSessionId: 'p', childSessionId: 'child-1', mode: SubagentMode.continuable));

    final result = await client.setModelResult('child-1', provider: 'p1', model: 'm1', reasoningEffort: 'high');
    expect(result.selected.model, 'm1');
    expect(carrier.calls.last.$1, 'subagents/selectModelByUser');
    expect(carrier.calls.last.$2, {
      'request': {'childSessionId': 'child-1', 'provider': 'p1', 'model': 'm1', 'reasoningEffort': 'high'},
    });
  });

  test('ModelCatalog parses auxiliarySlots and auxiliaryAutomatic', () {
    final catalog = ModelCatalog.fromJson({
      'default': {'provider': 'p1', 'model': 'm1'},
      'auxiliaryAutomatic': 'primary',
      'auxiliarySlots': [
        {
          'id': 'title',
          'settingsNs': 'auxiliary-model-title',
          'label': {'zh': '标题生成', 'en': 'Title'},
          'defaultModel': 'auxiliary',
          'defaultEffort': 'lowest',
          'notice': 'sessionLog',
          'rowId': 'r1',
        },
      ],
      'routableProviders': ['p1'],
      'providers': <Object?>[],
      'failures': <Object?>[],
    });
    expect(catalog.auxiliaryUsesPrimary, isTrue);
    expect(catalog.auxiliarySlots!.single.id, 'title');
    expect(catalog.auxiliarySlots!.single.notice, 'sessionLog');
  });

  test('schedule RC1 endpoints parse new fields cleanly', () async {
    final carrier = _BatchBCCarrier();
    final client = DshClient.withCarrier(carrier);
    addTearDown(client.close);

    final created = await client.createSchedule(
      title: 'Daily',
      prompt: 'run',
      timing: const CronTiming(expression: '0 9 * * *', timeZone: 'UTC'),
      workspaceId: 'w1',
      newEachRun: true,
    );
    expect(created.workspaceId, 'w1');
    expect(created.executionActive, isTrue);
    expect(created.deliveryFloorEndsAt, isNotNull);

    final viewed = await client.viewSchedule('sch-1');
    expect(viewed!.status, 'paused');
    expect(await client.newSessionIntervalSeconds(), 60);
    expect(await client.deleteEndedSchedules(), 3);
  });
}
