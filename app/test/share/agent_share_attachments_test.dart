import 'package:dsh_app/share_code/conversation_export.dart';
import 'package:dsh_app/share_code/conversation_share.dart';
import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/ui/share/share_content.dart';
import 'package:dsh_app/ui/share/share_entry.dart' show normalizeAgentShareItems;
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizeAgentShareItems hydrates transcript images and splits Attached file paths', () {
    final transcript = AgentTranscript()
      ..apply([
        {
          'type': 'user.message',
          'id': 'u1',
          'seq': 1,
          'time': 1700000000000,
          'text': 'Check these\n\nAttached file: /var/data/uploads/report.md\nAttached file: /var/data/uploads/notes.txt',
          'images': [
            {'id': 'agy-123', 'width': 800, 'height': 600, 'mediaType': 'image/jpeg', 'name': 'shot.jpg'},
          ],
        },
      ]);

    final normalized = normalizeAgentShareItems(transcript.items, transcript);
    final user = normalized.single as UserChatItem;
    expect(user.text, 'Check these');
    expect([for (final f in user.files) f.name], ['report.md', 'notes.txt']);
    expect(user.images, hasLength(1));
    expect(user.images.single.attachmentId, 'agy-123');
    expect(user.images.single.mediaType, 'image/jpeg');
    expect(user.images.single.width, 800);
    expect(user.images.single.height, 600);
  });

  test('shareQuestionOf splits Attached file lines into file chips and keeps clean text', () {
    final prompt = UserChatItem(
      seq: 1,
      time: DateTime.utc(2026, 1, 1),
      text: 'Summarize\n\nAttached file: /tmp/uploads/analysis-report.md',
      images: const [
        ImageAttachment(attachmentId: 'img-1', mediaType: 'image/png', width: 400, height: 300),
      ],
      files: const [FileAttachment(name: 'analysis-report.md')],
    );

    final q = shareQuestionOf(prompt);
    expect(q.text, 'Summarize');
    expect([for (final f in q.files) f.name], ['analysis-report.md']);
    expect(q.images, hasLength(1));
    expect((q.images.single as ShareAttachmentImage).attachmentId, 'img-1');
  });

  test('shareContentForItems and shareContentForReply propagate agentSessionKey', () {
    final prompt = UserChatItem(
      seq: 1,
      time: DateTime.utc(2026, 1, 1),
      text: 'Hi',
      images: const [ImageAttachment(attachmentId: 'img-1', mediaType: 'image/jpeg', width: 100, height: 100)],
      files: const [],
    );
    final reply = AssistantChatItem(
      id: 'a1',
      seq: 2,
      time: DateTime.utc(2026, 1, 1, 0, 0, 5),
      text: 'Hello',
      reasoning: '',
      streaming: false,
    );
    final state = ChatState(items: [prompt, reply], turns: const [], title: 'Chat', loading: false);

    final whole = shareContentForItems(state, {prompt.key, reply.key}, agentSessionKey: 'acp:agy/s1');
    expect(whole.agentSessionKey, 'acp:agy/s1');
    expect(whole.copyWith(blocks: whole.blocks).agentSessionKey, 'acp:agy/s1');

    final single = shareContentForReply(state, reply, agentSessionKey: 'acp:agy/s1');
    expect(single.agentSessionKey, 'acp:agy/s1');
  });

  test('ConversationExport moves Attached file lines into UserEntry.files without leaking paths', () {
    final prompt = UserChatItem(
      seq: 1,
      time: DateTime.utc(2026, 1, 1),
      text: 'Inspect this\n\nAttached file: /srv/uploads/spec.md',
      images: const [],
      files: const [],
    );
    final reply = AssistantChatItem(
      id: 'a1',
      seq: 2,
      time: DateTime.utc(2026, 1, 1, 0, 0, 5),
      text: 'Looks good.',
      reasoning: '',
      streaming: false,
    );
    final export = ConversationExport(
      ConversationSource(title: 'Test', items: [prompt, reply], turns: const []),
    );
    final share = export.build(now: DateTime.utc(2026, 1, 1, 0, 1));
    final userEntry = share.entries.whereType<UserEntry>().single;
    expect(userEntry.text, 'Inspect this');
    expect([for (final f in userEntry.files) f.name], ['spec.md']);
  });
}
