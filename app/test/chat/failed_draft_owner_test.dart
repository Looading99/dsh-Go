import 'dart:io';

import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/session_sync_host.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  Future<void> scenario(Future<void> Function(SyncHarness h) run) =>
      HttpOverrides.runWithHttpOverrides(() async {
        final h = await SyncHarness.start();
        try {
          await run(h);
        } finally {
          await h.close();
        }
      }, RealSyncHttp());

  test('a failed draft stays editable beside the next draft and can be discarded', () => scenario((h) async {
    h.chat.keepFailedDraft('old text', const []);
    final kept = h.state.pending.where((p) => p.text == 'old text').single;
    expect(kept.failed, isTrue);
    h.chat.keepFailedDraft('next text', const []);
    expect(h.state.pending.where((p) => p.text == 'old text'), hasLength(1));
    expect(h.state.pending.where((p) => p.text == 'next text'), hasLength(1));
    h.chat.discardFailed(kept);
    expect(h.state.pending.where((p) => p.text == 'old text'), isEmpty);
    expect(h.state.pending.where((p) => p.text == 'next text'), hasLength(1));
  }));

  test('switching host drops the previous host conversation and drafts', () => scenario((h) async {
    expect(h.state.pending, isNotEmpty);
    expect(h.chat.events, isNotEmpty);
    h.chat.keepFailedDraft('only on host A', const []);
    expect(h.state.pending.where((p) => p.text == 'only on host A'), hasLength(1));
    h.container.read(activeHostProvider.notifier).select(const HostRef.ssh('other'));
    await h.container.pump();
    final after = h.container.read(chatProvider('S'));
    expect(after.items, isEmpty);
    expect(after.pending, isEmpty);
    expect(after.turns, isEmpty);
  }));
}
