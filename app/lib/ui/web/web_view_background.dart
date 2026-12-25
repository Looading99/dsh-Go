import 'package:flutter/widgets.dart';
import 'package:webview_flutter/webview_flutter.dart';

extension WebViewBackground on WebViewController {
  Future<void> setBackdrop(Color color) => setBackgroundColor(color);
}
