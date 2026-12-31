// A plugin's status line above the composer (`composer.strip`): the plugin's
// icon and one short line bound to its live data — 「本对话 ¥0.42 · 今日 ¥3.1」. One at a time; several plugins take turns. It
// gives way to the activity strip while a reply is generating (same place,
// never both).

import 'dart:async';

import 'package:dsh_client/dsh_client.dart' show DshGoScope, DshGoStrip, DshGoStripSegment;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../plugins/native/native_icons.dart';
import '../../../plugins/native/native_model.dart';
import '../../../plugins/native/native_state.dart';
import '../../../plugins/native/native_surface.dart';
import '../../../state/android_features.dart';
import '../../../state/plugins_state.dart';
import '../../theme/theme.dart';
import '../plugin_widgets.dart' show PluginAvatar;
import 'native_panel.dart';
import 'native_taps.dart';
import 'native_tone.dart';
import 'rise_reveal.dart';

/// Strip geometry, shared with the geometry tests.
abstract final class StripMetrics {
  /// The activity strip's height.
  static const height = 36.0;

  /// The plugin icon: concentric with the left end (equal air top, left,
  /// bottom).
  static const icon = 20.0;
  static const iconInset = (height - icon) / 2;
  static const iconGap = 8.0;

  /// The text's end, like the activity strip's.
  static const end = 14.0;

  /// Between the strip and what is under it (the activity strip's rhythm).
  static const below = 6.0;

  /// How long each plugin's line stays before the next one's.
  static const turn = Duration(seconds: 6);

  /// Lines subscribed at once (the rest wait their turn).
  static const live = 4;
}

/// The status line itself: the plugin's icon and its line.
class ComposerStrip extends ConsumerWidget {
  const ComposerStrip({
    super.key,
    required this.package,
    required this.title,
    required this.text,
    this.segments = const [],
    this.icon,
    this.avatar,
    this.tone,
    this.ringProgress,
    this.onTap,
  });

  final String package;

  /// The plugin's name (read out, and the mark's letter).
  final String title;
  final String text;
  final List<DshGoStripSegment> segments;

  /// An IconName (the line's, else the plugin's); unknown or none draws the
  /// plugin's own avatar.
  final String? icon;

  /// The plugin bundle's own picture (a data: or https: image), if any.
  final String? avatar;

  /// `good` · `warn` · `bad` · `info` · `muted` (the default).
  final String? tone;
  final double? ringProgress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final dsh = DshColors.of(context);
    final glyph = nativeIcon(icon);
    final style = AppType.tabular(theme.textTheme.labelMedium!.copyWith(fontWeight: FontWeight.w500));
    Widget label(String value, {String? partTone, TextAlign? align}) => Text(
      value,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      textAlign: align,
      style: style.copyWith(color: nativeToneColor(dsh, partTone ?? tone) ?? theme.colorScheme.onSurface),
    );
    Widget segment(int index, TextAlign fallback) {
      final part = segments[index];
      return label(
        part.text,
        partTone: part.tone,
        align: switch (part.align) {
          'left' => TextAlign.left,
          'center' => TextAlign.center,
          'right' => TextAlign.right,
          _ => fallback,
        },
      );
    }

    Widget split(BuildContext context, BoxConstraints size) {
      final three = segments.length == 3;
      // Reserve the trailing value's natural width first. Even a very long
      // value leaves room for a label, without measuring text twice.
      return Row(
        children: [
          Expanded(
            child: Padding(padding: const EdgeInsets.only(right: 6), child: segment(0, TextAlign.left)),
          ),
          if (three)
            Expanded(
              child: Padding(padding: const EdgeInsets.only(right: 6), child: segment(1, TextAlign.center)),
            ),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: size.maxWidth * (three ? 0.45 : 0.6)),
            child: segment(segments.length - 1, TextAlign.right),
          ),
        ],
      );
    }

    if (ringProgress case final progress?) {
      final ink = nativeToneColor(dsh, tone) ?? theme.colorScheme.primary;
      final percent = '${(progress * 100).round()}%';
      return Align(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: 1,
        child: Tooltip(
          message: '$title · $text · $percent',
          excludeFromSemantics: true,
          child: Semantics(
            label: '$title $text',
            value: percent,
            button: onTap != null,
            onTap: onTap,
            excludeSemantics: true,
            child: GlassSurface(
              tier: GlassTier.chrome,
              stadium: true,
              style: ref.watch(operatingSystemProvider) == 'android'
                  ? DshSurfaces.of(context).chrome.copyWith(blurSigma: 0)
                  : null,
              onTap: onTap,
              child: SizedBox.square(
                key: const ValueKey('strip-ring'),
                dimension: 52,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.all(3),
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 3,
                          color: ink,
                          backgroundColor: ink.withValues(alpha: .15),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        text,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppType.tabular(theme.textTheme.labelSmall!.copyWith(color: ink)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }
    return Semantics(
      button: onTap != null,
      label: '$title $text',
      onTap: onTap,
      excludeSemantics: true,
      child: GlassSurface(
        tier: GlassTier.chrome,
        stadium: true,
        // Keep the wallpaper visible without Android backdrop sampling artifacts.
        style: ref.watch(operatingSystemProvider) == 'android'
            ? DshSurfaces.of(context).chrome.copyWith(blurSigma: 0)
            : null,
        onTap: onTap,
        child: SizedBox(
          height: StripMetrics.height,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(StripMetrics.iconInset, 0, StripMetrics.end, 0),
            child: Row(
              children: [
                SizedBox.square(
                  key: const ValueKey('strip-mark'),
                  dimension: StripMetrics.icon,
                  child: glyph != null
                      ? Icon(glyph, size: 16, color: dsh.textTertiary)
                      : PluginAvatar(name: package, title: title, icon: avatar, size: StripMetrics.icon),
                ),
                const SizedBox(width: StripMetrics.iconGap),
                Expanded(
                  child: Tooltip(
                    message: text,
                    excludeFromSemantics: true,
                    // Refresh live counts in place.
                    child: segments.isEmpty ? label(text) : LayoutBuilder(builder: split),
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

typedef NativeStripLine = ({
  NativeStrip strip,
  String text,
  List<DshGoStripSegment> segments,
  String? icon,
  String? tone,
  double? ringProgress,
});

/// A live frame replaces the entire static line, even if it switches from
/// multiple segments to plain text. Keep the combined label accessible.
NativeStripLine nativeStripLine(NativeStrip strip, NativeSurfaceState state) {
  final data = state.data;
  final map = data is Map ? data : null;
  final progress = map?['progress'];
  final raw = map == null ? strip.text : (map['text'] is String ? map['text'] as String : null);
  final parts = map == null ? strip.segments : DshGoStrip.parseSegments(map['segments']);
  final split = parts.isNotEmpty && parts.fold<int>(0, (n, p) => n + p.text.runes.length) <= NativeLimits.stripTextMax;
  final value = split || raw == null ? parts.map((p) => p.text).join(' · ') : raw;
  var text = value.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (!split && text.runes.length > NativeLimits.stripTextMax) {
    text = '${String.fromCharCodes(text.runes.take(NativeLimits.stripTextMax - 1))}…';
  }
  return (
    strip: strip,
    text: text,
    segments: split ? parts : const <DshGoStripSegment>[],
    icon: map?['icon'] is String ? map!['icon'] as String : strip.icon,
    tone: map?['tone'] is String ? map!['tone'] as String : strip.tone,
    ringProgress: strip.ringProgress != null && progress is num && progress >= 0 && progress <= 1
        ? progress.toDouble()
        : strip.ringProgress,
  );
}

/// The strip on the chat screen. [visible] false (a reply generating, read
/// only) sinks it; without plugin lines it takes no room at all.
class ComposerStripSlot extends ConsumerStatefulWidget {
  const ComposerStripSlot({super.key, required this.sessionId, required this.visible});

  final String? sessionId;
  final bool visible;

  @override
  ConsumerState<ComposerStripSlot> createState() => _ComposerStripSlotState();
}

class _ComposerStripSlotState extends ConsumerState<ComposerStripSlot> with WidgetsBindingObserver {
  Timer? _turn;
  int _index = 0;
  int _readyCount = 0;
  bool _tickerEnabled = true;
  bool _routeCurrent = true;

  bool get _canRotate {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    return widget.visible &&
        _tickerEnabled &&
        _routeCurrent &&
        (lifecycle == null || lifecycle == AppLifecycleState.resumed);
  }

  /// The last line shown: it stays while the strip sinks.
  NativeStripLine? _last;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tickerEnabled = TickerMode.valuesOf(context).enabled;
    _routeCurrent = ModalRoute.of(context)?.isCurrent ?? true;
    _schedule(_readyCount);
  }

  @override
  void didUpdateWidget(ComposerStripSlot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.visible != widget.visible) _schedule(_readyCount);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => _schedule(_readyCount);

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _turn?.cancel();
    super.dispose();
  }

  void _schedule(int count) {
    _readyCount = count;
    if (count < 2 || !_canRotate) {
      _turn?.cancel();
      _turn = null;
      return;
    }
    _turn ??= Timer.periodic(StripMetrics.turn, (_) {
      if (mounted) setState(() => _index++);
    });
  }

  void _tap(NativeStrip strip) {
    final plugin = ref.read(nativeContributionsProvider).plugin(strip.package);
    final panel = plugin?.panels.where((p) => p.id == strip.panel).firstOrNull;
    if (panel != null) {
      unawaited(openNativePanel(context, panel, sessionId: widget.sessionId));
    } else if (strip.tappable) {
      unawaited(
        runNativeTap(
          context,
          ref,
          package: strip.package,
          surface: NativeSurface.composerStrip,
          id: strip.id,
          scope: DshGoScope(sessionId: widget.sessionId),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final strips = ref.watch(nativeStripsProvider).take(StripMetrics.live).toList();
    final scope = DshGoScope(sessionId: widget.sessionId);
    // Every line is live (one subscription each); the ones with something
    // to say take turns.
    final ready = <NativeStripLine>[];
    for (final strip in strips) {
      final state = ref.watch(
        nativeSurfaceProvider(
          NativeSurfaceKey(
            package: strip.package,
            surface: NativeSurface.composerStrip,
            id: strip.id,
            scope: scope,
            live: strip.live,
          ),
        ),
      );
      final line = nativeStripLine(strip, state);
      if (line.text.isNotEmpty) ready.add(line);
    }
    _schedule(ready.length);
    final shown = ready.isEmpty ? null : ready[_index % ready.length];
    if (shown != null) _last = shown;
    final last = _last;
    Widget? strip;
    if (last != null) {
      final package = last.strip.package;
      final plugin = ref.watch(nativeContributionsProvider.select((c) => c.plugin(package)));
      final bundle = ref.watch(
        installedPluginsProvider.select((s) => s.value?.where((b) => b.name == package).firstOrNull),
      );
      final opens = plugin?.panels.any((p) => p.id == last.strip.panel) ?? false;
      strip = Padding(
        padding: const EdgeInsets.only(bottom: StripMetrics.below),
        child: AnimatedSwitcher(
            duration: AppMotion.of(context, AppMotion.standard),
            child: ComposerStrip(
              key: ValueKey('${last.strip.package}#${last.strip.id}'),
              package: package,
              title: ref.watch(nativePluginTitleProvider(package)),
              icon: last.icon ?? plugin?.icon,
              avatar: bundle?.meta?.icon,
              tone: last.tone,
              ringProgress: last.ringProgress,
              text: last.text,
              segments: last.segments,
              onTap: opens || last.strip.tappable ? () => _tap(last.strip) : null,
            ),
          ),
      );
    }
    return RiseReveal(
      open: widget.visible && shown != null,
      child: strip ?? const SizedBox(width: double.infinity),
    );
  }
}
