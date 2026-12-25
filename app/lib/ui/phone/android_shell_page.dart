import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../feel/feel.dart';
import '../../l10n/l10n.dart';
import '../../phone/android_shell_channel.dart';
import '../../state/phone_state.dart';
import '../common/list_page_row.dart';
import '../common/risk_notice.dart';
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import 'phone_widgets.dart';

String androidShellErrorText(L10n l10n, String code) => switch (code) {
  'disabled' => l10n.androidShellErrorDisabled,
  'stopped' => l10n.androidShellErrorStopped,
  'notConnected' => l10n.androidShellErrorNotConnected,
  'shizukuMissing' => l10n.androidShellErrorShizukuMissing,
  'shizukuStopped' => l10n.androidShellErrorShizukuStopped,
  'permissionRequired' => l10n.androidShellErrorPermissionRequired,
  'connectFailed' => l10n.androidShellErrorConnectFailed,
  'identityChanged' => l10n.androidShellErrorIdentityChanged,
  'helperStartFailed' => l10n.androidShellErrorHelperStartFailed,
  'busy' => l10n.androidShellErrorBusy,
  'invalidArguments' => l10n.androidShellErrorInvalidArguments,
  'cancelled' => l10n.androidShellErrorCancelled,
  'timeout' || 'rootTimeout' => l10n.androidShellErrorTimeout,
  'confirmationDenied' => l10n.androidShellErrorConfirmationDenied,
  'cleanupFailed' => l10n.androidShellErrorCleanupFailed,
  'locked' => l10n.androidShellErrorLocked,
  'confirmationUnavailable' => l10n.androidShellErrorConfirmationUnavailable,
  'transportLost' => l10n.androidShellErrorTransportLost,
  'protocolMismatch' => l10n.androidShellErrorProtocolMismatch,
  'nativeUnavailable' => l10n.androidShellErrorNativeUnavailable,
  'invalidResponse' => l10n.androidShellErrorInvalidResponse,
  'stopFailed' => l10n.androidShellErrorStopFailed,
  'rootUnavailable' => l10n.androidShellErrorRootUnavailable,
  'rootCancelled' => l10n.androidShellErrorRootCancelled,
  'rootStartFailed' => l10n.androidShellErrorRootStartFailed,
  _ => l10n.androidShellErrorUnknown,
};

/// Setup is separate from screen control; only its master switch gates enabling.
class AndroidShellPage extends ConsumerStatefulWidget {
  const AndroidShellPage({super.key});

  @override
  ConsumerState<AndroidShellPage> createState() => _AndroidShellPageState();
}

class _AndroidShellPageState extends ConsumerState<AndroidShellPage> {
  static const _channel = AndroidShellChannel();
  static const _margin = EdgeInsets.fromLTRB(16, 12, 16, 12);

  late final AppLifecycleListener _lifecycle;
  AndroidShellStatus _status = const AndroidShellStatus();
  bool _loading = true;
  bool _busy = false;
  bool _stopping = false;
  String? _errorCode;
  int _read = 0;
  int _operation = 0;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        unawaited(ref.read(phoneProvider.notifier).refreshStatus());
        unawaited(_refresh());
      },
    );
    unawaited(_refresh());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final read = ++_read;
    final status = await _channel.status();
    if (!mounted || read != _read) return;
    setState(() {
      _status = status;
      _loading = false;
    });
  }

  Future<void> _run(Future<AndroidShellResult> Function() action) async {
    if (_busy || _stopping || !_status.supported) return;
    final operation = ++_operation;
    setState(() {
      _busy = true;
      _errorCode = null;
    });
    try {
      final result = await action();
      if (!mounted || operation != _operation) return;
      setState(() => _errorCode = result.ok ? null : result.errorCode ?? 'invalidResponse');
      await _refresh();
    } finally {
      if (mounted && operation == _operation) setState(() => _busy = false);
    }
  }

  Future<void> _toggle(bool enabled) => _run(() async {
    if (enabled) {
      final l10n = context.l10n;
      final accepted = await confirmRisk(
        context,
        _status.backend == AndroidShellBackend.root
            ? RiskNotices.androidShellRoot
            : RiskNotice(
                id: 'phone.android-shell.enable',
                level: RiskLevel.high,
                title: l10n.androidShellRiskTitle,
                body: l10n.androidShellRiskBody,
                action: l10n.androidShellRiskAction,
              ),
      );
      if (!accepted || !mounted) return const AndroidShellResult(true);
      final phone = ref.read(phoneProvider);
      if (!phone.loaded || !phone.status.ready || !phone.status.enabled) {
        return const AndroidShellResult(false, errorCode: 'disabled');
      }
    }
    return _channel.configure(enabled: enabled, backend: _status.backend);
  });

  /// Root runs every command as UID 0: switching to it is confirmed each time.
  Future<void> _selectBackend(AndroidShellBackend backend) => _run(() async {
    if (backend == AndroidShellBackend.root) {
      final accepted = await confirmRisk(context, RiskNotices.androidShellRoot);
      if (!accepted || !mounted) return const AndroidShellResult(true);
    }
    return _channel.configure(enabled: _status.enabled, backend: backend);
  });

  Future<void> _authorize() =>
      _run(() async => AndroidShellResult(await _channel.requestPermission(), errorCode: 'permissionRequired'));

  /// Stop remains available while a pairing/connection request is pending.
  Future<void> _stop() async {
    if (_stopping) return;
    final operation = ++_operation;
    setState(() {
      _stopping = true;
      _errorCode = null;
    });
    try {
      final stopped = await _channel.stop();
      if (!mounted || operation != _operation) return;
      setState(() => _errorCode = stopped ? null : 'stopFailed');
      await _refresh();
    } finally {
      if (mounted && operation == _operation) {
        setState(() {
          _stopping = false;
          _busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(phoneSettingsObservingProvider);
    final l10n = context.l10n;
    final phone = ref.watch(phoneProvider);
    final canSetup = !_loading && _status.supported && !_busy && !_stopping;
    final canEnable = canSetup && phone.loaded && phone.status.ready && phone.status.enabled;
    final reasonCode = _status.reasonCode;
    final timeout = _status.limits['maxTimeoutMs'];
    final output = _status.limits['maxOutputBytes'];
    final backend = _status.backend;
    final shizuku = backend == AndroidShellBackend.shizuku;
    final backends = [
      AndroidShellBackend.shizuku,
      AndroidShellBackend.root,
    ];
    final setUp = switch (backend) {
      AndroidShellBackend.shizuku => _status.shizuku.granted,
      AndroidShellBackend.root => _status.root.available,
    };
    final authorize = ListPageRow(
      key: const ValueKey('android-shell-authorize'),
      title: l10n.androidShellAuthorize,
      titleMaxLines: 2,
      subtitle: !_status.shizuku.installed
          ? l10n.androidShellErrorShizukuMissing
          : !_status.shizuku.running
          ? l10n.androidShellErrorShizukuStopped
          : null,
      subtitleMaxLines: 3,
      onTap: canSetup ? () => unawaited(_authorize()) : null,
    );
    return AppPage.list(
      title: l10n.androidShellTitle,
      children: [
        PhoneNote(tone: NoteTone.warn, text: l10n.androidShellConfirmationNote),
        if (!phone.status.enabled) PhoneNote(text: l10n.androidShellMasterOff),
        ListPageCard(
          margin: _margin,
          children: [
            ListPageRow(
              icon: AppIcons.terminal,
              title: l10n.androidShellEnable,
              titleMaxLines: 2,
              trailing: Switch(
                key: const ValueKey('android-shell-enable'),
                value: _status.enabled,
                onChanged: feelToggle(
                  canEnable || (canSetup && _status.enabled) ? (value) => unawaited(_toggle(value)) : null,
                ),
              ),
            ),
            ListPageRow(
              title: l10n.androidShellStatus,
              subtitle: _loading
                  ? l10n.phoneNotReadyYet
                  : !_status.supported
                  ? androidShellErrorText(l10n, reasonCode ?? 'invalidResponse')
                  : reasonCode != null
                  ? androidShellErrorText(l10n, reasonCode)
                  : !_status.enabled
                  ? l10n.androidShellErrorDisabled
                  : _status.ready
                  ? l10n.androidShellReady
                  : l10n.androidShellErrorNotConnected,
              subtitleMaxLines: 6,
            ),
            ListPageRow(title: l10n.androidShellRefresh, onTap: _loading ? null : () => unawaited(_refresh())),
          ],
        ),
        if (_errorCode case final code?)
          PhoneNote(
            key: const ValueKey('android-shell-operation-error'),
            tone: NoteTone.warn,
            text: androidShellErrorText(l10n, code),
          ),
        ListPageCard(
          margin: _margin,
          title: l10n.androidShellBackend,
          children: [
            for (final option in backends)
              Semantics(
                selected: backend == option,
                inMutuallyExclusiveGroup: true,
                child: ListPageRow(
                  key: ValueKey('android-shell-backend-${option.name}'),
                  leading: Icon(backend == option ? AppIcons.radioOn : AppIcons.radioOff),
                  title: switch (option) {
                    AndroidShellBackend.shizuku => 'Shizuku',
                    AndroidShellBackend.root => l10n.androidShellRootBackend,
                  },
                  onTap: !canSetup || backend == option ? null : () => unawaited(_selectBackend(option)),
                ),
              ),
          ],
        ),
        if (backend == AndroidShellBackend.root && !setUp)
          PhoneNote(
            key: const ValueKey('android-shell-root-locked'),
            tone: NoteTone.warn,
            text: l10n.androidShellErrorRootUnavailable,
          ),
        if (shizuku && !_status.shizuku.granted)
          ListPageCard(margin: _margin, children: [authorize]),
        if (!_status.ready && setUp)
          ListPageCard(
            margin: _margin,
            children: [
              ListPageRow(
                key: ValueKey(switch (backend) {
                  AndroidShellBackend.shizuku => 'android-shell-connect-shizuku',
                  AndroidShellBackend.root => 'android-shell-connect-root',
                }),
                title: switch (backend) {
                  AndroidShellBackend.shizuku => l10n.androidShellConnectChannel,
                  AndroidShellBackend.root => l10n.androidShellConnectRoot,
                },
                titleMaxLines: 2,
                subtitle: !_status.enabled ? l10n.androidShellErrorDisabled : null,
                onTap: canSetup && _status.enabled ? () => unawaited(_run(_channel.connect)) : null,
              ),
            ],
          ),
        ListPageCard(
          margin: _margin,
          children: [
            ListPageRow(
              key: const ValueKey('android-shell-stop'),
              icon: AppIcons.stop,
              title: l10n.androidShellStop,
              titleMaxLines: 2,
              danger: true,
              onTap: _loading || _stopping ? null : () => unawaited(_stop()),
            ),
          ],
        ),
        PhoneOptionsFold(
          key: const ValueKey('android-shell-details'),
          title: l10n.androidShellDetails,
          children: [
            PhoneNote(text: l10n.androidShellSubtitle),
            PhoneNote(text: l10n.androidShellEnableHint),
            PhoneNote(
              text: switch (backend) {
                AndroidShellBackend.shizuku => l10n.androidShellShizukuHint,
                AndroidShellBackend.root => l10n.androidShellRootHint,
              },
            ),
            ListPageCard(
              margin: _margin,
              children: [
                ListPageRow(
                  key: const ValueKey('android-shell-uid'),
                  title: l10n.androidShellUid,
                  value: _status.uid?.toString() ?? l10n.androidShellUidUnknown,
                ),
                if (timeout != null && output != null)
                  ListPageRow(title: l10n.androidShellLimits(timeout ~/ 1000, output), titleMaxLines: 3),
                if (reasonCode != null)
                  ListPageRow(
                    key: const ValueKey('android-shell-reason'),
                    title: l10n.androidShellErrorCode(reasonCode),
                    titleMaxLines: 3,
                  ),
                if (_errorCode case final code?) ListPageRow(title: l10n.androidShellErrorCode(code), titleMaxLines: 3),
                ...switch (backend) {
                  AndroidShellBackend.shizuku => [
                    _fact(l10n.androidShellInstalled, _status.shizuku.installed),
                    _fact(l10n.androidShellRunning, _status.shizuku.running),
                    _fact(l10n.androidShellGranted, _status.shizuku.granted),
                    if (_status.shizuku.granted) authorize,
                  ],
                  AndroidShellBackend.root => [
                    _fact(l10n.androidShellRootAvailable, setUp),
                    _fact(l10n.androidShellConnected, _status.root.connected),
                  ],
                },
              ],
            ),
            if (shizuku) PhoneNote(text: l10n.androidShellAuthorizeHint),
            PhoneNote(text: l10n.androidShellStopHint),
          ],
        ),
      ],
    );
  }

  Widget _fact(String title, bool ready) => ListPageRow(
    title: title,
    titleMaxLines: 2,
    value: ready ? context.l10n.phoneReady : context.l10n.phoneNotReadyYet,
  );
}
