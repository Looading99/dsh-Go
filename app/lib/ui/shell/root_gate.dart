import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../launch/launch_state.dart';
import '../../launch/startup_trace.dart';
import '../../desktop/platform.dart';
import '../../desktop/ui/desktop_layout_state.dart';
import '../../desktop/window.dart';
import '../../state/hosts_state.dart';
import '../../state/notify_state.dart';
import '../../state/onboarding_state.dart';
import '../../state/settings_state.dart';
import '../../state/ui_mode_state.dart';
import '../onboarding/onboarding_flow.dart';
import '../remote/remote_screen.dart';
import '../theme/theme.dart';
import '../web/mode_home.dart';
import 'brand_mark.dart';
import 'usage_upgrade_notice.dart';

/// Where a launch should start, given what has been seen and whether a remote
/// host is already chosen. There is no on-device runtime to install or start:
/// the app only drives SSH / DSH Remote / paired computers, so a fresh install
/// goes welcome → official-channels notice → pick a remote host.
OnboardingStep? initialOnboardingStep({required OnboardingPrefs prefs, required bool hasRemoteHost}) {
  if (!prefs.welcomeSeen) return OnboardingStep.welcome;
  if (!prefs.officialChannelsSeen) return OnboardingStep.officialChannels;
  if (!hasRemoteHost) return OnboardingStep.remoteHost;
  return null;
}

/// App root: waits for settings and first-run flags, then shows onboarding or
/// the home shell. When no remote host is selected yet (the default host is
/// the local placeholder), the gate stays on the remote-host step until one is
/// picked; there is no local engine to auto-start.
class RootGate extends ConsumerStatefulWidget {
  const RootGate({super.key, this.home});

  /// Stands in for [ModeHome] (tests).
  @visibleForTesting
  final Widget? home;

  @override
  ConsumerState<RootGate> createState() => _RootGateState();
}

class _RootGateState extends ConsumerState<RootGate> {
  bool _decided = false;
  bool _launchReady = false;
  bool _pickingRemote = false;
  OnboardingStep? _step;
  StreamSubscription<void>? _pairRequests;

  @override
  void initState() {
    super.initState();
    if (!isDesktop) return;
    // The tray's 配对手机 opens 设备; one asked for before this was built is answered now.
    void showDevices() => ref.read(desktopSectionProvider.notifier).show(DesktopSection.devices);
    _pairRequests = DesktopWindow.instance.onPairRequested.listen((_) => showDevices());
    if (DesktopWindow.instance.consumePairRequest()) showDevices();
  }

  @override
  void dispose() {
    unawaited(_pairRequests?.cancel());
    super.dispose();
  }

  void _goTo(OnboardingStep? step) {
    if (!mounted) return;
    setState(() => _step = step);
  }

  /// After first run's questions: home when a remote host is chosen, else ask
  /// for one.
  void _afterChoice() {
    if (ref.read(activeHostProvider).isLocal) {
      _goTo(OnboardingStep.remoteHost);
      return;
    }
    ref.read(launchNoticeShownProvider.notifier).set(true);
    _goTo(null);
  }

  void _afterWelcome() {
    unawaited(ref.read(onboardingPrefsProvider.notifier).markWelcomeSeen());
    if (!ref.read(onboardingPrefsProvider).officialChannelsSeen) {
      _goTo(OnboardingStep.officialChannels);
      return;
    }
    _afterChoice();
  }

  void _afterOfficialChannels() {
    unawaited(ref.read(onboardingPrefsProvider.notifier).markOfficialChannelsSeen());
    _afterChoice();
  }

  /// Opens the remote host list over the step. Picking a host there makes it
  /// active, which finishes first run; coming back without one leaves the
  /// step in place.
  Future<void> _chooseRemote() async {
    if (_pickingRemote) return;
    _pickingRemote = true;
    try {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const RemoteScreen()));
    } finally {
      _pickingRemote = false;
    }
    if (!mounted || ref.read(activeHostProvider).isLocal) return;
    ref.read(launchNoticeShownProvider.notifier).set(true);
    _goTo(null);
  }

  @override
  Widget build(BuildContext context) {
    final settingsLoaded = ref.watch(settingsProvider.select((s) => s.loaded));
    final prefsLoaded = ref.watch(onboardingPrefsProvider.select((p) => p.loaded));
    final host = ref.watch(activeHostProvider);
    // Pre-warm the stored UI mode (native / web) alongside settings so ModeHome
    // does not flash an extra blank AppBackdrop after _Splash.
    final uiModeLoaded = widget.home != null || ref.watch(uiModeProvider.select((m) => m.loaded));
    final loaded = settingsLoaded && prefsLoaded;

    OnboardingStep? step;
    if (loaded) {
      if (!_decided) {
        _decided = true;
        _step = isDesktop
            ? null
            : initialOnboardingStep(prefs: ref.read(onboardingPrefsProvider), hasRemoteHost: !host.isLocal);
      }
      step = isDesktop ? null : _step;
      if (!isDesktop) {
        // Picking a remote host leaves the onboarding step; losing the last
        // remote host (falling back to the placeholder default) asks for one.
        if (step == OnboardingStep.remoteHost && !host.isLocal) {
          step = null;
        } else if (step == null && host.isLocal) {
          step = OnboardingStep.remoteHost;
        }
      }
    }
    final waitingUiMode = step == null && !uiModeLoaded;

    final Widget child;
    if (!loaded || waitingUiMode) {
      StartupTrace.mark('waiting: settings $settingsLoaded, setup $prefsLoaded, uiMode $uiModeLoaded');
      child = const _Splash();
    } else if (step != null) {
      child = OnboardingFlow(
        step: step,
        onWelcomeDone: _afterWelcome,
        onOfficialChannelsDone: _afterOfficialChannels,
        onChooseHost: () => unawaited(_chooseRemote()),
      );
    } else {
      // The native shell or the web page, by 界面 (ui_mode_state.dart); an
      // install from before usage statistics is told about them there, once.
      child = UsageUpgradeNotice(child: widget.home ?? const ModeHome());
    }
    if (child is! _Splash && !_launchReady) {
      // 启动画面: the first page is up. The launch screen goes once its motion has played its round.
      _launchReady = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        StartupTrace.mark('first page');
        final launch = LaunchController.active.value;
        if (launch == null) return StartupTrace.finished();
        launch.ready();
      });
    }
    return AnimatedSwitcher(
      duration: AppMotion.of(context, AppMotion.page),
      switchInCurve: AppMotion.enter,
      switchOutCurve: AppMotion.exit,
      child: KeyedSubtree(
        key: ValueKey(child is _Splash ? 'splash' : (step == null ? 'home' : 'onboarding')),
        child: child,
      ),
    );
  }
}

/// Shown for the few hundred ms before settings and first-run flags arrive.
/// Same colour as the Android launch window; the mark fades in when loading
/// is slow.
class _Splash extends StatefulWidget {
  const _Splash();

  @override
  State<_Splash> createState() => _SplashState();
}

class _SplashState extends State<_Splash> {
  bool _visible = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dshSystemOverlay(Theme.of(context).brightness),
      child: AppBackdrop(
        child: Center(
          child: AnimatedOpacity(
            opacity: _visible ? 1 : 0,
            duration: AppMotion.of(context, AppMotion.slow),
            child: const BrandMark(size: 64, tile: true),
          ),
        ),
      ),
    );
  }
}
