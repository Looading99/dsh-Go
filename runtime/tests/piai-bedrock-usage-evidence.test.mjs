import test from 'node:test';
import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import { resolve } from 'node:path';
import { pathToFileURL } from 'node:url';

const prefix = process.env.DSH_TEST_PREFIX ?? process.env.DSH_PREFIX;
const options = { skip: !prefix && 'prepared DSH prefix required' };

test('Bedrock metadata cache counts reach reported usage', options, async t => {
  const bedrockPath = resolve(prefix,
    'node_modules/@earendil-works/pi-ai/dist/api/bedrock-converse-stream.js');
  const { BedrockRuntimeClient } = createRequire(pathToFileURL(bedrockPath))('@aws-sdk/client-bedrock-runtime');
  const { mountPiAi, loadLlmPackage } = await import('../tools/llm-protocol-fixture.mjs');
  const { Context } = await loadLlmPackage('@deepseek-ai/cordis');
  const { BlockAssembler } = await import(pathToFileURL(resolve(prefix,
    'node_modules/@deepseek-ai/dsh-llm/lib/index.js')));
  let raw;
  // Replace only the SDK transport result. The installed public adapter calls
  // the real Bedrock streamSimple/buildBaseOptions/stream and usage mapper.
  // These are modeled SDK events, not a paid AWS request or an HTTP decoder test.
  const send = t.mock.method(BedrockRuntimeClient.prototype, 'send', async command => {
    assert.equal(command.constructor.name, 'ConverseStreamCommand');
    return {
      $metadata: { httpStatusCode: 200 },
      stream: (async function* () {
        yield { messageStart: { role: 'assistant' } };
        yield { contentBlockDelta: { contentBlockIndex: 0, delta: { text: 'Hello' } } };
        yield { contentBlockStop: { contentBlockIndex: 0 } };
        yield { messageStop: { stopReason: 'end_turn' } };
        yield { metadata: { usage: raw, metrics: { latencyMs: 1 } } };
      })(),
    };
  });
  const credential = 'DSH_BEDROCK_USAGE_FIXTURE', previous = process.env[credential];
  process.env[credential] = 'synthetic-not-a-real-key';
  t.after(() => { if (previous === undefined) delete process.env[credential]; else process.env[credential] = previous; });
  const ctx = new Context();
  t.after(() => ctx.fiber.dispose());
  await mountPiAi(ctx, { 'amazon-bedrock': {
    apiKeyEnv: credential, baseURL: 'https://bedrock.example.invalid',
  } });
  const adapter = ctx.llm.adapters.get('amazon-bedrock')?.adapter;
  assert(adapter);
  const models = await adapter.listModels('amazon-bedrock');
  const model = models.find(entry => entry.id.includes('anthropic.claude'));
  assert(model, 'the pinned Bedrock catalog must contain a Claude model');
  for (const [name, usage, expected] of [
    ['cache read', { inputTokens: 23, outputTokens: 7, totalTokens: 4126,
      cacheReadInputTokens: 4096, cacheWriteInputTokens: 0 },
    { inputTokens: 23, outputTokens: 7, cacheReadTokens: 4096, cacheWriteTokens: 0 }],
    ['cache write', { inputTokens: 23, outputTokens: 7, totalTokens: 4126,
      cacheReadInputTokens: 0, cacheWriteInputTokens: 4096 },
    { inputTokens: 23, outputTokens: 7, cacheReadTokens: 0, cacheWriteTokens: 4096 }],
    ['cache fields absent', { inputTokens: 23, outputTokens: 7, totalTokens: 30 },
    { inputTokens: 23, outputTokens: 7 }],
  ]) {
    raw = usage;
    const calls = send.mock.callCount();
    const assembler = new BlockAssembler();
    for await (const chunk of adapter.stream({
      provider: 'amazon-bedrock', model: model.id, maxTokens: 16, tools: [],
      messages: [{ role: 'user', content: [{ type: 'text', text: 'Synthetic hello.' }] }],
    })) assembler.push(chunk);
    assert.equal(send.mock.callCount(), calls + 1, name);
    assert.equal(assembler.finish.kind, 'stop', name);
    assert.deepEqual(assembler.blocks(), [{ type: 'text', text: 'Hello' }], name);
    assert.deepEqual(assembler.usage.reported, expected, name);
    assert.equal(assembler.usage.totalTokens, usage.totalTokens, name);
  }
});
