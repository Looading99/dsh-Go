// Android background keep-alive: native grants and the maker's own switches.
//
// These belong to the phone, not to any engine: DSH sessions on a remote host
// still need the app to stay alive in the background. The local PRoot runtime
// that used to share this channel is gone; only the calls kept here remain.

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'background_protection.dart';

/// See [BackgroundKeepAliveBridge.backgroundSettings].
class BackgroundSettingsInfo {
  const BackgroundSettingsInfo({this.vendor, this.label});
  final String? vendor;
  final String? label;
}

/// Dart side of the `dsh/runtime` platform channel for background running:
/// battery exemption, the optional native protection switches and the maker's
/// own settings pages. Engine control lives nowhere in Dart any more.
class BackgroundKeepAliveBridge {
  BackgroundKeepAliveBridge({MethodChannel? methods})
    : _methods = methods ?? const MethodChannel('dsh/runtime');

  final MethodChannel _methods;

  /// Optional native background protection; old hosts expose no switches.
  Future<BackgroundProtection?> backgroundProtection() async {
    try {
      return BackgroundProtection.fromMap(await _methods.invokeMapMethod<Object?, Object?>('backgroundProtection'));
    } on MissingPluginException {
      return null;
    }
  }

  Future<BackgroundProtection?> setBackgroundProtection({
    bool? audioEnabled,
    bool? locationEnabled,
    bool? taskEnabled,
  }) async => BackgroundProtection.fromMap(
    await _methods.invokeMapMethod<Object?, Object?>('setBackgroundProtection', {
      'audioEnabled': ?audioEnabled,
      'locationEnabled': ?locationEnabled,
      'taskEnabled': ?taskEnabled,
    }),
  );

  /// Opens the relevant system settings, without assuming permission was granted.
  Future<bool> openBackgroundProtectionSettings() async {
    try {
      return await _methods.invokeMethod<bool>('openBackgroundProtectionSettings') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Whether Android leaves DSH out of battery optimization; null without the native side.
  Future<bool?> batteryExempt() async {
    try {
      return await _methods.invokeMethod<bool>('batteryExempt');
    } on MissingPluginException {
      return null;
    }
  }

  /// Asks for the exemption (the system dialog, else the closest settings page); false if none opened.
  Future<bool?> requestBatteryExempt() async {
    try {
      return await _methods.invokeMethod<bool>('requestBatteryExempt');
    } on MissingPluginException {
      return null;
    }
  }

  /// The phone maker (`vivo`, `xiaomi`, `huawei`, `honor`, `oppo`, `samsung`, null for the
  /// rest) and the app's name as the system settings list it; null without the native side.
  Future<BackgroundSettingsInfo?> backgroundSettings() async {
    try {
      final map = await _methods.invokeMapMethod<Object?, Object?>('backgroundSettings');
      if (map == null) return null;
      return BackgroundSettingsInfo(vendor: map['vendor'] as String?, label: map['label'] as String?);
    } on MissingPluginException {
      return null;
    }
  }

  /// Opens the maker's background-running page, else the app's system details page:
  /// `vendor`, `details`, or null when nothing opened.
  Future<String?> openBackgroundSettings() async {
    try {
      return await _methods.invokeMethod<String>('openBackgroundSettings');
    } on MissingPluginException {
      return null;
    }
  }

  /// Opens the maker's page for one of its own switches ([vendorSwitch]: `background`,
  /// `autostart`, `popup`), else the app's system details page: `vendor`, `details`, or null
  /// when nothing opened (also without the native side).
  Future<String?> openVendorSettings(String vendorSwitch) async {
    try {
      return await _methods.invokeMethod<String>('openVendorSettings', {'switch': vendorSwitch});
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Whether the active network is metered (mobile data); null when unknown or without the
  /// native side.
  Future<bool?> networkMetered() async {
    try {
      return await _methods.invokeMethod<bool>('networkMetered');
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}

final backgroundKeepAliveProvider = Provider<BackgroundKeepAliveBridge>((ref) => BackgroundKeepAliveBridge());

/// [BackgroundKeepAliveBridge.batteryExempt]; invalidate to read it again.
final batteryExemptProvider = FutureProvider<bool?>((ref) => ref.watch(backgroundKeepAliveProvider).batteryExempt());

/// Re-read after returning from system settings.
/// Native failures must settle the pending update, not wait for automatic retries.
final backgroundProtectionProvider = FutureProvider.autoDispose<BackgroundProtection?>((ref) {
  return ref.watch(backgroundKeepAliveProvider).backgroundProtection();
}, retry: (_, _) => null);

/// The phone maker and the app's name in system settings; null without the native side.
final backgroundSettingsProvider = FutureProvider<BackgroundSettingsInfo?>(
  (ref) => ref.watch(backgroundKeepAliveProvider).backgroundSettings(),
);
