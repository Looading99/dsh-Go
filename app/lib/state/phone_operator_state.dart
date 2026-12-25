
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../phone/operator/phone_operator_progress.dart';
import '../phone/operator/phone_operator_request_log.dart';

/// Receipts survive local connection and configuration changes until the measurement consumer takes them.
final phoneOperatorRequestLogProvider = Provider<PhoneOperatorRequestLog>((ref) {
  final log = PhoneOperatorRequestLog();
  ref.onDispose(log.dispose);
  return log;
});

/// Progress is visible only to subscribers holding the same local mux generation.
final phoneOperatorProgressProvider = Provider.autoDispose.family<PhoneOperatorProgress, MuxGeneration>((
  ref,
  generation,
) {
  final progress = PhoneOperatorProgress(generation);
  ref.onDispose(progress.dispose);
  return progress;
});

/// Phone operator tooling belonged to the on-device engine. With no local engine
/// (phone control is shown as unavailable) nothing starts a bridge.
final phoneOperatorBridgeProvider = Provider<void>((ref) {});
