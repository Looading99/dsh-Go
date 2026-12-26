// 开屏动画: whether a cold start plays the launch screen's motion
// (设置 › 主题 › 启动画面). Kept apart from the custom screen so it also switches
// the default whale.

import 'package:shared_preferences/shared_preferences.dart';

abstract final class LaunchAnimation {
  static const prefsKey = 'launch_animation';

  /// The stored choice; on when never set (or when the store is unreadable).
  static Future<bool> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(prefsKey) ?? true;
    } catch (_) {
      return true;
    }
  }

  static Future<void> save(bool value) async {
    try {
      await (await SharedPreferences.getInstance()).setBool(prefsKey, value);
    } catch (_) {
      // The switch still holds for this run.
    }
  }
}
