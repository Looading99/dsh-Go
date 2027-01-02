import 'package:dsh_app/l10n/gen/app_localizations_en.dart';
import 'package:dsh_app/l10n/gen/app_localizations_zh.dart';
import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_client/dsh_client.dart' show DshRemoteException;
import 'package:flutter_test/flutter_test.dart';

void main() {
  final zh = L10nZh();
  final en = L10nEn();

  group('describeAgentBackendError', () {
    test('maps active write handle lock conflict to clear localized message', () {
      const error = DshRemoteException(
        'agent-backends/failed',
        'Internal error: session "85767cc3" is already owned by an active write handle',
      );
      expect(describeAgentBackendError('acp:dsh', 'DSH', error, zh), zh.agentOpenLocked);
      expect(describeAgentBackendError('acp:dsh', 'DSH', error, en), en.agentOpenLocked);
    });

    test('preserves forwarded ACP RPC details for other internal errors', () {
      const error = DshRemoteException(
        'agent-backends/failed',
        'Internal error: upstream quota exceeded on provider X',
      );
      expect(
        describeAgentBackendError('acp:dsh', 'DSH', error, zh),
        'Internal error: upstream quota exceeded on provider X',
      );
    });
  });
}
