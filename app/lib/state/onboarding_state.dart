import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// First-run flags that outlive a single launch.
///
/// - [welcomeSeen]: the user tapped "开始" once.
/// - [officialChannelsSeen]: the user acknowledged the official download channels
///   and anti-tampering notice once (fresh installs after welcome, and existing
///   installs on their first launch after upgrading).
///
/// The app runs DSH on a remote host only: there is no on-device runtime to
/// install, resume, or decline, so first run asks for neither a runtime nor an
/// API key here (keys belong to the remote host and are set in settings).
class OnboardingPrefs {
  const OnboardingPrefs({this.loaded = false, this.welcomeSeen = false, this.officialChannelsSeen = false});

  final bool loaded;
  final bool welcomeSeen;
  final bool officialChannelsSeen;

  OnboardingPrefs copyWith({bool? welcomeSeen, bool? officialChannelsSeen}) => OnboardingPrefs(
    loaded: loaded,
    welcomeSeen: welcomeSeen ?? this.welcomeSeen,
    officialChannelsSeen: officialChannelsSeen ?? this.officialChannelsSeen,
  );
}

class OnboardingPrefsController extends Notifier<OnboardingPrefs> {
  static const _welcomeKey = 'onboarding_welcome_seen';
  static const _officialChannelsKey = 'onboarding_official_channels_seen';

  @override
  OnboardingPrefs build() {
    _load();
    return const OnboardingPrefs();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!ref.mounted) return;
      state = OnboardingPrefs(
        loaded: true,
        welcomeSeen: prefs.getBool(_welcomeKey) ?? false,
        officialChannelsSeen: prefs.getBool(_officialChannelsKey) ?? false,
      );
    } catch (_) {
      // Preferences unavailable: behave like a fresh install rather than hang the gate.
      if (ref.mounted) state = const OnboardingPrefs(loaded: true);
    }
  }

  Future<void> markWelcomeSeen() async {
    state = state.copyWith(welcomeSeen: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_welcomeKey, true);
    } catch (_) {}
  }

  Future<void> markOfficialChannelsSeen() async {
    state = state.copyWith(officialChannelsSeen: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_officialChannelsKey, true);
    } catch (_) {}
  }
}

final onboardingPrefsProvider = NotifierProvider<OnboardingPrefsController, OnboardingPrefs>(
  OnboardingPrefsController.new,
);
