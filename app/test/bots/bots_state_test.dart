// DS Bot attachment/approval state: request IDs, settlement with staged names,
// attachment staging, and the transcript helpers the pages lean on.

import 'dart:convert';

import 'package:dsh_app/state/attachments.dart';
import 'package:dsh_app/state/app_info.dart';
import 'package:dsh_app/state/bots_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/notify_state.dart';
import 'package:dsh_app/ui/bots/bot_chat_kit.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<ProviderContainer> start(FakeDsBotTransport transport, {NotifyChannel? notify}) async {
    final container = dsBotContainer(transport, notify: notify);
    addTearDown(container.dispose);
    container.listen(dsBotProvider, (_, _) {});
    container.listen(dsBotInboxProvider, (_, _) {});
    await settle(12);
    return container;
  }

  test('staging files requires both send-files and stage-file capabilities', () async {
    final transport = FakeDsBotTransport();
    transport.handlers['hello'] = (_) => {
      ...transport.helloAnswer(),
      'capabilities': ['send', 'send-files'],
    };
    var container = await start(transport);
    expect(container.read(dsBotProvider).canStageFiles, isFalse);

    final both = FakeDsBotTransport();
    both.handlers['hello'] = (_) => {
      ...both.helloAnswer(),
      'capabilities': ['send', 'send-files', 'stage-file'],
    };
    container = await start(both);
    expect(container.read(dsBotProvider).canStageFiles, isTrue);
  });

  group('notifications', () {
    Map<String, Object?> notice(int seq, {String kind = 'message', String? roomId, String text = '初稿写好了'}) => {
      'seq': seq,
      'kind': kind,
      'botId': 'b2',
      'name': 'Writer',
      'roomId': roomId,
      'title': roomId == null ? null : '发布会',
      'text': text,
      'time': DateTime.now().millisecondsSinceEpoch,
    };

    test('Bot notifications mask credentials unless details are hidden', () {
      const key = 'sk-abcdefghijklmnopqrstuvwxyz0123456789';
      final notice = DsBotNotice.fromJson({
        'seq': 1,
        'kind': 'message',
        'botId': 'b2',
        'name': 'Writer',
        'roomId': 'r1',
        'title': '群 $key',
        'text': '结果 $key',
        'time': 1,
      });
      final post = dsBotPost(HostRef.local, notice);
      expect(post.title, isNot(contains(key)));
      expect(post.text, isNot(contains(key)));
      final hidden = dsBotPost(HostRef.local, notice, hideDetails: true);
      expect(hidden.title, AppInfo.name);
      expect(hidden.text, hidden.publicText);
      expect(hidden.fullText, hidden.publicText);
    });

    test('hidden details keep room content inside the app and keep the tap target', () async {
      final transport = FakeDsBotTransport();
      final notify = RecordingNotifyChannel();
      final container = await start(transport, notify: notify);
      container.read(appForegroundProvider.notifier).set(false);
      await container.read(notifyPrefsProvider.notifier).setHideDetails(true);
      transport.emit('notice', notice(1, roomId: 'r1'));
      transport.emit('notice', notice(2, kind: 'question', text: '要发布吗？'));
      await settle();

      expect(notify.shown.map((p) => (p.sessionId, p.kind, p.attention)), [
        ('r1', dsBotTapRoom, false),
        ('b2', dsBotTapBot, true),
      ]);
      for (final post in notify.shown) {
        expect(post.title, AppInfo.name);
        expect(post.text, post.publicText);
        expect(post.fullText, post.publicText);
      }
      final latest = container.read(dsBotInboxProvider).latest;
      expect(latest['r1']!.title, '发布会');
      expect(latest['b2']!.text, '要发布吗？');
    });
  });

  group('chats', () {
    test('a page reload cannot use an older identical message as the new echo', () async {
      final transport = FakeDsBotTransport()
        ..chatItems = [
          {'id': 'old', 'kind': 'user', 'text': 'again', 'time': 1},
        ];
      final container = await start(transport);
      final sub = container.listen(botChatProvider('b2'), (_, _) {});
      addTearDown(sub.close);
      await settle();
      final chat = container.read(botChatProvider('b2').notifier);
      expect(await chat.send('again'), isTrue);
      await chat.reload();
      expect(container.read(botChatProvider('b2')).pending, hasLength(1));
      transport.emit('message', {
        'botId': 'b2',
        'sessionId': 'b2-c',
        'item': {'id': 'new', 'kind': 'user', 'text': 'again', 'time': 2},
      });
      await settle();
      expect(container.read(botChatProvider('b2')).pending, isEmpty);
    });

    test('equal text and time do not coalesce two user requests with distinct IDs', () {
      DsBotItem message(String id) => DsBotItem.fromJson({'kind': 'user', 'requestId': id, 'time': 1, 'text': 'again'});
      expect(message('one').sameAs(message('two')), isFalse);
      expect(message('one').sameAs(message('one')), isTrue);
    });

    test('a sent message shows until it echoes and the reply streams in', () async {
      final transport = FakeDsBotTransport()..chatItems = [];
      final container = await start(transport);
      final sub = container.listen(botChatProvider('b2'), (_, _) {});
      addTearDown(sub.close);
      await settle();
      final chat = container.read(botChatProvider('b2').notifier);
      expect(container.read(botChatProvider('b2')).sessionId, 'b2-c');

      expect(await chat.send('  写个开场白 '), isTrue);
      expect(transport.calls.last.$1, 'send');
      final sentId = container.read(botChatProvider('b2')).pending.single.requestId;
      expect(sentId, isNotEmpty);
      expect(transport.calls.last.$2, {'sessionId': 'b2', 'text': '写个开场白', 'requestId': sentId});
      expect(container.read(botChatProvider('b2')).pending.single.text, '写个开场白');

      final time = DateTime.now().millisecondsSinceEpoch;
      transport.emit('message', {
        'botId': 'b2',
        'sessionId': 'b2-c',
        'item': {'kind': 'user', 'text': '写个开场白', 'time': time, 'requestId': sentId},
      });
      transport.emit('stream', {'botId': 'b2', 'sessionId': 'b2-c', 'attemptId': 'a1', 'phase': 'start'});
      transport.emit('stream', {'botId': 'b2', 'sessionId': 'b2-c', 'attemptId': 'a1', 'text': '各位'});
      transport.emit('stream', {'botId': 'b2', 'sessionId': 'b2-c', 'attemptId': 'a1', 'text': '好'});
      transport.emit('stream', {'botId': 'm1', 'sessionId': 'm1c', 'attemptId': 'a9', 'phase': 'start'});
      await settle();
      var state = container.read(botChatProvider('b2'));
      expect(state.pending, isEmpty);
      expect(state.items.single.text, '写个开场白');
      expect(state.streaming, '各位好');

      transport.emit('message', {
        'botId': 'b2',
        'sessionId': 'b2-c',
        'item': {'kind': 'bot', 'text': '各位好', 'time': time + 1},
      });
      transport.emit('message', {
        'botId': 'b2',
        'sessionId': 'b2-c',
        'item': {'kind': 'bot', 'text': '各位好', 'time': time + 1},
      });
      await settle();
      state = container.read(botChatProvider('b2'));
      expect(state.items.map((i) => i.text), ['写个开场白', '各位好']);
      expect(state.streaming, isNull);
    });

    test('a failed send goes back to the draft side and says why', () async {
      final transport = FakeDsBotTransport();
      transport.handlers['send'] = (_) => throw const DshRemoteException('bot/read-only', 'held');
      final container = await start(transport);
      final sub = container.listen(botChatProvider('b2'), (_, _) {});
      addTearDown(sub.close);
      await settle();
      expect(await container.read(botChatProvider('b2').notifier).send('hi'), isFalse);
      final state = container.read(botChatProvider('b2'));
      expect(state.pending, isEmpty);
      expect(state.error, '另一个 DSH 正在使用这个团队');
    });

    test('attachments stage on send and reach the host as separate references', () async {
      final transport = FakeDsBotTransport(team: sampleTeam(working: false)..['imageLimits'] = {'maxImagesPerMessage': 2});
      transport.handlers['hello'] = (_) => {
        ...transport.helloAnswer(),
        'capabilities': ['send', 'send-images', 'send-files', 'stage-file'],
      };
      transport.handlers['stage-image'] = (_) => {'id': 'photo-a'};
      transport.handlers['stage-file'] = (_) => {'id': 'file-a'};
      final container = await start(transport);
      final sub = container.listen(botChatProvider('b2'), (_, _) {});
      addTearDown(sub.close);
      await settle();
      final chat = container.read(botChatProvider('b2').notifier);
      final image = DraftAttachment(name: 'cat.png', bytes: base64Decode('YWJj'), mediaType: 'image/png');
      final file = DraftAttachment(name: 'notes.txt', bytes: base64Decode('YWJj'));
      expect(await chat.send('hi', attachments: [image, file]), isTrue);
      expect(transport.calls.last.$1, 'send');
      expect(transport.calls.last.$2, {
        'sessionId': 'b2',
        'text': 'hi',
        'requestId': isNotEmpty,
        'images': ['photo-a'],
        'files': ['file-a'],
      });
      final pending = container.read(botChatProvider('b2')).pending.single;
      expect(pending.images, 1);
      expect(pending.fileNames, ['notes.txt']);
    });

    test('attachments are refused when the host lacks the capability', () async {
      final transport = FakeDsBotTransport(team: sampleTeam(working: false));
      final container = await start(transport);
      final sub = container.listen(botChatProvider('b2'), (_, _) {});
      addTearDown(sub.close);
      await settle();
      final chat = container.read(botChatProvider('b2').notifier);
      final file = DraftAttachment(name: 'notes.txt', bytes: base64Decode('YWJj'));
      expect(await chat.send('hi', attachments: [file]), isFalse);
      expect(transport.endpoints.where((e) => e == 'stage-file' || e == 'send'), isEmpty);
    });
  });

  group('helpers', () {
    test('an out-of-order echo only settles its own request, including normalized attachments', () {
      final first = DsBotPending('again', DateTime.now(), requestId: 'one');
      final second = DsBotPending('again', DateTime.now(), requestId: 'two', fileNames: ['file.txt']);
      const other = DsBotItem(kind: DsBotItemKind.user, text: 'again', requestId: 'other');
      const echo = DsBotItem(kind: DsBotItemKind.user, text: 'again', requestId: 'two');
      expect(settlePending([first, second], [other, echo]), [first]);
    });

    test('settlePending drops each echoed message once', () {
      final at = DateTime(2026);
      final pending = [DsBotPending('hi', at), DsBotPending('hi', at), DsBotPending('other', at)];
      final left = settlePending(pending, [const DsBotItem(kind: DsBotItemKind.user, text: 'hi ')]);
      expect(left.map((p) => p.text), ['hi', 'other']);
    });

    test('transcriptRows hides only a host-marked pending view', () {
      final rows = transcriptRows([
        DsBotItem(kind: DsBotItemKind.view, title: 'Past', callId: 'c1', view: const {'type': 'text', 'text': 'x'}),
        DsBotItem(kind: DsBotItemKind.view, title: 'Pending', callId: 'c1', view: const {'type': 'text'}, pending: true),
      ]);
      expect(rows.whereType<BotItemRow>().length, 1);
      expect((rows.whereType<BotItemRow>().single.item.title), 'Past');
    });

    test('transcriptRows marks one speaker\'s runs and puts a time between distant messages', () {
      final t0 = DateTime(2026, 10, 24, 9);
      final rows = transcriptRows([
        DsBotItem(kind: DsBotItemKind.bot, botId: 'a', text: '1', time: t0),
        DsBotItem(kind: DsBotItemKind.bot, botId: 'a', text: '2', time: t0.add(const Duration(minutes: 1))),
        DsBotItem(kind: DsBotItemKind.bot, botId: 'b', text: '3', time: t0.add(const Duration(minutes: 2))),
        DsBotItem(kind: DsBotItemKind.bot, botId: 'b', text: '4', time: t0.add(const Duration(hours: 1))),
      ], streaming: '…');
      expect(rows.map((r) => r.runtimeType.toString()), [
        'BotTimeRow',
        'BotItemRow',
        'BotItemRow',
        'BotItemRow',
        'BotTimeRow',
        'BotItemRow',
        'BotStreamingRow',
      ]);
      final items = rows.whereType<BotItemRow>().map((r) => r.continued).toList();
      expect(items, [false, true, false, false]);
    });
  });
}
