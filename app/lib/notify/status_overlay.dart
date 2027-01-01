import 'dart:async';
import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import '../state/agent_backend_state.dart';
import '../state/chat_state.dart';

/// User preferences for the lightweight Android background status pill.
@immutable
class StatusOverlayPrefs {
  const StatusOverlayPrefs({
    this.enabled = false,
    this.passthrough = false,
    this.loaded = false,
  });

  final bool enabled;

  /// When true, the pill adds `FLAG_NOT_TOUCHABLE` and hides the stop button
  /// so screen-controlling agents and user taps pass straight through.
  final bool passthrough;
  final bool loaded;

  StatusOverlayPrefs copyWith({bool? enabled, bool? passthrough, bool? loaded}) => StatusOverlayPrefs(
    enabled: enabled ?? this.enabled,
    passthrough: passthrough ?? this.passthrough,
    loaded: loaded ?? this.loaded,
  );
}

class StatusOverlayPrefsController extends Notifier<StatusOverlayPrefs> {
  static const _enabledKey = 'status_overlay_enabled_v1';
  static const _passthroughKey = 'status_overlay_passthrough_v1';

  @override
  StatusOverlayPrefs build() {
    unawaited(_load());
    return const StatusOverlayPrefs();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!ref.mounted) return;
      state = StatusOverlayPrefs(
        enabled: prefs.getBool(_enabledKey) ?? false,
        passthrough: prefs.getBool(_passthroughKey) ?? false,
        loaded: true,
      );
    } catch (_) {
      if (ref.mounted) state = state.copyWith(loaded: true);
    }
  }

  Future<void> setEnabled(bool value) async {
    state = state.copyWith(enabled: value, loaded: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_enabledKey, value);
    } catch (_) {}
  }

  Future<void> setPassthrough(bool value) async {
    state = state.copyWith(passthrough: value, loaded: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_passthroughKey, value);
    } catch (_) {}
  }
}

final statusOverlayPrefsProvider = NotifierProvider<StatusOverlayPrefsController, StatusOverlayPrefs>(
  StatusOverlayPrefsController.new,
);

/// Wire payload pushed to Android's `StatusOverlayPlugin`.
@immutable
class StatusOverlayPayload {
  const StatusOverlayPayload({
    required this.phase,
    required this.text,
    this.startedAtMs,
    this.canStop = false,
    this.passthrough = false,
  });

  /// One of `thinking`, `tool`, `replying`, `attention`, `stopping`, `done`, `error`.
  final String phase;
  final String text;
  final int? startedAtMs;
  final bool canStop;
  final bool passthrough;

  Map<String, Object?> toMap() => {
    'visible': true,
    'phase': phase,
    'text': text,
    'startedAtMs': startedAtMs,
    'canStop': canStop,
    'passthrough': passthrough,
  };

  @override
  bool operator ==(Object other) =>
      other is StatusOverlayPayload &&
      phase == other.phase &&
      text == other.text &&
      startedAtMs == other.startedAtMs &&
      canStop == other.canStop &&
      passthrough == other.passthrough;

  @override
  int get hashCode => Object.hash(phase, text, startedAtMs, canStop, passthrough);
}

/// MethodChannel bridge to Android's `StatusOverlayPlugin`.
class StatusOverlayChannel {
  StatusOverlayChannel([MethodChannel? channel])
    : _channel = channel ?? const MethodChannel('io.github.ccch1mneyyy.dsh_app/status_overlay') {
    _channel.setMethodCallHandler(_handleNativeCall);
  }

  final MethodChannel _channel;
  final StreamController<void> _stopController = StreamController<void>.broadcast();
  final StreamController<void> _openController = StreamController<void>.broadcast();

  Stream<void> get onStopPressed => _stopController.stream;
  Stream<void> get onOpenApp => _openController.stream;

  Future<Object?> _handleNativeCall(MethodCall call) async {
    switch (call.method) {
      case 'onStopPressed':
        _stopController.add(null);
      case 'onOpenApp':
        _openController.add(null);
    }
    return null;
  }

  Future<bool> canDrawOverlays() async {
    try {
      return await _channel.invokeMethod<bool>('canDrawOverlays') == true;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> openOverlaySettings() async {
    try {
      return await _channel.invokeMethod<bool>('openOverlaySettings') == true;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<void> update(StatusOverlayPayload payload) async {
    try {
      await _channel.invokeMethod<void>('update', payload.toMap());
    } on MissingPluginException {
      // Non-Android / widget tests.
    } on PlatformException {
      // Permission revoked or window unavailable.
    }
  }

  Future<void> hide() async {
    try {
      await _channel.invokeMethod<void>('hide');
    } on MissingPluginException {
      // Non-Android / widget tests.
    } on PlatformException {
      // Ignore detach races.
    }
  }

  void dispose() {
    _channel.setMethodCallHandler(null);
    unawaited(_stopController.close());
    unawaited(_openController.close());
  }
}

final statusOverlayChannelProvider = Provider<StatusOverlayChannel>((ref) {
  final channel = StatusOverlayChannel();
  ref.onDispose(channel.dispose);
  return channel;
});

final statusOverlayPermissionProvider = FutureProvider<bool>((ref) async {
  return ref.watch(statusOverlayChannelProvider).canDrawOverlays();
});

/// Active preview state triggered from Settings so the user can drag the pill
/// and test passthrough / stop without starting a live agent turn.
class StatusOverlayPreviewController extends Notifier<int?> {
  @override
  int? build() => null;

  void start(int startedAtMs) => state = startedAtMs;
  void clear() => state = null;
}

final statusOverlayPreviewProvider = NotifierProvider<StatusOverlayPreviewController, int?>(
  StatusOverlayPreviewController.new,
);

/// Extracts a concise command/path hint from a running [ToolChatItem]'s JSON arguments.
String formatOverlayToolLabel(ToolChatItem tool) {
  final name = tool.name.trim();
  final raw = tool.arguments.trim();
  if (raw.isEmpty) return name;
  try {
    final decoded = jsonDecode(raw);
    if (decoded is Map) {
      for (final key in const ['command', 'cmd', 'CommandLine', 'path', 'Path', 'url', 'query']) {
        final v = decoded[key];
        if (v is String) {
          final firstLine = v.trim().split('\n').first.trim();
          if (firstLine.isNotEmpty) {
            final clipped = firstLine.length > 80 ? '${firstLine.substring(0, 80)}…' : firstLine;
            return '$name: $clipped';
          }
        }
      }
    }
  } catch (_) {
    // Partial JSON while tool arguments are still streaming.
  }
  return name;
}

/// Derives the active background overlay payload for either a DSH [chat] or an
/// external ACP [agentChat]. Returns null when the overlay should be hidden.
StatusOverlayPayload? deriveStatusOverlayPayload({
  required bool isForeground,
  required StatusOverlayPrefs prefs,
  required bool external,
  required L10n l10n,
  ChatState? chat,
  AgentChatView? agentChat,
  int? fallbackStartedAtMs,
}) {
  if (!prefs.enabled || isForeground) return null;

  final List<ChatItem> items;
  final List<TurnTrace> turns;
  final bool hasApproval;
  final String? approvalToolName;
  final bool hasQuestion;
  final bool stopping;
  final bool running;
  final bool starting;

  if (external) {
    final view = agentChat;
    if (view == null) return null;
    items = view.items;
    turns = view.turns;
    final approval = view.approvals.firstOrNull;
    hasApproval = approval != null;
    approvalToolName = approval?.toolName;
    hasQuestion = view.questions.isNotEmpty;
    stopping = view.stopping;
    starting = view.opening || view.waking;
    running = view.running || starting || view.pending != null;
  } else {
    final state = chat;
    if (state == null) return null;
    items = state.items;
    turns = state.turns;
    final approval = state.openApproval;
    hasApproval = approval != null;
    approvalToolName = approval?.toolName;
    hasQuestion = state.questions.isNotEmpty;
    stopping = state.stopping;
    starting = false;
    running = state.running;
  }

  final openTurnStart = turns.isNotEmpty && turns.last.running
      ? turns.last.start.millisecondsSinceEpoch
      : fallbackStartedAtMs;

  if (hasApproval) {
    final suffix = (approvalToolName != null && approvalToolName.trim().isNotEmpty)
        ? ' · ${approvalToolName.trim()}'
        : '';
    return StatusOverlayPayload(
      phase: 'attention',
      text: '${l10n.statusOverlayApproval}$suffix',
      startedAtMs: openTurnStart,
      canStop: true,
      passthrough: prefs.passthrough,
    );
  }

  if (hasQuestion) {
    return StatusOverlayPayload(
      phase: 'attention',
      text: l10n.statusOverlayQuestion,
      startedAtMs: openTurnStart,
      canStop: true,
      passthrough: prefs.passthrough,
    );
  }

  if (stopping) {
    return StatusOverlayPayload(
      phase: 'stopping',
      text: l10n.statusOverlayStopping,
      startedAtMs: openTurnStart,
      canStop: false,
      passthrough: prefs.passthrough,
    );
  }

  if (!running) return null;

  // Inspect the tail of the transcript for an active tool call or streaming reply.
  ToolChatItem? activeTool;
  AssistantChatItem? streamingAssistant;
  for (var i = items.length - 1; i >= 0; i--) {
    final item = items[i];
    if (item is ToolChatItem) {
      if (item.status == ToolStatus.awaitingApproval ||
          item.status == ToolStatus.running ||
          item.status == ToolStatus.streaming) {
        activeTool = item;
        break;
      }
    } else if (item is AssistantChatItem && item.streaming) {
      streamingAssistant ??= item;
    } else if (item is UserChatItem) {
      break;
    }
  }

  if (activeTool != null) {
    if (activeTool.status == ToolStatus.awaitingApproval) {
      return StatusOverlayPayload(
        phase: 'attention',
        text: '${l10n.statusOverlayApproval} · ${activeTool.name}',
        startedAtMs: openTurnStart,
        canStop: true,
        passthrough: prefs.passthrough,
      );
    }
    return StatusOverlayPayload(
      phase: 'tool',
      text: formatOverlayToolLabel(activeTool),
      startedAtMs: openTurnStart,
      canStop: true,
      passthrough: prefs.passthrough,
    );
  }

  if (streamingAssistant != null && streamingAssistant.text.trim().isNotEmpty) {
    return StatusOverlayPayload(
      phase: 'replying',
      text: l10n.statusOverlayReplying,
      startedAtMs: openTurnStart,
      canStop: true,
      passthrough: prefs.passthrough,
    );
  }

  return StatusOverlayPayload(
    phase: 'thinking',
    text: starting ? l10n.statusOverlayStarting : l10n.statusOverlayThinking,
    startedAtMs: openTurnStart,
    canStop: true,
    passthrough: prefs.passthrough,
  );
}
