import 'package:url_launcher/url_launcher.dart';

/// For validated links only. Prefer a system browser tab so Back goes
/// straight to the chat.
Future<bool> openBrowserLink(Uri url) async {
  final web = url.isScheme('https') || url.isScheme('http');
  final modes = web
      ? const [LaunchMode.inAppBrowserView, LaunchMode.externalApplication]
      : const [LaunchMode.externalApplication];
  for (final mode in modes) {
    try {
      if (await launchUrl(url, mode: mode)) return true;
    } on Object {
      // A device without a browser tab provider can still open the link.
    }
  }
  return false;
}
