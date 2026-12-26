// System permissions by what they are for: 设置 › 系统权限
// (lib/ui/settings/system_access_page.dart) reads and opens the items here.
//
// Nothing here detects or opens anything on its own: the readings come from
// the channels the rest of the app already uses (runtime bridge for battery and
// the makers' pages; notify), so a grant seen here is the grant the feature sees.
//
// feature → items (this phone's maker decides the last few):
//
//   后台持续运行     notifications · battery · vendorBackground · autostart (vivo, Xiaomi)
//   回复提醒        notifications

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../runtime/background_keepalive.dart';
import 'android_features.dart';
import 'notify_state.dart';

/// What a person picks on first run: things DSH Go does, not permission names.
/// What [os] offers is [accessFeaturesFor]'s, never all of these.
enum AccessFeature { background, alerts }

/// What first run and 系统权限 offer on [os], in their order. HarmonyOS and iOS
/// have only what works there: their files and windows over other apps aren't
/// reachable, and nothing keeps a turn running in the background (后台运行 says
/// so), which leaves notifications their own feature. HarmonyOS reaches the
/// phone only through 系统操作, which needs no permission of its own.
List<AccessFeature> accessFeaturesFor(String os) => switch (os) {
  _ when androidSystemFeaturesOn(os) => const [AccessFeature.background],
  _ => const [AccessFeature.alerts],
};

/// One system permission or maker's switch, in the order first run walks
/// them: the system's own dialogs first, then settings pages, the makers'
/// pages after the system's, and the floating window last (with
/// accessibility on, the pet needs no other permission).
enum AccessItem {
  notifications,
  battery,
  vendorBackground,
  autostart;

  /// A maker's own switch: no API reports it, so the person says it is set.
  bool get vendor => vendorWire != null;

  /// Its name for the native side (`VendorSettings.Switch`).
  String? get vendorWire => switch (this) {
    vendorBackground => 'background',
    autostart => 'autostart',
    _ => null,
  };

  /// Asked for on [os] with a system dialog: the answer is back when the call
  /// returns. HarmonyOS and iOS ask for notifications that way; Android's come
  /// with their channels, and this opens their settings page.
  bool dialogOn(String os) =>
      this == battery || (this == notifications && !androidSystemFeaturesOn(os));
}

/// Where an item stands.
enum AccessState {
  /// Detected on.
  on,

  /// Detected off.
  off,

  /// A maker's switch the person went to and says is set ([AccessItem.vendor]).
  visited,

  /// A maker's switch not visited yet.
  unknown;

  /// Nothing left to do for it.
  bool get settled => this == on || this == visited;
}

/// The makers' own switches, by the native vendor key (`VendorSettings.kt`
/// holds their pages). Huawei and Honor keep start-up and background running
/// on one page; OPPO keeps everything on the app's details page; Samsung's
/// 「不受限制」 is the system's battery exemption.
const vendorSwitches = <String, List<AccessItem>>{
  'vivo': [AccessItem.vendorBackground, AccessItem.autostart],
  'xiaomi': [AccessItem.vendorBackground, AccessItem.autostart],
  'huawei': [AccessItem.vendorBackground],
  'honor': [AccessItem.vendorBackground],
  'oppo': [AccessItem.vendorBackground],
};

/// What [feature] needs on a phone of [vendor], in walk order.
List<AccessItem> accessItemsFor(AccessFeature feature, String? vendor) {
  final own = vendorSwitches[vendor] ?? const <AccessItem>[];
  final items = switch (feature) {
    AccessFeature.background => [
      AccessItem.notifications,
      AccessItem.battery,
      AccessItem.vendorBackground,
      AccessItem.autostart,
    ],
    AccessFeature.alerts => [AccessItem.notifications],
  };
  return [
    for (final item in AccessItem.values)
      if (items.contains(item) && (!item.vendor || own.contains(item))) item,
  ];
}

/// Everything [features] need, each item once, in walk order.
List<AccessItem> accessWalk(Iterable<AccessFeature> features, String? vendor) {
  final wanted = {for (final f in features) ...accessItemsFor(f, vendor)};
  return [
    for (final item in AccessItem.values)
      if (wanted.contains(item)) item,
  ];
}

/// What the phone says right now. A null grant: this phone can't tell (no
/// native side), and the item isn't offered.
class AccessReadings {
  const AccessReadings({
    this.vendor,
    this.appLabel,
    this.notifications,
    this.battery,
  });

  /// `vivo`, `xiaomi`, `huawei`, `honor`, `oppo`, `samsung`; null for the rest.
  final String? vendor;

  /// The app's name as system settings list it.
  final String? appLabel;
  final bool? notifications;
  final bool? battery;

  bool? granted(AccessItem item) => switch (item) {
    AccessItem.notifications => notifications,
    AccessItem.battery => battery,
    AccessItem.vendorBackground || AccessItem.autostart => null,
  };
}

/// [item]'s state from [readings]; null when this phone can't tell (the
/// item is left out). A maker's switch is [AccessState.visited] once the
/// person said so, whatever the phone.
AccessState? accessStateOf(AccessItem item, AccessReadings readings, Set<AccessItem> visited) {
  if (item.vendor) return visited.contains(item) ? AccessState.visited : AccessState.unknown;
  return switch (readings.granted(item)) {
    true => AccessState.on,
    false => AccessState.off,
    null => null,
  };
}

// ── Reading and opening ─────────────────────────────────────────────────────

/// Reads every item and opens where each is turned on.
abstract class AccessDriver {
  Future<AccessReadings> read();

  /// The system dialog for [item], else its settings page; [again] after a
  /// denial goes to the page a dialog can no longer be raised from. False
  /// when nothing opened.
  Future<bool> open(AccessItem item, {bool again = false});

}

/// The real phone: the same channels the features use.
class SystemAccessDriver implements AccessDriver {
  SystemAccessDriver(this.ref);

  final Ref ref;

  static Future<T?> _safe<T>(Future<T?> Function() read) async {
    try {
      return await read();
    } catch (_) {
      // No native side (tests, desktop), or it failed: unknown.
      return null;
    }
  }

  Future<bool?> _readNotifications() => _safe(() async {
    final s = await ref.read(notifyChannelProvider).status();
    return s.native ? s.enabled : null;
  });

  @override
  Future<AccessReadings> read() async {
    // Only what [accessFeaturesFor] offers there: the runtime's storage and
    // battery answers on HarmonyOS and iOS aren't readings (always not granted,
    // an error) and the rest has no native side. Unread, none can show as off.
    if (!androidSystemFeaturesOn(ref.read(operatingSystemProvider))) {
      final notify = _readNotifications();
      final readings = AccessReadings(notifications: await notify);
      ref.invalidate(notifySystemStatusProvider);
      return readings;
    }
    final bridge = ref.read(backgroundKeepAliveProvider);
    final info = _safe(() => ref.read(backgroundSettingsProvider.future));
    final notify = _readNotifications();
    final battery = _safe(bridge.batteryExempt);
    final settings = await info;
    // Keep the pages that show the same facts in step.
    ref.invalidate(batteryExemptProvider);
    ref.invalidate(notifySystemStatusProvider);
    return AccessReadings(
      vendor: settings?.vendor,
      appLabel: settings?.label,
      notifications: await notify,
      battery: await battery,
    );
  }

  @override
  Future<bool> open(AccessItem item, {bool again = false}) async {
    final bridge = ref.read(backgroundKeepAliveProvider);
    final opened = await _safe<bool>(() async {
      switch (item) {
        case AccessItem.notifications:
          final notify = ref.read(notifyChannelProvider);
          if (again || androidSystemFeaturesOn(ref.read(operatingSystemProvider))) return notify.openSettings();
          // The system's dialog; refused, the step says so and 重试 comes back
          // here with [again], for the settings a dialog can no longer reach.
          await notify.requestPermission();
          return true;
        case AccessItem.battery:
          return await bridge.requestBatteryExempt() ?? false;
        case AccessItem.vendorBackground || AccessItem.autostart:
          return await bridge.openVendorSettings(item.vendorWire!) != null;
      }
    });
    return opened ?? false;
  }

}

final accessDriverProvider = Provider<AccessDriver>((ref) => SystemAccessDriver(ref));

/// The latest readings; [AccessReadingsController.refresh] reads again (on
/// coming back from system settings).
final accessReadingsProvider = AsyncNotifierProvider<AccessReadingsController, AccessReadings>(
  AccessReadingsController.new,
);

class AccessReadingsController extends AsyncNotifier<AccessReadings> {
  @override
  Future<AccessReadings> build() => ref.read(accessDriverProvider).read();

  /// Reads again, keeping the last readings on screen meanwhile.
  Future<AccessReadings> refresh() async {
    final readings = await ref.read(accessDriverProvider).read();
    if (ref.mounted) state = AsyncData(readings);
    return readings;
  }
}

/// The makers' switches the person went to and said are set: no API reports
/// them, so this is the only record (`system_access_visited`).
final accessVisitedProvider = NotifierProvider<AccessVisitedController, Set<AccessItem>>(AccessVisitedController.new);

class AccessVisitedController extends Notifier<Set<AccessItem>> {
  static const prefsKey = 'system_access_visited';

  @override
  Set<AccessItem> build() {
    unawaited(_load());
    return const {};
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final names = prefs.getStringList(prefsKey) ?? const [];
      if (!ref.mounted) return;
      state = {...state, for (final n in names) ?AccessItem.values.asNameMap()[n]};
    } catch (_) {}
  }

  Future<void> mark(AccessItem item) async {
    if (state.contains(item)) return;
    state = {...state, item};
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(prefsKey, [for (final i in state) i.name]);
    } catch (_) {}
  }
}
