import 'dart:async';

import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/sessions_state.dart';
import 'package:dsh_app/ui/shell/drawer/remote_attention.dart';
import 'package:dsh_app/ui/theme/app_icons.dart';
import 'package:dsh_client/dsh_client.dart' show DshCarrier, DshClient;
import 'package:dsh_remote/dsh_remote.dart'
    show
        RemoteConnectionPhase,
        RemoteConnectionState,
        RemoteEvent,
        RemoteHostSession,
        RemoteRpcClient,
        RemoteTunnelCarrier,
        SecureChannelClosed;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../plugins/view/support.dart' show testTheme;

class _Rpc implements RemoteRpcClient {
  final updates = StreamController<RemoteEvent>.broadcast();
  final calls = <(String, Object?)>[];
  FutureOr<Object?> Function(String)? handler;
  Object? receipt;
  late final _done = Completer<SecureChannelClosed>();

  List<String> get methods => [for (final call in calls) call.$1];

  @override
  bool get isClosed => _done.isCompleted;

  @override
  Future<SecureChannelClosed> get done => _done.future;

  @override
  Stream<RemoteEvent> get events => updates.stream;

  @override
  Future<Object?> call(String method, Object? params, {Duration? timeout}) async {
    calls.add((method, params));
    if (method == 'attention.ackUnread') receipt = params;
    if (handler != null) return await handler!(method);
    return {'ok': true};
  }

  void send(Map<String, Object?> frame) => updates.add(RemoteEvent('attention.follow.event', frame));

  @override
  Future<void> close() async {
    if (!_done.isCompleted) _done.complete(const SecureChannelClosed('CLIENT_CLOSED', 'test'));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Carrier implements RemoteTunnelCarrier {
  _Carrier(this.current);

  RemoteHostSession? current;
  RemoteConnectionPhase phase = RemoteConnectionPhase.connected;
  final sessionEvents = StreamController<RemoteHostSession>.broadcast();
  final stateEvents = StreamController<RemoteConnectionState>.broadcast();

  @override
  String get hostId => 'host';

  @override
  RemoteHostSession? get session => current;

  @override
  RemoteConnectionState get state => RemoteConnectionState(phase, hostId: hostId);

  @override
  Stream<RemoteHostSession> get sessions => sessionEvents.stream;

  @override
  Stream<RemoteConnectionState> get states => stateEvents.stream;

  void replace(RemoteHostSession next) {
    current = next;
    sessionEvents.add(next);
  }

  void disconnect() {
    phase = RemoteConnectionPhase.reconnecting;
    stateEvents.add(state);
  }

  @override
  Future<void> close() async {
    await sessionEvents.close();
    await stateEvents.close();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Client implements DshClient {
  _Client(this.carrier);

  @override
  final DshCarrier carrier;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Host extends ActiveHostController {
  @override
  HostRef build() => const HostRef.relay('host');

  void switchTo(HostRef next) => state = next;
}

class _Session extends CurrentSessionController {
  _Session(this.initial);

  final String? initial;

  @override
  String? build() => initial;
}

Map<String, Object?> _item(String id, String status, {String mode = 'agent'}) => {
  'id': id,
  'backend': 'harness',
  'mode': mode,
  'sessionId': 'session-$id',
  'sessionTitle': 'Title $id',
  'workspaceLabel': 'Work',
  'summary': 'Summary $id',
  'updatedAt': 20,
  'status': status,
};

void main() {
  late _Rpc rpc;
  late _Carrier carrier;
  var closed = 0;
  const capabilities = ['attention.inbox.v1'];

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    closed = 0;
    rpc = _Rpc();
    carrier = _Carrier(RemoteHostSession(rpc: rpc, capabilities: capabilities));
    rpc.handler = (method) => method == 'attention.follow'
        ? {
            'revision': 1,
            'items': [
              _item('done', 'completed_unread'),
              _item('approve', 'waiting_approval'),
              _item('ask', 'waiting_question'),
              _item('bot', 'running', mode: 'bot'),
            ],
          }
        : {'ok': true};
  });

  tearDown(() async {
    await rpc.updates.close();
    await rpc.close();
    await carrier.close();
  });

  Future<ProviderContainer> pump(WidgetTester tester, {String hostId = 'host', bool hasDsh = true}) async {
    final connection = HostConnection(
      client: _Client(carrier),
      isLocal: false,
      kind: HostKind.relay,
      hostId: hostId,
      hasDsh: hasDsh,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeHostProvider.overrideWith(_Host.new),
          activeConnectionProvider.overrideWith((ref) {
            final host = ref.watch(activeHostProvider);
            return host.id == 'host'
                ? AsyncData<HostConnection?>(connection)
                : const AsyncData<HostConnection?>(null);
          }),
          currentSessionProvider.overrideWith(() => _Session('older')),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: testTheme(Brightness.light),
          locale: const Locale('zh', 'CN'),
          supportedLocales: const [Locale('zh', 'CN'), Locale('en')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: Scaffold(body: RemoteAttentionRow(onClose: () => closed++)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(tester.element(find.byType(MaterialApp)));
  }

  Future<void> pumpFrames(WidgetTester tester, [int count = 6]) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> open(WidgetTester tester) async {
    await tester.tap(find.text(appL10n.remoteAttentionTitle));
    // Not pumpAndSettle: a running item's dot breathes for as long as it runs.
    await pumpFrames(tester, 12);
  }

  testWidgets('legacy Hosts get no inbox or subscription and a replacement can opt in', (tester) async {
    carrier.current = RemoteHostSession(rpc: rpc, capabilities: const ['dsh.web.v1']);
    await pump(tester);
    expect(find.text(appL10n.remoteAttentionTitle), findsNothing);
    expect(rpc.calls, isEmpty);
    carrier.replace(RemoteHostSession(rpc: rpc, capabilities: capabilities));
    await tester.pumpAndSettle();
    expect(find.text(appL10n.remoteAttentionTitle), findsOneWidget);
    expect(rpc.methods, ['attention.follow']);
  });

  testWidgets('the drawer row keeps the list\'s lines: title on 20, marker ending 20 in', (tester) async {
    await pump(tester);
    final row = tester.getRect(find.byType(RemoteAttentionRow));
    expect(tester.getRect(find.text(appL10n.remoteAttentionTitle)).left - row.left, 20);
    expect(row.right - tester.getRect(find.text('待处理 2')).right, 20);
    final ink = tester.getRect(find.descendant(of: find.byType(RemoteAttentionRow), matching: find.byType(InkWell)));
    expect(ink.left - row.left, 10);
    expect(row.right - ink.right, 10);
  });

  testWidgets('an agents-only Host shows the inbox with a copy action instead of opening DSH', (tester) async {
    carrier.current = RemoteHostSession(rpc: rpc, capabilities: capabilities, hasDsh: false);
    rpc.handler = (_) => {
      'revision': 1,
      'items': [_item('approve', 'waiting_approval')],
    };
    final container = await pump(tester, hasDsh: false);
    expect(find.text('待处理 1'), findsOneWidget);
    await open(tester);
    expect(find.text('等待确认 · DSH · Work'), findsOneWidget);
    expect(find.byTooltip(appL10n.shellCopySessionId), findsOneWidget);
    expect(find.byIcon(AppIcons.disclosure), findsNothing);
    expect(container.read(currentSessionProvider), 'older');
    expect(rpc.methods, ['attention.follow']);
  });

  testWidgets('a previous host connection is never used for the new selection', (tester) async {
    await pump(tester, hostId: 'previous');
    expect(find.text(appL10n.remoteAttentionTitle), findsNothing);
    expect(rpc.calls, isEmpty);
  });

  testWidgets('switching hosts drops the subscription and rebinds on return', (tester) async {
    final container = await pump(tester);
    expect(rpc.methods, ['attention.follow']);
    final host = container.read(activeHostProvider.notifier) as _Host;
    host.switchTo(const HostRef.relay('other'));
    await tester.pumpAndSettle();
    expect(find.text(appL10n.remoteAttentionTitle), findsNothing);
    expect(rpc.methods, ['attention.follow', 'attention.unfollow']);
    host.switchTo(const HostRef.relay('host'));
    await tester.pumpAndSettle();
    expect(find.text(appL10n.remoteAttentionTitle), findsOneWidget);
    expect(rpc.methods, ['attention.follow', 'attention.unfollow', 'attention.follow']);
  });

  testWidgets('waiting count, one follower, receipts only for results, copy and open a DSH chat', (tester) async {
    final container = await pump(tester);
    expect(find.text('待处理 2'), findsOneWidget);
    await open(tester);
    expect(find.text('等待确认 · DSH · Work'), findsOneWidget);
    expect(find.text('Summary ask'), findsOneWidget);
    expect(find.byTooltip(appL10n.remoteAttentionRead), findsOneWidget);
    expect(find.byTooltip(appL10n.shellCopySessionId), findsOneWidget);
    expect(rpc.methods, ['attention.follow']);
    await tester.tap(find.byTooltip(appL10n.remoteAttentionRead));
    await tester.pump();
    expect(rpc.methods.last, 'attention.ackUnread');
    expect(rpc.receipt, {'itemIds': ['done']});
    rpc.send({'revision': 2, 'type': 'remove', 'itemId': 'done'});
    await pumpFrames(tester);
    expect(find.text('Title done'), findsNothing);
    expect(find.byTooltip(appL10n.remoteAttentionRead), findsNothing);
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') copied = call.arguments['text'] as String;
      return null;
    });
    await tester.tap(find.byTooltip(appL10n.shellCopySessionId));
    await tester.pump();
    expect(copied, 'session-bot');
    expect(container.read(currentSessionProvider), 'older');
    await tester.tap(find.text('Title ask'));
    await tester.pumpAndSettle();
    expect(container.read(currentSessionProvider), 'session-ask');
    expect(closed, 1);
    expect(rpc.methods, ['attention.follow', 'attention.ackUnread']);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(rpc.methods.last, 'attention.unfollow');
  });

  testWidgets('disconnect hides old titles and receipts, even with the old inbox still open', (tester) async {
    final container = await pump(tester);
    await open(tester);
    carrier.disconnect();
    await tester.pumpAndSettle();
    expect(find.text('Summary ask'), findsNothing);
    expect(find.text(appL10n.remoteAttentionChanged), findsOneWidget);
    expect(find.byTooltip(appL10n.remoteAttentionRead), findsNothing);
    expect(container.read(currentSessionProvider), 'older');
    expect(rpc.methods, ['attention.follow', 'attention.unfollow']);
  });

  testWidgets('failed follow can retry and shows no server payload', (tester) async {
    rpc.handler = (method) {
      if (method == 'attention.follow') throw StateError('internal details');
      return {'ok': true};
    };
    await pump(tester);
    await open(tester);
    expect(find.textContaining('internal details'), findsNothing);
    rpc.handler = (_) => {'revision': 2, 'items': []};
    await tester.tap(find.text(appL10n.commonRetry));
    await tester.pumpAndSettle();
    expect(find.text(appL10n.remoteAttentionEmpty), findsOneWidget);
    expect(rpc.methods, ['attention.follow', 'attention.unfollow', 'attention.follow']);
  });

  testWidgets('mark all read sends one receipt for results, leaving questions and approvals alone', (tester) async {
    await pump(tester);
    await open(tester);
    expect(find.byTooltip(appL10n.remoteForumMarkAllRead), findsNothing);
    rpc.send({'revision': 2, 'type': 'upsert', 'item': _item('failed', 'failed_unread')});
    await pumpFrames(tester);
    await tester.tap(find.byTooltip(appL10n.remoteForumMarkAllRead));
    await tester.pump();
    expect(rpc.methods, ['attention.follow', 'attention.ackUnread']);
    expect(rpc.receipt, {
      'itemIds': ['failed', 'done'],
    });
    rpc.send({'revision': 3, 'type': 'remove', 'itemId': 'done'});
    rpc.send({'revision': 3, 'type': 'remove', 'itemId': 'failed'});
    await pumpFrames(tester);
    expect(find.byTooltip(appL10n.remoteForumMarkAllRead), findsNothing);
    expect(find.text('Title ask'), findsOneWidget);
    expect(find.text('Title approve'), findsOneWidget);
  });

  testWidgets('a host replacement between frames invalidates old taps before the page rebuilds', (tester) async {
    final container = await pump(tester);
    await open(tester);
    final buttons = tester.widgetList<IconButton>(find.byType(IconButton));
    final copy = buttons.firstWhere((b) => b.tooltip == appL10n.shellCopySessionId);
    final read = buttons.singleWhere((b) => b.tooltip == appL10n.remoteAttentionRead);
    final tile = tester.widget<InkWell>(
      find.descendant(of: find.byKey(const ValueKey('ask')), matching: find.byType(InkWell)).first,
    );
    var clipboardWrites = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') clipboardWrites++;
      return null;
    });
    carrier.replace(RemoteHostSession(rpc: rpc, capabilities: const []));
    read.onPressed!();
    copy.onPressed!();
    tile.onTap!();
    await tester.pumpAndSettle();
    expect(clipboardWrites, 0);
    expect(rpc.methods, isNot(contains('attention.ackUnread')));
    expect(container.read(currentSessionProvider), 'older');
    expect(find.text(appL10n.remoteAttentionChanged), findsOneWidget);
  });
}
