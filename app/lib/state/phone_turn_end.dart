import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../notify/chat_alerts.dart';
import '../phone/phone_channel.dart';

/// 设置 → 手机操控 → 「完成后返回 dsh-go」, on by default.
class PhoneReturnPrefController extends Notifier<bool> {
  static const key = 'phone_return_after_done';

  late Future<void> _loaded;

  @override
  bool build() {
    _loaded = _load();
    return true;
  }

  Future<void> _load() async {
    try {
      final stored = (await SharedPreferences.getInstance()).getBool(key);
      if (stored != null && ref.mounted) state = stored;
    } catch (_) {
      // No preferences backend: the default.
    }
  }

  /// Applies after the stored value is in, so a late load can't undo it.
  Future<void> set(bool value) async {
    await _loaded;
    if (!ref.mounted) return;
    state = value;
    try {
      await (await SharedPreferences.getInstance()).setBool(key, value);
    } catch (_) {
      // Kept for this run only.
    }
  }
}

final phoneReturnPrefProvider = NotifierProvider<PhoneReturnPrefController, bool>(PhoneReturnPrefController.new);

/// Phone turns belonged to the on-device engine, which this build no longer
/// has: no native phone task can drive a local turn, so the end-of-turn hook
/// does nothing. The phone-control UI stays (as unavailable).
class PhoneTurnEndController extends Notifier<void> {
  @override
  void build() {}

  bool deferTurnEnd(ChatAlert alert, void Function() ready) => false;

  Future<PhoneFinish>? onTurnEnd(ChatAlert alert) => null;
}

final phoneTurnEndProvider = NotifierProvider<PhoneTurnEndController, void>(PhoneTurnEndController.new);
