import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../state/update_state.dart';
import '../../update/privileged_installer.dart';
import '../theme/app_icons.dart';
import 'settings_widgets.dart';

/// Root and Shizuku as authorization backends for self-update: the 自更新
/// section of 设置 › 系统权限. It shows status and requests authorization; it
/// exposes no command ability.
class PrivilegeSection extends ConsumerStatefulWidget {
  const PrivilegeSection({super.key});

  @override
  ConsumerState<PrivilegeSection> createState() => _PrivilegeSectionState();
}

class _PrivilegeSectionState extends ConsumerState<PrivilegeSection> {
  PrivilegedInstaller get _installer => ref.read(privilegedInstallerProvider);

  PrivilegedInstallStatus _status = const PrivilegedInstallStatus();
  bool _loading = true;
  bool _busy = false;
  bool _shizukuRequestFailed = false;
  bool? _rootGranted;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: () => unawaited(_refresh()));
    unawaited(_refresh());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final status = await _installer.status();
    if (!mounted) return;
    setState(() {
      _status = status;
      _loading = false;
    });
  }

  Future<void> _authorizeShizuku() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _shizukuRequestFailed = false;
    });
    var asked = false;
    try {
      asked = await _installer.requestShizukuPermission();
    } catch (_) {
      asked = false;
    }
    await _refresh();
    if (!mounted) return;
    setState(() {
      _busy = false;
      _shizukuRequestFailed = !asked;
    });
  }

  Future<void> _requestRoot() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _rootGranted = null;
    });
    var granted = false;
    try {
      granted = await _installer.requestRootPermission();
    } catch (_) {
      granted = false;
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _rootGranted = granted;
    });
  }

  String _shizukuStatus(L10n l10n, PrivilegedInstallStatus s) {
    if (_loading) return l10n.privilegeLoading;
    if (!s.supported || s.errorCode != null) return l10n.privilegeStatusUnavailable;
    if (!s.shizukuInstalled) return l10n.privilegeShizukuMissing;
    if (!s.shizukuRunning) return l10n.privilegeShizukuStopped;
    return s.shizukuGranted ? l10n.privilegeShizukuGranted : l10n.privilegeShizukuNotGranted;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = _status;
    final canAuthorize =
        !_loading &&
        !_busy &&
        s.supported &&
        s.errorCode == null &&
        s.shizukuInstalled &&
        s.shizukuRunning &&
        !s.shizukuGranted;
    final rootResult = _rootGranted == null
        ? null
        : (_rootGranted! ? l10n.privilegeRootGranted : l10n.privilegeRootDenied);
    return SettingsSection(
      key: const ValueKey('access-section-privilege'),
      title: l10n.privilegeSectionTitle,
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.privilegeIntro),
          const SizedBox(height: 6),
          Text(l10n.privilegeShizukuHint),
          if (_shizukuRequestFailed) ...[
            const SizedBox(height: 6),
            Text(l10n.privilegeShizukuRequestFailed),
          ],
        ],
      ),
      children: [
        SettingsTile(
          icon: AppIcons.redacted,
          tinted: false,
          title: l10n.privilegeShizukuTitle,
          subtitle: _shizukuStatus(l10n, s),
        ),
        if (canAuthorize)
          SettingsTile(
            title: l10n.privilegeShizukuAuthorize,
            onTap: () => unawaited(_authorizeShizuku()),
          ),
        SettingsTile(
          icon: AppIcons.redacted,
          tinted: false,
          title: l10n.privilegeRootTitle,
          subtitle: l10n.privilegeRootHint,
        ),
        SettingsTile(
          title: l10n.privilegeRootRequest,
          subtitle: rootResult,
          onTap: _busy ? null : () => unawaited(_requestRoot()),
        ),
        SettingsTile(
          icon: AppIcons.refresh,
          tinted: false,
          title: l10n.privilegeRefresh,
          onTap: _loading || _busy ? null : () => unawaited(_refresh()),
        ),
      ],
    );
  }
}
