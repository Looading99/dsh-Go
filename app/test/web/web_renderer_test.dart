// A DSH Web token login records the session cookie once the first load
// finishes, before Android can stop the process.

// ignore_for_file: depend_on_referenced_packages

import 'package:dsh_app/ui/plugins/islands/island_platform.dart';
import 'package:dsh_app/ui/web/web_view_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

import '../plugins/view/support.dart';
import 'support/fake_webview.dart';

final _url = Uri.parse('http://127.0.0.1:3080/?token=t');

class _CookiePlatform extends FakeIslandPlatform {
  int flushes = 0;

  @override
  Future<void> flushCookies() async {
    flushes++;
  }
}

late FakeWebViewPlatform _web;
late _CookiePlatform _islands;

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
  await tester.pump();
  await tester.pump();
}

void main() {
  late IslandPlatform realIslands;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    WebViewPlatform.instance = _web = FakeWebViewPlatform();
    realIslands = IslandPlatform.instance;
    IslandPlatform.instance = _islands = _CookiePlatform();
  });
  tearDown(() => IslandPlatform.instance = realIslands);

  testWidgets('only a DSH Web token login flushes cookies, once per controller', (tester) async {
    usePhoneView(tester);
    final root = _url.resolve('/');
    for (final (url, dshWeb, expected) in [(_url, false, 0), (root, true, 0), (_url, true, 1)]) {
      await tester.pumpWidget(testApp(WebViewPage(key: UniqueKey(), url: url, title: '网页版', dshWeb: dshWeb)));
      await _settle(tester);
      final page = _web.controllers.last;
      page.start();
      expect(_islands.flushes, 0);
      page.delegate!.onPageFinished!(root.toString());
      await tester.pump();
      expect(_islands.flushes, expected);
    }
    final first = _web.controllers.last;
    first.start();
    first.delegate!.onPageFinished!(root.toString());
    await tester.pump();
    expect(_islands.flushes, 1);
  });
}
