import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../remote/remote_background.dart';
import '../../runtime/background_keepalive.dart';
import '../../state/app_info.dart';
import '../../state/recents_preview.dart';
import '../common/brief_notice.dart';
import '../shell/page_frame.dart';
import '../theme/theme.dart';
import 'settings_widgets.dart';
import '../common/row_marks.dart';
import '../common/smooth_size.dart';

/// Background guidance and optional remote connection protection.
class BackgroundGuidePage extends ConsumerWidget {
  const BackgroundGuidePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => const _KeepRunningGuide();
}

/// Keeping conversations running in the background: this phone maker's own
/// switch first (one tap opens it where the ROM allows, else the app's system
/// page), the system battery exemption, then where the other makers keep theirs.
///
/// The vendor pages are reverse-engineered and move between ROM versions:
/// the native side tries them only when they
/// resolve and falls back to the app's details page, and every row also says
/// where the switch lives.
class _KeepRunningGuide extends ConsumerStatefulWidget {
  const _KeepRunningGuide();

  @override
  ConsumerState<_KeepRunningGuide> createState() => _KeepRunningGuideState();
}

/// One maker's switch: the name it has in their settings, and the way there.
typedef _VendorSwitch = ({String name, String key, String path});

class _KeepRunningGuideState extends ConsumerState<_KeepRunningGuide> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        ref.invalidate(batteryExemptProvider);
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  /// This phone's row, by the native vendor key; `{app}` is the app's name in system settings.
  static Map<String, _VendorSwitch> get _switches => <String, _VendorSwitch>{
    'vivo': (name: 'vivo / iQOO', key: appL10n.pluginsAllowHighPower, path: appL10n.pluginsVivoBatteryPath('{app}')),
    'xiaomi': (
      name: appL10n.brandXiaomi,
      key: appL10n.pluginsXiaomiBatterySetting,
      path: appL10n.pluginsXiaomiBatteryPath('{app}'),
    ),
    'huawei': (
      name: appL10n.brandHuawei,
      key: appL10n.pluginsHuaweiBatterySetting,
      path: appL10n.pluginsHuaweiBatteryPath('{app}'),
    ),
    'honor': (
      name: appL10n.brandHonor,
      key: appL10n.pluginsHuaweiBatterySetting,
      path: appL10n.pluginsHuaweiBatteryPath('{app}'),
    ),
    'oppo': (
      name: appL10n.brandOppo,
      key: appL10n.pluginsOppoBatterySetting,
      path: appL10n.pluginsOppoBatteryPath('{app}'),
    ),
    'samsung': (
      name: appL10n.brandSamsung,
      key: appL10n.pluginsSamsungBatterySetting,
      path: appL10n.pluginsSamsungBatteryPath('{app}'),
    ),
  };

  /// Every maker, for phones of the others: (vendor keys, label, where).
  static List<(Set<String>, String, List<String>)> get _vendors => [
    ({'vivo'}, appL10n.brandVivoOs, [appL10n.pluginsVivoBatteryPath('{app}'), appL10n.pluginsVivoBatteryStep]),
    (
      {'xiaomi'},
      appL10n.brandXiaomiOs,
      [appL10n.pluginsXiaomiBatteryFullPath('{app}'), appL10n.pluginsXiaomiAutostart],
    ),
    (
      {'huawei', 'honor'},
      appL10n.brandHuaweiOs,
      [appL10n.pluginsHuaweiBatteryPath('{app}'), appL10n.pluginsHuaweiBatteryStep],
    ),
    ({'oppo'}, appL10n.brandOppoOs, [appL10n.pluginsOppoBatteryPath('{app}'), appL10n.pluginsOppoBatteryStep]),
    (
      {'samsung'},
      appL10n.brandSamsungOs,
      [appL10n.pluginsSamsungBatteryPath('{app}'), appL10n.pluginsSamsungBatteryStep],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final exempt = ref.watch(batteryExemptProvider).value;
    final settings = ref.watch(backgroundSettingsProvider).value;
    final hidden = ref.watch(recentsTaskHiddenProvider).value;
    final app = settings?.label ?? AppInfo.name;
    final vendor = settings?.vendor;
    final mine = _switches[vendor];
    String named(String text) => text.replaceAll('{app}', app);
    return AppPage.list(
      title: l10n.pluginsBackgroundTitle,
      subtitle: Text(l10n.pluginsBackgroundDescription),
      children: [
        if (mine != null)
          SettingsSection(
            title: mine.name,
            children: [
              SettingsTile(
                title: mine.key,
                subtitle: named(mine.path),
                chevron: true,
                onTap: () => unawaited(ref.read(backgroundKeepAliveProvider).openBackgroundSettings()),
              ),
            ],
          ),
        if (exempt != null)
          SettingsSection(
            title: l10n.pluginsSystem,
            children: [
              SettingsTile(
                title: l10n.pluginsSystemBatteryOptimization,
                value: Text(
                  exempt ? l10n.pluginsTurnedOff : l10n.pluginsNotTurnedOff,
                  style: TextStyle(color: exempt ? null : DshColors.of(context).warning),
                ),
                onTap: exempt
                    ? null
                    : () async {
                        await ref.read(backgroundKeepAliveProvider).requestBatteryExempt();
                        if (mounted) ref.invalidate(batteryExemptProvider);
                      },
              ),
            ],
          ),
        const _RemoteBackgroundSection(),
        SettingsSection(
          title: l10n.pluginsStayOnline,
          children: [
            _Step(index: 1, text: l10n.pluginsKeepEngineNotification),
            if (hidden != true) _Step(index: 2, text: l10n.pluginsLockInRecents(app)),
            if (hidden != null)
              SettingsSwitchTile(
                title: l10n.hubRecentsTask,
                subtitle: l10n.hubRecentsTaskHint,
                value: hidden,
                onChanged: (next) async {
                  final saved = await ref.read(recentsTaskHiddenProvider.notifier).setHidden(next);
                  if (!saved && context.mounted) showBriefNotice(context, l10n.commonSaveFailedRetry);
                },
              ),
          ],
        ),
        SettingsSection(
          title: mine == null ? l10n.pluginsPhoneBrands : l10n.pluginsOtherBrands,
          children: [
            for (final (keys, label, steps) in _vendors)
              if (!keys.contains(vendor)) _VendorRow(vendor: label, steps: [for (final s in steps) named(s)]),
          ],
        ),
      ],
    );
  }
}

class _RemoteBackgroundSection extends ConsumerWidget {
  const _RemoteBackgroundSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final options = ref.watch(remoteBackgroundOptionsProvider).value;
    return SettingsSection(
      title: l10n.remoteBackgroundProtectionTitle,
      children: [
        SettingsSwitchTile(
          key: const ValueKey('remote-background-audio'),
          title: l10n.backgroundProtectionAudio,
          subtitle: l10n.remoteBackgroundAudioHint,
          value: options?.audio ?? false,
          onChanged: options == null
              ? null
              : (value) => _set(context, () => ref.read(remoteBackgroundOptionsProvider.notifier).setAudio(value)),
        ),
        SettingsSwitchTile(
            key: const ValueKey('remote-background-location'),
            title: l10n.backgroundProtectionLocation,
            subtitle: l10n.remoteBackgroundLocationHint,
            value: options?.location ?? false,
            onChanged: options == null
                ? null
                : (value) => _set(context, () async {
                    if (value && !await requestRemoteBackgroundLocation()) {
                      if (context.mounted) showBriefNotice(context, l10n.remoteBackgroundLocationPermission);
                      return;
                    }
                    if (context.mounted) await ref.read(remoteBackgroundOptionsProvider.notifier).setLocation(value);
                  }),
          ),
      ],
    );
  }

  Future<void> _set(BuildContext context, Future<void> Function() change) async {
    try {
      await change();
    } catch (_) {
      if (context.mounted) showBriefNotice(context, context.l10n.backgroundProtectionUpdateFailed);
    }
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.index, required this.text});

  final int index;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: SettingsMetrics.rowHeight),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(SettingsMetrics.inset, 8, SettingsMetrics.inset, 8),
        child: Row(
          children: [
            SizedBox.square(
              dimension: SettingsMetrics.icon,
              child: Center(
                child: DecoratedBox(
                  decoration: ShapeDecoration(color: scheme.primaryContainer, shape: const CircleBorder()),
                  child: SizedBox.square(
                    dimension: 24,
                    child: Center(
                      child: Text(
                        '$index',
                        style: AppType.tabular(theme.textTheme.labelMedium!.copyWith(color: scheme.onPrimaryContainer)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: SettingsMetrics.iconGap),
            Expanded(child: Text(text, style: settingsTitleStyle(context))),
          ],
        ),
      ),
    );
  }
}

/// One phone brand: tap to unfold where its switch lives (size + fade).
class _VendorRow extends StatefulWidget {
  const _VendorRow({required this.vendor, required this.steps});

  final String vendor;
  final List<String> steps;

  @override
  State<_VendorRow> createState() => _VendorRowState();
}

class _VendorRowState extends State<_VendorRow> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final duration = AppMotion.of(context, AppMotion.standard);
    final steps = Padding(
      padding: const EdgeInsets.fromLTRB(SettingsMetrics.inset, 0, SettingsMetrics.inset, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final step in widget.steps)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(step, style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
            ),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          expanded: _open,
          child: InkWell(
            onTap: () => setState(() => _open = !_open),
            splashFactory: rowSplash(context),
            highlightColor: scheme.onSurface.withValues(alpha: 0.05),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: SettingsMetrics.rowHeight),
              child: Padding(
                // The ⌄'s ink ends 16 in, on the edge the › above ends on.
                padding: const EdgeInsets.fromLTRB(SettingsMetrics.inset, 6, SettingsMetrics.inset, 6),
                child: Row(
                  children: [
                    Expanded(child: Text(widget.vendor, style: settingsTitleStyle(context))),
                    const SizedBox(width: 12),
                    RowExpandArrow(open: _open),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (duration == Duration.zero)
          _open ? steps : const SizedBox.shrink()
        else
          SmoothSize(
            duration: duration,
            curve: AppMotion.collapseCurve,
            alignment: Alignment.topCenter,
            child: AnimatedOpacity(
              opacity: _open ? 1 : 0,
              duration: duration,
              child: _open ? steps : const SizedBox(width: double.infinity),
            ),
          ),
      ],
    );
  }
}
