import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/ui/files/workspace_browser.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('only real service refusals are reported as unsupported browsing', () {
    expect(
      workspaceErrorText(const DshRemoteException('gateway/arguments-invalid', 'missing location')),
      appL10n.botsFolderReadFailed,
    );
    expect(
      workspaceErrorText(const DshRemoteException('gateway/bad-request', 'path must be an absolute path')),
      appL10n.botsFolderReadFailed,
    );
    expect(
      workspaceErrorText(const DshRemoteException('METHOD_NOT_ALLOWED', 'not allowed')),
      appL10n.botsBrowseUnsupported,
    );
    expect(
      workspaceErrorText(const DshRemoteException('gateway/invocation-unavailable', 'no method')),
      appL10n.botsBrowseUnsupported,
    );
  });
}
