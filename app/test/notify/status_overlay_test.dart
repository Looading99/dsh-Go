import 'package:dsh_app/l10n/gen/app_localizations_zh.dart';
import 'package:dsh_app/notify/status_overlay.dart';
import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = L10nZh();
  const onPrefs = StatusOverlayPrefs(enabled: true, passthrough: false, loaded: true);
  const passthroughPrefs = StatusOverlayPrefs(enabled: true, passthrough: true, loaded: true);

  test('hides when disabled or app is in foreground', () {
    const runningChat = ChatState(running: true);
    expect(
      deriveStatusOverlayPayload(
        isForeground: true,
        prefs: onPrefs,
        external: false,
        l10n: l10n,
        chat: runningChat,
      ),
      isNull,
    );
    expect(
      deriveStatusOverlayPayload(
        isForeground: false,
        prefs: const StatusOverlayPrefs(enabled: false, loaded: true),
        external: false,
        l10n: l10n,
        chat: runningChat,
      ),
      isNull,
    );
  });

  test('extracts concise command preview for running DSH tool calls', () {
    final chat = ChatState(
      running: true,
      items: const [
        ToolChatItem(
          callId: 'c1',
          name: 'bash',
          arguments: '{"command":"uiautomator dump /sdcard/a.xml\\necho ok"}',
          status: ToolStatus.running,
        ),
      ],
    );
    final payload = deriveStatusOverlayPayload(
      isForeground: false,
      prefs: onPrefs,
      external: false,
      l10n: l10n,
      chat: chat,
      fallbackStartedAtMs: 1234,
    );
    expect(payload, isNotNull);
    expect(payload!.phase, 'tool');
    expect(payload.text, 'bash: uiautomator dump /sdcard/a.xml');
    expect(payload.canStop, isTrue);
    expect(payload.passthrough, isFalse);
    expect(payload.startedAtMs, 1234);
  });

  test('prioritizes pending approval over running tool and propagates passthrough', () {
    final approval = ApprovalRequest(
      eventId: 'e1',
      sessionId: 's1',
      callId: 'c1',
      toolName: 'bash',
    );
    final chat = ChatState(running: true, approvals: [approval]);
    final payload = deriveStatusOverlayPayload(
      isForeground: false,
      prefs: passthroughPrefs,
      external: false,
      l10n: l10n,
      chat: chat,
    );
    expect(payload, isNotNull);
    expect(payload!.phase, 'attention');
    expect(payload.text, '${l10n.statusOverlayApproval} · bash');
    expect(payload.passthrough, isTrue);
  });

  test('distinguishes thinking vs replying vs stopping for external ACP agents', () {
    final waking = AgentChatView(backendId: 'acp:agy', waking: true);
    final wakingPayload = deriveStatusOverlayPayload(
      isForeground: false,
      prefs: onPrefs,
      external: true,
      l10n: l10n,
      agentChat: waking,
    );
    expect(wakingPayload?.phase, 'thinking');
    expect(wakingPayload?.text, l10n.statusOverlayStarting);

    final stopping = AgentChatView(backendId: 'acp:agy', stopping: true);
    final stoppingPayload = deriveStatusOverlayPayload(
      isForeground: false,
      prefs: onPrefs,
      external: true,
      l10n: l10n,
      agentChat: stopping,
    );
    expect(stoppingPayload?.phase, 'stopping');
    expect(stoppingPayload?.canStop, isFalse);

    final streamingChat = ChatState(
      running: true,
      items: const [
        AssistantChatItem(id: 'a1', text: '正在整理结果', reasoning: '', streaming: true),
      ],
    );
    final replyingPayload = deriveStatusOverlayPayload(
      isForeground: false,
      prefs: onPrefs,
      external: false,
      l10n: l10n,
      chat: streamingChat,
    );
    expect(replyingPayload?.phase, 'replying');
    expect(replyingPayload?.text, l10n.statusOverlayReplying);
  });
}
