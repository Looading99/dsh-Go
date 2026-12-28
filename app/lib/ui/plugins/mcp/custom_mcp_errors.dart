// What a refused custom MCP change says to a person. The Host names a
// draft's problems by code in an English sentence; those codes read in
// the app's language here. Anything else
// the Host says is shown in its own words.

import 'package:dsh_client/dsh_client.dart';

import '../../../l10n/l10n.dart';
import '../../../state/custom_mcp_state.dart';

const _draftRefusal = 'the server cannot be saved: ';

String? mcpProblemText(L10n l10n, String problem) => switch (problem) {
  'name-invalid' => l10n.mcpProblemNameInvalid,
  'name-taken' => l10n.mcpProblemNameTaken,
  'url-invalid' => l10n.mcpProblemUrlInvalid,
  'command-missing' => l10n.mcpCommandRequired,
  'token-missing' => l10n.mcpTokenRequired,
  'row-key-missing' => l10n.mcpProblemRowKeyMissing,
  'row-key-reserved' => l10n.mcpProblemRowKeyReserved,
  'row-key-duplicate' => l10n.mcpProblemRowKeyDuplicate,
  'row-secret-missing' => l10n.mcpProblemRowSecretMissing,
  'authorization-header' => l10n.mcpProblemAuthorizationHeader,
  'name-oauth' => l10n.mcpProblemNameOAuth,
  _ => null,
};

String _problems(L10n l10n, Iterable<String> problems) =>
    problems.map((p) => mcpProblemText(l10n, p) ?? p).join('\n');

/// A failed save, switch or removal, in words.
String customMcpErrorText(L10n l10n, Object error) => switch (error) {
  CustomMcpUnavailableException(reason: CustomMcpUnavailable.disconnected) => l10n.commonEngineUnreachable,
  CustomMcpUnavailableException(reason: CustomMcpUnavailable.refused, :final message) =>
    message == null || message.isEmpty ? l10n.mcpEnableFailed : '${l10n.mcpEnableFailed}: $message',
  CustomMcpUnavailableException() => l10n.mcpUnsupported,
  CustomMcpChangedException() => l10n.mcpChangedElsewhere,
  DshRemoteException(code: 'connectors/conflict') => l10n.mcpConflict,
  DshRemoteException(:final message) when message.startsWith(_draftRefusal) => _problems(
    l10n,
    message.substring(_draftRefusal.length).split(',').map((p) => p.trim()).where((p) => p.isNotEmpty),
  ),
  DshRemoteException(:final message) when message.isNotEmpty => message,
  _ => l10n.connectorsFailed,
};
