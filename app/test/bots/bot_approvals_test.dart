import 'dart:io';

import 'package:dsh_app/state/bots_state.dart';
import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/ui/bots/bot_chat_page.dart';
import 'package:dsh_app/ui/chat/widgets/approval_card.dart';
import 'package:dsh_app/ui/chat/widgets/auto_approve_pill.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../packages/dsh_client/test/support/fake_dsh.dart';
import '../chat/support/harness.dart';
import '../chat/support/session_sync_host.dart' show RealSyncHttp;
import 'support.dart';

Future<T> _real<T>(WidgetTester tester, Future<T> Function() action) async {
  final result = await tester.runAsync(() => HttpOverrides.runWithHttpOverrides(action, RealSyncHttp()));
  return result as T;
}

Future<void> _realVoid(WidgetTester tester, Future<void> Function() action) async {
  await tester.runAsync(() => HttpOverrides.runWithHttpOverrides(action, RealSyncHttp()));
}

void main() {
  setUpAll(loadTestFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> approvalScenario(WidgetTester tester, {required bool readOnly, required bool allowAll}) async {
    usePhoneView(tester);
    final host = await _real(tester, FakeDsh.start);
    final client = await _real(tester, () async {
      final connection = DshConnection(host.baseUri);
      await connection.login(FakeDsh.token);
      final client = DshClient.withCarrier(DshHttpCarrier(connection));
      await client.mux.ready();
      return client;
    });
    addTearDown(() async {
      await client.close();
      await host.close();
    });
    await _realVoid(tester, () async {
      host.sockets.last.event({
        'type': 'waterfall',
        'event': 'approval/request',
        'eventId': 'ask-1',
        'agentId': 'b2',
        'request': {'toolName': 'bash', 'callId': 'call-1', 'reason': 'run tests'},
      });
      final deadline = DateTime.now().add(const Duration(seconds: 5));
      while (!client.mux.pendingRequests.any((e) => e is ApprovalRequestedEvent)) {
        if (DateTime.now().isAfter(deadline)) throw StateError('approval did not arrive');
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
    });

    final request = ApprovalRequest(
      eventId: 'ask-1',
      sessionId: 'b2',
      toolName: 'bash',
      callId: 'call-1',
      reason: 'run tests',
    );
    final chat = FakeChatController('b2', ChatState(loading: false, approvals: [request]));
    final team = sampleTeam(working: false);
    if (readOnly) team['readOnly'] = 'another DSH';
    final transport = FakeDsBotTransport(team: team);
    await tester.pumpWidget(
      testApp(
        const BotChatPage(botId: 'b2'),
        overrides: [
          activeConnectionProvider.overrideWithValue(
            AsyncData(HostConnection(client: client, label: 'test', isLocal: true)),
          ),
          dsBotApiFactoryProvider.overrideWithValue((_) => DsBotApi(transport)),
          chatProvider.overrideWith2((_) => chat),
        ],
      ),
    );
    await pumpFrames(tester, 8);
    final controller = chat;
    final card = tester.widget<ApprovalCard>(find.byType(ApprovalCard));
    expect(card.onAllowAll, allowAll ? isNotNull : isNull);

    if (allowAll) {
      await card.onAllowAll!(card.request);
      expect(controller.allowAllRequests, [request]);
      await tester.pump();
      expect(find.byType(AutoApprovePill), findsOneWidget);
    } else {
      await card.onRespond(card.request, ApprovalDecision.allowOnce);
      expect(controller.responses.single.$2, ApprovalDecision.allowOnce);
    }
  }

  testWidgets('a Bot approval is answered through the shared chat controller and can allow all', (tester) async {
    await approvalScenario(tester, readOnly: false, allowAll: true);
  });

  testWidgets('a read-only Bot chat hides allow all', (tester) async {
    await approvalScenario(tester, readOnly: true, allowAll: false);
  });
}
