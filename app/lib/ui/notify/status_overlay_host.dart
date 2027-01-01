import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../notify/status_overlay.dart';
import '../../state/agent_backend_state.dart';
import '../../state/chat_state.dart';
import '../../state/notify_state.dart' show appForegroundProvider;
import '../../state/sessions_state.dart' show currentSessionProvider;

/// Frame-independent controller that syncs DSH / external ACP turn state to
/// Android's `StatusOverlayPlugin` via `ref.listen` (never `addPostFrameCallback`,
/// because Flutter pauses frame scheduling while the app is backgrounded or
/// while [HomeShell] is offstage behind Settings).
class StatusOverlayController {
  StatusOverlayController(this.ref) {
    _stopSub = ref.read(statusOverlayChannelProvider).onStopPressed.listen((_) {
      unawaited(_handleStopPressed());
    });

    ref.listen<StatusOverlayPrefs>(statusOverlayPrefsProvider, (_, _) => _recompute());
    ref.listen<bool>(appForegroundProvider, (_, _) => _recompute());
    ref.listen<int?>(statusOverlayPreviewProvider, (_, next) {
      _previewTimer?.cancel();
      if (next != null) {
        _previewTimer = Timer(const Duration(seconds: 8), () {
          if (!_disposed) ref.read(statusOverlayPreviewProvider.notifier).clear();
        });
      }
      _recompute();
    });
    ref.listen<String?>(activeAgentBackendProvider, (_, _) {
      _rebindChatListener();
      _recompute();
    });
    ref.listen<String?>(currentSessionProvider, (_, _) {
      _rebindChatListener();
      _recompute();
    });

    _rebindChatListener();
    _recompute();
  }

  final Ref ref;
  StreamSubscription<void>? _stopSub;
  ProviderSubscription<Object?>? _chatSub;
  StatusOverlayPayload? _lastSent;
  bool _wasRunningInBackground = false;
  int? _fallbackStartedAtMs;
  Timer? _terminalHideTimer;
  Timer? _previewTimer;
  StatusOverlayPayload? _terminalHold;
  bool _disposed = false;

  void _rebindChatListener() {
    _chatSub?.close();
    _chatSub = null;
    final external = ref.read(activeAgentBackendProvider) != null;
    if (external) {
      _chatSub = ref.listen<AgentChatView>(agentChatProvider, (_, _) => _recompute());
      return;
    }
    final sessionId = ref.read(currentSessionProvider);
    if (sessionId != null) {
      _chatSub = ref.listen<ChatState>(chatProvider(sessionId), (_, _) => _recompute());
    }
  }

  Future<void> _handleStopPressed() async {
    if (_disposed) return;
    if (ref.read(statusOverlayPreviewProvider) != null) {
      _previewTimer?.cancel();
      ref.read(statusOverlayPreviewProvider.notifier).clear();
      _syncOverlay(null);
      return;
    }
    final external = ref.read(activeAgentBackendProvider) != null;
    if (external) {
      await ref.read(agentChatProvider.notifier).stop();
      return;
    }
    final sessionId = ref.read(currentSessionProvider);
    if (sessionId != null) {
      await ref.read(chatProvider(sessionId).notifier).cancel();
    }
  }

  void _syncOverlay(StatusOverlayPayload? desired) {
    if (_disposed || desired == _lastSent) return;
    _lastSent = desired;
    final channel = ref.read(statusOverlayChannelProvider);
    if (desired == null) {
      unawaited(channel.hide());
    } else {
      unawaited(channel.update(desired));
    }
  }

  void _scheduleTerminalHold(StatusOverlayPayload payload) {
    _terminalHideTimer?.cancel();
    _terminalHold = payload;
    _terminalHideTimer = Timer(const Duration(seconds: 3), () {
      if (_disposed) return;
      _terminalHold = null;
      _syncOverlay(null);
    });
  }

  void _recompute() {
    if (_disposed) return;
    final l10n = appL10n;
    final prefs = ref.read(statusOverlayPrefsProvider);
    final previewStartedAt = ref.read(statusOverlayPreviewProvider);

    if (previewStartedAt != null) {
      _syncOverlay(
        StatusOverlayPayload(
          phase: 'tool',
          text: l10n.statusOverlayTestText,
          startedAtMs: previewStartedAt,
          canStop: true,
          passthrough: prefs.passthrough,
        ),
      );
      return;
    }

    final isForeground = ref.read(appForegroundProvider);
    if (isForeground || !prefs.enabled) {
      _wasRunningInBackground = false;
      _fallbackStartedAtMs = null;
      _terminalHold = null;
      _terminalHideTimer?.cancel();
      _syncOverlay(null);
      return;
    }

    final external = ref.read(activeAgentBackendProvider) != null;
    final sessionId = external ? null : ref.read(currentSessionProvider);
    final chat = (!external && sessionId != null) ? ref.read(chatProvider(sessionId)) : null;
    final agentChat = external ? ref.read(agentChatProvider) : null;

    final activePayload = deriveStatusOverlayPayload(
      isForeground: false,
      prefs: prefs,
      external: external,
      l10n: l10n,
      chat: chat,
      agentChat: agentChat,
      fallbackStartedAtMs: _fallbackStartedAtMs ?? DateTime.now().millisecondsSinceEpoch,
    );

    if (activePayload != null) {
      _wasRunningInBackground = true;
      _fallbackStartedAtMs =
          activePayload.startedAtMs ?? _fallbackStartedAtMs ?? DateTime.now().millisecondsSinceEpoch;
      _terminalHold = null;
      _terminalHideTimer?.cancel();
      _syncOverlay(activePayload);
    } else if (_wasRunningInBackground) {
      _wasRunningInBackground = false;
      _fallbackStartedAtMs = null;
      final hasError = external ? (agentChat?.error != null) : (chat?.error != null);
      final hold = StatusOverlayPayload(
        phase: hasError ? 'error' : 'done',
        text: hasError ? l10n.statusOverlayError : l10n.statusOverlayDone,
        canStop: false,
        passthrough: prefs.passthrough,
      );
      _scheduleTerminalHold(hold);
      _syncOverlay(hold);
    } else {
      _syncOverlay(_terminalHold);
    }
  }

  void dispose() {
    _disposed = true;
    _terminalHideTimer?.cancel();
    _previewTimer?.cancel();
    _chatSub?.close();
    unawaited(_stopSub?.cancel());
    unawaited(ref.read(statusOverlayChannelProvider).hide());
  }
}

final statusOverlayControllerProvider = Provider<StatusOverlayController>((ref) {
  final controller = StatusOverlayController(ref);
  ref.onDispose(controller.dispose);
  return controller;
});

/// Lightweight host mounted once inside [HomeShell] to keep
/// [statusOverlayControllerProvider] alive for the lifetime of the shell.
class StatusOverlayHost extends ConsumerWidget {
  const StatusOverlayHost({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(statusOverlayControllerProvider);
    return const SizedBox.shrink();
  }
}
