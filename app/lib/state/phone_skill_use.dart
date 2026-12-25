import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../phone/phone_channel.dart';

/// UI provenance only. Native independently binds its original attachment/root.
class PhoneSkillUseOrigin {
  const PhoneSkillUseOrigin._(this.client, this.generation, this.sessionId, this.selectionRevision);
  final DshClient client;
  final MuxGeneration generation;
  final String sessionId;
  final int selectionRevision;

  /// Phone skills belong to the on-device engine, which this build no longer has.
  static PhoneSkillUseOrigin? capture(ProviderContainer container, String sessionId) => null;

  bool current(ProviderContainer container) => false;
}

/// One prepared choice, handed to the composer without replacing its source.
class PreparedPhoneSkill {
  const PreparedPhoneSkill({required this.origin, required this.ready, required this.channel, required this.text});
  final PhoneSkillUseOrigin origin;
  final PhoneSkillReplayReady ready;
  final PhoneChannel channel;
  final String text;
  Future<bool> discard() => channel.discardSkillReplay(ready.invocation);
}
