import 'package:dsh_app/state/app_settings_backup.dart';
import 'package:dsh_app/state/settings_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('message times and hidden reply actions are stored and travel in backups', () async {
    SharedPreferences.setMockInitialValues({});
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final settings = c.read(settingsProvider.notifier);
    await settings.ready;
    expect(c.read(settingsProvider).showMessageTimes, isFalse);
    expect(c.read(settingsProvider).hideReplyFork, isFalse);
    expect(c.read(settingsProvider).hideReplyRegenerate, isFalse);
    expect(await settings.setShowMessageTimes(true), isTrue);
    expect(await settings.setHideReplyFork(true), isTrue);
    expect(await settings.setHideReplyRegenerate(true), isTrue);

    final backup = AppSettingsBackup.encode(c.read(settingsProvider));
    final fresh = ProviderContainer();
    addTearDown(fresh.dispose);
    await fresh.read(settingsProvider.notifier).ready;
    expect(await AppSettingsBackup.parse(backup).apply(fresh.read(settingsProvider.notifier)), isTrue);
    final restored = fresh.read(settingsProvider);
    expect((restored.showMessageTimes, restored.hideReplyFork, restored.hideReplyRegenerate), (true, true, true));

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('show_message_times'), isTrue);
    expect(prefs.getBool('hide_reply_fork'), isTrue);
    expect(prefs.getBool('hide_reply_regenerate'), isTrue);
  });
}
