import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/runtime/background_keepalive.dart';
import 'package:dsh_app/state/android_features.dart';
import 'package:dsh_app/ui/settings/background_guide_page.dart';
import 'package:dsh_app/ui/settings/settings_widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../chat/support/harness.dart' show testApp, usePhoneView;

class _Bridge extends BackgroundKeepAliveBridge {
  @override
  Future<bool?> batteryExempt() async => false;

  @override
  Future<BackgroundSettingsInfo?> backgroundSettings() async =>
      const BackgroundSettingsInfo(vendor: 'vivo', label: 'DSH');
}

void main() {
  testWidgets('hiding the task is independent of the Android 13 preview', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final zh = lookupL10n(AppLocale.zhCN);
    const channel = MethodChannel('dsh/app');
    final messenger = tester.binding.defaultBinaryMessenger;
    final writes = <bool>[];
    bool hidden = false;
    bool failWrite = false;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method != 'recentsTaskHidden') throw MissingPluginException();
      if (call.arguments case final bool next) {
        if (failWrite) throw PlatformException(code: 'unavailable');
        writes.add(next);
        hidden = next;
      }
      return hidden;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    usePhoneView(tester);
    await tester.pumpWidget(
      testApp(
        const BackgroundGuidePage(),
        overrides: [
          backgroundKeepAliveProvider.overrideWithValue(_Bridge()),
          operatingSystemProvider.overrideWithValue('android'),
        ],
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final tile = find.widgetWithText(SettingsSwitchTile, zh.hubRecentsTask);
    expect(tester.widget<SettingsSwitchTile>(tile).value, isFalse);
    expect(writes, isEmpty);
    final lock = find.text(zh.pluginsLockInRecents('DSH'));
    expect(lock, findsOneWidget);
    await tester.ensureVisible(tile);
    await tester.tap(tile);
    await tester.pump(const Duration(milliseconds: 100));
    expect(writes, [true]);
    expect(lock, findsNothing);
    expect(find.text(zh.pluginsKeepEngineNotification), findsOneWidget);
    failWrite = true;
    await tester.tap(tile);
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.widget<SettingsSwitchTile>(tile).value, isTrue);
    failWrite = false;
    await tester.tap(tile);
    await tester.pump(const Duration(milliseconds: 100));
    expect(writes, [true, false]);
    expect(lock, findsOneWidget);
  });
}
