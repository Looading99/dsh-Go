import '../l10n/l10n.dart';
import '../update/update_config.dart' show updateRepo;

/// Build-time app metadata.
///
/// There is no package_info plugin in the dependency set, so the version is a
/// constant kept in sync with `pubspec.yaml` (checked by tooling tests). Release builds
/// pass `--dart-define=DSH_APP_VERSION=<versionName>` (stable across build minutes so
/// Flutter's incremental build cache stays warm); the native Android versionCode is
/// read at runtime via [AppDetailsChannel].
abstract final class AppInfo {
  static const version = String.fromEnvironment('DSH_APP_VERSION', defaultValue: '2.4.0-slim.2+1');

  /// "1.0.0 (1)" for display.
  static String get displayVersion {
    final parts = version.split('+');
    return parts.length == 2 ? '${parts[0]} (${parts[1]})' : version;
  }

  /// The brand name: splash animation, share cards and in-app chrome.
  static const name = 'DSH Go';

  /// OS task switcher / Recents label. Mirrors `manifestPlaceholders["appLabel"]`
  /// in android/app/build.gradle.kts (passed by tooling/build-apk.sh).
  static const appLabel = String.fromEnvironment('DSH_APP_LABEL', defaultValue: 'DSH Go Slim');

  /// The in-app wordmark: the drawer's lockup and the brand mark's spoken label.
  static const wordmark = 'DSH';

  /// Required wording: the app is built on DSH but is not an official DeepSeek product.
  /// Shown on the About and licence pages.
  static String get disclaimer => appL10n.stateAppDisclaimer;

  /// The line under the brand mark (关于 dsh-go).
  static String get slogan => appL10n.appSlogan;

  /// This fork's own repository and its licensing terms.
  static const officialRepo = updateRepo;
  static const officialRepoHost = 'github.com/$officialRepo';
  static const officialRepoUrl = 'https://github.com/$officialRepo';
  static const contributorsUrl = '$officialRepoUrl/graphs/contributors';

  /// Link to this project's own licensing terms.
  static String projectLicenseUrl(String language) => '$officialRepoUrl/blob/main/README.md#许可';

  /// The original DSH Go author and their personal profiles, not project pages.
  static const author = 'ccch1mneyyy';
  static const authorWebsiteHost = 'chimneys.ai';
  static const authorWebsiteUrl = 'https://chimneys.ai';
  static const authorBilibiliName = 'ccchimneyyy';
  static const authorBilibiliUrl = 'https://b23.tv/9WBns6Y';
  static const authorXHandle = '@cccch1mneyyyy';
  static const authorXUrl = 'https://x.com/cccch1mneyyyy';
  static const authorGithubUrl = 'https://github.com/ccch1mneyyy';

  static const deepseekPlatform = 'https://platform.deepseek.com/api_keys';
  static const remoteConsole = 'https://dsh.r2049.cn/app';

  /// DSH Remote's upstream, credited under the DSH Remote card as its GitHub
  /// handle and name.
  static const remotePluginPackage = 'ds-harness-remote';
  static const remoteProject = 'liguobao/$remotePluginPackage';
  static const remoteProjectUrl = 'https://github.com/$remoteProject';
}
