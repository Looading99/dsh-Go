import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/unknown_error.dart';
import 'package:dsh_app/ui/workspace/workspace_format.dart' as ws_format;
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => AppLocale.use(AppLocale.zhCN));

  test('sanitizeErrorCode accepts safe machine codes and rejects free-form messages or paths', () {
    expect(sanitizeErrorCode('workspace-file/not-allowed'), 'workspace-file/not-allowed');
    expect(sanitizeErrorCode('HTTP 502'), 'HTTP 502');
    expect(sanitizeErrorCode('METHOD_NOT_ALLOWED'), 'METHOD_NOT_ALLOWED');
    expect(sanitizeErrorCode('/home/user/secret'), isNull);
    expect(sanitizeErrorCode('has spaces here'), isNull);
    expect(sanitizeErrorCode(''), isNull);
    expect(sanitizeErrorCode(null), isNull);
  });

  test('unknownErrorText formats safe error codes and hides raw details', () {
    expect(
      unknownErrorText(const DshRemoteException('custom/future-code', 'private path /root/secret')),
      appL10n.stateUnknownErrorWithCode('custom/future-code'),
    );
    expect(unknownErrorText(const DshHttpException(502, 'bad gateway')), appL10n.stateUnknownErrorWithCode('HTTP 502'));
    expect(unknownErrorText(PlatformException(code: 'E_ACCESS')), appL10n.stateUnknownErrorWithCode('E_ACCESS'));
    expect(unknownErrorText(StateError('boom')), appL10n.stateUnknownError);
  });

  test('workspace_format maps restricted/outside/session-ended codes and falls back with unknown code', () {
    expect(
      ws_format.workspaceErrorText(const DshRemoteException('workspace-file/not-allowed', 'raw')),
      appL10n.stateFileNotAllowed,
    );
    expect(
      ws_format.workspaceErrorText(const DshRemoteException('workspace-file/outside-workspace', 'raw')),
      appL10n.stateFileOutsideWorkspace,
    );
    expect(
      ws_format.workspaceErrorText(const DshRemoteException('not-live', 'raw')),
      appL10n.stateFileSessionEnded,
    );
    expect(
      ws_format.workspaceErrorText(const DshRemoteException('workspace-file/future', 'raw')),
      appL10n.stateUnknownErrorWithCode('workspace-file/future'),
    );
  });
}
