import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../notify/status_overlay.dart';
import '../../state/android_features.dart';
import '../../state/hosts_state.dart';
import '../../state/notify_state.dart';
import '../common/list_page_row.dart';
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import '../theme/theme.dart';
import 'settings_widgets.dart';

/// Re-reads what the system allows whenever the app comes back (the person may
/// have just changed it in system settings).
mixin _RefreshOnResume<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  AppLifecycleListener? _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        ref.invalidate(notifySystemStatusProvider);
        ref.invalidate(statusOverlayPermissionProvider);
      },
    );
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    super.dispose();
  }
}

/// 设置 → 对话 → 通知: the current state at a glance; opens [NotificationSettingsPage].
class NotificationSettingsTile extends ConsumerStatefulWidget {
  const NotificationSettingsTile({super.key, this.tint = 3});

  /// The hub group's hue.
  final int tint;

  @override
  ConsumerState<NotificationSettingsTile> createState() => _NotificationSettingsTileState();
}

class _NotificationSettingsTileState extends ConsumerState<NotificationSettingsTile>
    with _RefreshOnResume<NotificationSettingsTile> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = DshColors.of(context);
    final prefs = ref.watch(notifyPrefsProvider);
    final system = ref.watch(notifySystemStatusProvider).value ?? const NotifySystemStatus();
    final Widget value;
    if (!prefs.enabled) {
      value = Text(l10n.pluginsTurnedOff, style: TextStyle(color: colors.textTertiary));
    } else if (!system.allOpen) {
      value = Text(
        system.enabled ? l10n.pluginsNotificationsPartlyBlocked : l10n.pluginsNotificationsBlocked,
        style: TextStyle(color: colors.warning),
      );
    } else {
      value = Text(l10n.pluginsTurnedOn);
    }
    return SettingsTile(
      icon: AppIcons.notificationsOn,
      tint: widget.tint,
      spot: SettingsIndex.entry(SettingsPageId.notifications),
      value: value,
      onTap: () =>
          Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const NotificationSettingsPage())),
    );
  }
}

/// Master switch, one switch per kind of event, and the way back to the
/// system settings when notifications are blocked there.
class NotificationSettingsPage extends ConsumerStatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  ConsumerState<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends ConsumerState<NotificationSettingsPage>
    with _RefreshOnResume<NotificationSettingsPage> {
  bool get _ohos => ref.read(operatingSystemProvider) == 'ohos';
  bool get _ios => wordsForIos || ref.read(operatingSystemProvider) == 'ios';

  void _settingsFailed() => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        _ios
            ? appL10n.iosNotificationSettingsFailed
            : _ohos
            ? appL10n.harmonyNotificationSettingsFailed
            : appL10n.pluginsNotificationSettingsFailed,
      ),
    ),
  );

  Future<void> _openSystem({String? channel}) async {
    final opened = await ref.read(notifyChannelProvider).openSettings(channel: channel);
    if (!mounted) return;
    _readAgainOnHarmony();
    if (!opened) _settingsFailed();
  }

  /// On iOS, `.notDetermined` answers a direct permission prompt before falling
  /// back to system Settings (where previously denied permissions live).
  Future<void> _enableNotifications() async {
    if (_ios) {
      final granted = await ref.read(notifyChannelProvider).requestPermission();
      if (!mounted) return;
      ref.invalidate(notifySystemStatusProvider);
      if (granted) return;
    }
    await _openSystem();
  }

  Future<void> _toggleEnabled(bool value, NotifySystemStatus system) async {
    await ref.read(notifyPrefsProvider.notifier).setEnabled(value);
    if (value && _ios && !system.enabled) {
      await ref.read(notifyChannelProvider).requestPermission();
      if (mounted) ref.invalidate(notifySystemStatusProvider);
    }
  }

  Future<void> _sendTestNotification() async {
    final channel = ref.read(notifyChannelProvider);
    if (_ios && !(await channel.status()).enabled) {
      await channel.requestPermission();
      if (mounted) ref.invalidate(notifySystemStatusProvider);
    }
    if (!mounted) return;
    final sent = await channel.tryShow(
      NotifyPost(
        group: notifyGroup(HostRef.local, 'test'),
        key: 'test',
        attention: false,
        title: appL10n.pluginsTestNotificationTitle,
        text: appL10n.pluginsTestNotificationBody,
        fullText: appL10n.pluginsTestNotificationBody,
        publicText: appL10n.pluginsTestNotificationPublic,
        sessionId: 'test',
        host: HostRef.local,
        kind: 'test',
        reAlert: true,
      ),
      stillCurrent: () => mounted,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(sent ? appL10n.pluginsTestNotificationSent : appL10n.pluginsTestNotificationBlocked)),
    );
  }

  Future<void> _toggleStatusOverlay(bool value) async {
    await ref.read(statusOverlayPrefsProvider.notifier).setEnabled(value);
    if (!value) {
      ref.read(statusOverlayPreviewProvider.notifier).clear();
      await ref.read(statusOverlayChannelProvider).hide();
      return;
    }
    final permitted = await ref.read(statusOverlayChannelProvider).canDrawOverlays();
    if (!mounted) return;
    ref.invalidate(statusOverlayPermissionProvider);
    if (!permitted) {
      await ref.read(statusOverlayChannelProvider).openOverlaySettings();
    }
  }

  Future<void> _openOverlayPermission() async {
    await ref.read(statusOverlayChannelProvider).openOverlaySettings();
    if (mounted) ref.invalidate(statusOverlayPermissionProvider);
  }

  Future<void> _previewStatusOverlay() async {
    final permitted = await ref.read(statusOverlayChannelProvider).canDrawOverlays();
    if (!mounted) return;
    ref.invalidate(statusOverlayPermissionProvider);
    if (!permitted) {
      await ref.read(statusOverlayChannelProvider).openOverlaySettings();
      return;
    }
    ref.read(statusOverlayPreviewProvider.notifier).start(DateTime.now().millisecondsSinceEpoch);
  }

  /// On HarmonyOS a half-sheet over the app, closed by now: there may be no resume to read again on.
  void _readAgainOnHarmony() {
    if (!_ohos) return;
    ref.invalidate(notifySystemStatusProvider);
  }

  Widget? _systemNote(NotifySystemStatus system) {
    if (system.allOpen) return null;
    final String title;
    final String text;
    String? channel;
    VoidCallback? onOpen;
    if (!system.enabled) {
      title = appL10n.pluginsSystemNotificationsOff;
      text = appL10n.pluginsBackgroundNoAlerts;
      onOpen = () => unawaited(_enableNotifications());
    } else if (_ohos) {
      // One system slot carries both kinds of alert: there is one switch to name.
      title = appL10n.harmonyAlertsOffTitle;
      text = appL10n.harmonyAlertsOffText;
    } else if (!system.attention) {
      title = appL10n.pluginsApprovalNotificationsOff;
      text = appL10n.pluginsBackgroundNoApprovalAlerts;
      channel = 'attention';
    } else if (!system.failed) {
      title = appL10n.pluginsFailedNotificationsOff;
      text = appL10n.pluginsBackgroundNoFailedAlerts;
      channel = 'failed';
    } else {
      title = appL10n.pluginsDoneNotificationsOff;
      text = appL10n.pluginsBackgroundNoDoneAlerts;
      channel = 'done';
    }
    return _NotifyNote(
      icon: AppIcons.notificationsOff,
      title: title,
      text: text,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      action: TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: DshColors.of(context).onWarningContainer,
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(horizontal: 0),
        ),
        iconAlignment: IconAlignment.end,
        icon: const Icon(AppIcons.forward, size: 16),
        onPressed: onOpen ?? () => unawaited(_openSystem(channel: channel)),
        label: Text(appL10n.pluginsTurnOn),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final prefs = ref.watch(notifyPrefsProvider);
    final notifier = ref.read(notifyPrefsProvider.notifier);
    final overlayPrefs = ref.watch(statusOverlayPrefsProvider);
    final overlayNotifier = ref.read(statusOverlayPrefsProvider.notifier);
    final overlayPermitted = ref.watch(statusOverlayPermissionProvider).value ?? false;
    final system = ref.watch(notifySystemStatusProvider).value ?? const NotifySystemStatus();
    final ohos = ref.watch(operatingSystemProvider) == 'ohos';
    final ios = wordsForIos || ref.watch(operatingSystemProvider) == 'ios';
    final on = prefs.enabled;
    final note = on ? _systemNote(system) : null;

    return AppPage.list(
      title: l10n.pluginsNotifications,
      subtitle: Text(l10n.pluginsNotificationsDescription),
      children: [
        ?note,
        SettingsSection(
          children: [
            SettingsSwitchTile(
              spot: Spots.notifyEnabled,
              subtitle: l10n.pluginsNotificationsAndBanners,
              value: on,
              onChanged: (v) => unawaited(_toggleEnabled(v, system)),
            ),
          ],
        ),
        SettingsSection(
          title: l10n.pluginsAlerts,
          footer: Text(
            ohos
                ? l10n.harmonyAlertsRequirement
                : ios
                ? l10n.iosRemoteAlertsRequirement
                : l10n.pluginsRemoteAlertsRequirement,
          ),
          children: [
            SettingsSwitchTile(
              spot: Spots.notifyDone,
              subtitle: prefs.hideDetails ? null : l10n.pluginsReplyPreview,
              value: prefs.done,
              onChanged: on ? (v) => unawaited(notifier.setDone(v)) : null,
            ),
            SettingsSwitchTile(
              spot: Spots.notifyFailed,
              subtitle: l10n.pluginsErrorOrStoppedDescription,
              value: prefs.failed,
              onChanged: on ? (v) => unawaited(notifier.setFailed(v)) : null,
            ),
            SettingsSwitchTile(
              spot: Spots.notifyApproval,
              subtitle: l10n.pluginsApprovalDescription,
              value: prefs.approval,
              onChanged: on ? (v) => unawaited(notifier.setApproval(v)) : null,
            ),
            SettingsSwitchTile(
              spot: Spots.notifyQuestion,
              subtitle: l10n.pluginsQuestionsDescription,
              value: prefs.question,
              onChanged: on ? (v) => unawaited(notifier.setQuestion(v)) : null,
            ),
            SettingsSwitchTile(
              title: l10n.notifyHideDetails,
              subtitle: l10n.notifyHideDetailsHint,
              value: prefs.hideDetails,
              onChanged: (v) => unawaited(notifier.setHideDetails(v)),
            ),
          ],
        ),
        if (!ohos && !ios)
          SettingsSection(
            title: l10n.statusOverlaySection,
            footer: Text(l10n.statusOverlayFooter),
            children: [
              SettingsSwitchTile(
                title: l10n.statusOverlayEnabled,
                subtitle: l10n.statusOverlayEnabledHint,
                value: overlayPrefs.enabled,
                onChanged: (v) => unawaited(_toggleStatusOverlay(v)),
              ),
              if (overlayPrefs.enabled && !overlayPermitted)
                ListPageRow(
                  icon: AppIcons.notificationsOff,
                  title: l10n.statusOverlayPermissionMissing,
                  subtitle: l10n.statusOverlayGrantPermission,
                  onTap: () => unawaited(_openOverlayPermission()),
                ),
              if (overlayPrefs.enabled)
                SettingsSwitchTile(
                  title: l10n.statusOverlayPassthrough,
                  subtitle: l10n.statusOverlayPassthroughHint,
                  value: overlayPrefs.passthrough,
                  onChanged: (v) => unawaited(overlayNotifier.setPassthrough(v)),
                ),
              if (overlayPrefs.enabled && overlayPermitted)
                ListPageRow(
                  title: l10n.statusOverlayTestTitle,
                  subtitle: l10n.statusOverlayTestSubtitle,
                  subtitleMaxLines: 3,
                  chevron: false,
                  trailing: TextButton(
                    onPressed: () => unawaited(_previewStatusOverlay()),
                    child: Text(l10n.statusOverlayTestAction),
                  ),
                  onTap: () => unawaited(_previewStatusOverlay()),
                ),
            ],
          ),
        SettingsSection(
          title: l10n.pluginsSystemSettings,
          // Android posts a public version for the lock screen; here the real text goes to the system.
          footer: Text(ohos ? l10n.harmonyLockScreenPrivacy : l10n.pluginsLockScreenPrivacy),
          children: [
            SettingsTile(
              spot: Spots.notifySystem,
              subtitle: ohos
                  ? l10n.harmonyEnableBanner
                  : ios
                  ? l10n.iosEnableBanners
                  : l10n.pluginsEnableFloatingNotifications,
              onTap: () => unawaited(_openSystem()),
            ),
            ListPageRow(
              title: l10n.pluginsSendTestNotification,
              subtitle: l10n.pluginsSendTestNotificationSubtitle,
              chevron: false,
              trailing: TextButton(
                onPressed: on ? () => unawaited(_sendTestNotification()) : null,
                child: Text(l10n.pluginsSendTestAction),
              ),
              onTap: on ? () => unawaited(_sendTestNotification()) : null,
            ),
          ],
        ),
      ],
    );
  }
}

/// A tinted warning callout above the notification switches.
class _NotifyNote extends StatelessWidget {
  const _NotifyNote({required this.title, required this.text, required this.icon, required this.action, required this.margin});

  final String title;
  final String text;
  final IconData icon;
  final Widget? action;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = DshColors.of(context);
    final fg = colors.onWarningContainer;
    return Padding(
      padding: margin,
      child: Semantics(
        container: true,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: colors.warningContainer,
            shape: const RoundedSuperellipseBorder(borderRadius: AppShape.radiusMd),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(icon, size: 20, color: fg),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleSmall?.copyWith(color: fg)),
                      const SizedBox(height: 2),
                      Text(text, style: theme.textTheme.bodySmall?.copyWith(color: fg, height: 1.5)),
                      if (action case final action?) ...[const SizedBox(height: 6), action],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
