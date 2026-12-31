// Markdown image sources: a sandbox link stays a tap, never a background read.

import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/ui/chat/render/markdown_image.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a sandbox link is never read as an image', () {
    expect(imageSourceOf('sandbox:/tmp/plot.png'), isA<UnsupportedImageSource>());
    expect(imageSourceOf('SANDBOX:report'), isA<UnsupportedImageSource>());
    expect(imageSourceOf('https://example.com/x.png'), isA<WebImageSource>());
  });

  test('an image the Host answers with 404 reads as missing', () {
    expect(imageErrorText(const DshHttpException(404, 'not found')), appL10n.chatImageNotFound);
  });
}
