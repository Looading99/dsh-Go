import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/locale_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('only Chinese and English are supported', () {
    expect(AppLanguage.values, [AppLanguage.system, AppLanguage.zh, AppLanguage.en]);
    expect(AppLocale.all, [AppLocale.zhCN, AppLocale.en]);
    expect(AppLocale.supported, [AppLocale.zhCN, AppLocale.en]);
  });

  test('removed language preferences follow the system again', () {
    for (final removed in ['ja', 'ru', 'es', 'ko']) {
      expect(AppLanguage.parse(removed), AppLanguage.system);
    }
    expect(AppLanguage.parse(null), AppLanguage.system);
    expect(AppLanguage.parse(''), AppLanguage.system);
  });

  test('unsupported system languages fall back to English', () {
    for (final code in ['ja', 'ru', 'es', 'ko', 'fr']) {
      expect(AppLocale.resolve(null, [Locale(code)]), AppLocale.en);
    }
    expect(AppLocale.resolve(null, const [Locale('zh', 'TW')]), AppLocale.zhCN);
    expect(AppLocale.resolve(AppLanguage.zh.locale, const [Locale('en')]), AppLocale.zhCN);
    expect(AppLocale.resolve(AppLanguage.en.locale, const [Locale('zh')]), AppLocale.en);
  });
}
