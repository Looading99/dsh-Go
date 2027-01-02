import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/artifact_files.dart';
import 'package:dsh_app/state/image_snapshots.dart';
import 'package:dsh_app/ui/chat/render/markdown_image.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => AppLocale.use(AppLocale.zhCN));

  test('classifies every known workspace-file and artifact error code without falling through to unknown', () {
    final cases = <(Object, ArtifactErrorKind, String)>[
      (const DshRemoteException('workspace-file/not-found', 'raw'), ArtifactErrorKind.missing, appL10n.stateFileMissing),
      (const ImageSnapshotMissing(), ArtifactErrorKind.missing, appL10n.stateFileMissing),
      (const DshHttpException(404, 'not found'), ArtifactErrorKind.missing, appL10n.stateFileMissing),
      (const ArtifactError('no_app'), ArtifactErrorKind.noApp, appL10n.stateFileNoApp),
      (PlatformException(code: 'permission'), ArtifactErrorKind.permission, appL10n.stateStoragePermission),
      (
        const DshRemoteException('workspace-file/too-large', 'raw'),
        ArtifactErrorKind.tooLarge,
        appL10n.stateFileConnectionLimit,
      ),
      (const ImageSnapshotTooLarge(), ArtifactErrorKind.snapshotTooLarge, appL10n.stateFileConnectionLimit),
      (
        const DshRemoteException('workspace-file/not-text', 'raw'),
        ArtifactErrorKind.notText,
        appL10n.viewArtifactNotText,
      ),
      (
        const DshRemoteException('workspace-file/not-regular-file', 'raw'),
        ArtifactErrorKind.notRegularFile,
        appL10n.viewArtifactNotFile,
      ),
      (
        const DshRemoteException('workspace-file/is-directory', 'raw'),
        ArtifactErrorKind.notRegularFile,
        appL10n.viewArtifactNotFile,
      ),
      (
        const DshRemoteException('workspace-file/outside-workspace', 'raw'),
        ArtifactErrorKind.outsideWorkspace,
        appL10n.stateFileOutsideWorkspace,
      ),
      (
        const DshRemoteException('workspace-file/not-allowed', 'raw'),
        ArtifactErrorKind.notAllowed,
        appL10n.stateFileNotAllowed,
      ),
      (
        const DshRemoteException('workspace-file/denied', 'raw'),
        ArtifactErrorKind.notAllowed,
        appL10n.stateFileNotAllowed,
      ),
      (
        const DshRemoteException('workspace-file/unsupported', 'raw'),
        ArtifactErrorKind.unsupported,
        appL10n.stateFileReadUnsupported,
      ),
      (
        const DshRemoteException('workspace-file/changed', 'raw'),
        ArtifactErrorKind.changed,
        appL10n.stateFileChanged,
      ),
      (const DshRemoteException('not-live', 'raw'), ArtifactErrorKind.notLive, appL10n.stateFileSessionEnded),
      (
        const DshRemoteException('bad-request', 'raw'),
        ArtifactErrorKind.badRequest,
        appL10n.stateFileInvalidRequest,
      ),
      (const DshTransportException('offline'), ArtifactErrorKind.offline, appL10n.commonEngineUnreachable),
    ];

    for (final (error, kind, expectedText) in cases) {
      expect(classifyArtifactError(error), kind, reason: '$error');
      expect(artifactErrorText(error), expectedText, reason: '$error');
      expect(artifactErrorText(error), isNot(appL10n.commonFailedTryAgain));
    }
  });

  test('unknown errors report an explicit unknown message with safe code only (never raw details)', () {
    const unknownCoded = DshRemoteException('workspace-file/future-code', 'secret /home/alice/file');
    expect(classifyArtifactError(unknownCoded), ArtifactErrorKind.unknown);
    expect(artifactErrorText(unknownCoded), appL10n.stateUnknownErrorWithCode('workspace-file/future-code'));
    expect(artifactErrorText(unknownCoded), isNot(contains('secret')));
    expect(artifactErrorText(unknownCoded), isNot(contains('/home/alice')));

    const unsafeCode = DshRemoteException('bad code with spaces /home/alice', 'secret');
    expect(safeArtifactErrorCode(unsafeCode), isNull);
    expect(artifactErrorText(unsafeCode), appL10n.stateUnknownError);

    expect(artifactErrorText(StateError('internal')), appL10n.stateUnknownError);
  });

  test('imageErrorText reports restricted and unknown-coded errors explicitly', () {
    expect(
      imageErrorText(const DshRemoteException('workspace-file/not-allowed', 'protected')),
      appL10n.stateFileNotAllowed,
    );
    expect(
      imageErrorText(const DshRemoteException('workspace-file/outside-workspace', 'outside')),
      appL10n.stateFileOutsideWorkspace,
    );
    expect(
      imageErrorText(const DshRemoteException('workspace-file/future-code', 'raw')),
      appL10n.stateUnknownErrorWithCode('workspace-file/future-code'),
    );
  });
}
