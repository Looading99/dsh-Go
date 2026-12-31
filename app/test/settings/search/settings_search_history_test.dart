import 'package:dsh_app/ui/settings/search/settings_search_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<String>> _recent(ProviderContainer container) async {
  for (var i = 0; i < 20 && container.read(recentSearchesProvider).isEmpty; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  return container.read(recentSearchesProvider);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('recent searches load newest first and can be removed one by one or cleared', () async {
    SharedPreferences.setMockInitialValues({
      RecentSearches.key: ['dark', 'accent', 'remote'],
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(recentSearchesProvider.notifier);
    expect(await _recent(container), ['dark', 'accent', 'remote']);

    await notifier.remove('accent');
    expect(container.read(recentSearchesProvider), ['dark', 'remote']);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList(RecentSearches.key), ['dark', 'remote']);

    await notifier.add('accent');
    expect(container.read(recentSearchesProvider), ['accent', 'dark', 'remote']);

    await notifier.clear();
    expect(container.read(recentSearchesProvider), isEmpty);
    expect(prefs.getStringList(RecentSearches.key), isNull);
  });
}
