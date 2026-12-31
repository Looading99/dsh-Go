import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/quick_panel_state.dart';
import 'package:dsh_app/ui/settings/index/spots.dart';
import 'package:dsh_app/ui/settings/search/settings_search.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<QuickPanelPrefs> _loaded(ProviderContainer container) async {
  container.read(quickPanelProvider);
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  return container.read(quickPanelProvider);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the drawer feature button and small group icons default on/off and persist independently', () async {
    SharedPreferences.setMockInitialValues({});
    final first = ProviderContainer();
    addTearDown(first.dispose);
    final prefs = await _loaded(first);
    expect(prefs.showFeaturesButton, isTrue);
    expect(prefs.smallGroupIcons, isFalse);
    await first.read(quickPanelProvider.notifier).setShowFeaturesButton(false);
    await first.read(quickPanelProvider.notifier).setSmallGroupIcons(true);

    final next = ProviderContainer();
    addTearDown(next.dispose);
    final restored = await _loaded(next);
    expect(restored.showFeaturesButton, isFalse);
    expect(restored.smallGroupIcons, isTrue);
    expect(restored.swipe, isTrue);
  });

  test('both drawer switches are indexed by their titles', () {
    List<SettingSpot> find(String query) => [
      for (final hit in searchSettings(
        query,
        spots: SettingsIndex.spots,
        features: const [],
        zh: lookupL10n(AppLocale.zhCN),
        en: lookupL10n(AppLocale.en),
      ))
        if (hit.spot != null) hit.spot!,
    ];
    expect(find('全部功能').map((s) => s.id), contains('drawer-features-button'));
    expect(find('小号分组图标').map((s) => s.id), contains('drawer-small-group-icons'));
    expect(find('小屏并排布局').map((s) => s.id), contains('compact-columns'));
    expect(find('触感强度').map((s) => s.id), contains('feel-touch-strength'));
  });
}
