import 'dart:typed_data';

import 'package:dsh_app/themes/theme_pack.dart';
import 'package:dsh_app/themes/theme_pack_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a theme font may use the whole asset budget, not the old 16 MiB', () {
    expect(themeFontByteCap, 32 * 1024 * 1024);
    expect(themeFontByteCap, themeTotalAssetByteCap);
    Uint8List font(int size) {
      final bytes = Uint8List(size);
      bytes[0] = 0;
      bytes[1] = 1;
      bytes[2] = 0;
      bytes[3] = 0;
      return bytes;
    }

    const pack = ThemePack(id: 'big-font', name: 'Big Font', typography: ThemeTypographySpec(uiFont: 'big.ttf'));
    final json = pack.toJson();
    // 16 MiB + 1 used to be refused; a full CJK face now fits.
    final kept = ThemePackValidator.validateParts(json, {'big.ttf': font(16 * 1024 * 1024 + 1)});
    expect(kept.assets, hasLength(1));
    expect(
      () => ThemePackValidator.validateParts(json, {'big.ttf': font(32 * 1024 * 1024 + 1)}),
      throwsA(isA<ThemeValidationException>().having((e) => e.code, 'code', 'theme-asset-too-large')),
    );
  });
}
