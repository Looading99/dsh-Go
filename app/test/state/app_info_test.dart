import 'package:dsh_app/state/app_info.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AppInfo.appLabel defaults to the default build label', () {
    expect(AppInfo.appLabel, 'DSH Go Slim');
  });
}
