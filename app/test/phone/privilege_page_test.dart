import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/ui/settings/privilege_page.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const channel = MethodChannel('dsh/update');

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: AppLocale.zhCN,
          localizationsDelegates: L10n.localizationsDelegates,
          supportedLocales: AppLocale.supported,
          theme: buildLightTheme(),
          home: const PrivilegePage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  void mockUpdate(List<String> calls, {required bool Function() shizukuGranted, required bool rootResult}) {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return switch (call.method) {
        'privilegedInstallStatus' => <String, Object?>{
          'v': 1,
          'shizuku': {'installed': true, 'running': true, 'granted': shizukuGranted()},
          'root': {'available': true},
        },
        'requestUpdateShizukuPermission' => true,
        'requestRootPermission' => rootResult,
        _ => throw MissingPluginException(),
      };
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  }

  testWidgets('authorization page shows statuses and requests both channels without a shell dialog', (tester) async {
    final calls = <String>[];
    var granted = false;
    mockUpdate(calls, shizukuGranted: () => granted, rootResult: true);
    await pumpPage(tester);
    final l10n = lookupL10n(AppLocale.zhCN);
    expect(find.text(l10n.privilegeShizukuNotGranted), findsOneWidget);
    expect(find.text('Android Shell'), findsNothing);
    expect(find.textContaining('AI Shell'), findsNothing);

    await tester.tap(find.text(l10n.privilegeShizukuAuthorize));
    await tester.pumpAndSettle();
    granted = true;
    await tester.tap(find.text(l10n.privilegeRefresh));
    await tester.pumpAndSettle();
    expect(find.text(l10n.privilegeShizukuGranted), findsOneWidget);

    final root = find.text(l10n.privilegeRootRequest);
    await tester.ensureVisible(root);
    await tester.tap(root);
    await tester.pumpAndSettle();
    expect(find.text(l10n.privilegeRootGranted), findsOneWidget);
    expect(calls, containsAll(['requestUpdateShizukuPermission', 'requestRootPermission']));
  });

  testWidgets('a root denial is shown without a custom shell risk dialog', (tester) async {
    final calls = <String>[];
    mockUpdate(calls, shizukuGranted: () => false, rootResult: false);
    await pumpPage(tester);
    final l10n = lookupL10n(AppLocale.zhCN);
    final root = find.text(l10n.privilegeRootRequest);
    await tester.ensureVisible(root);
    await tester.tap(root);
    await tester.pumpAndSettle();
    expect(find.text(l10n.privilegeRootDenied), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
  });
}
