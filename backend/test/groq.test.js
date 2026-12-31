import test from 'node:test';
import assert from 'node:assert/strict';
import { createGroqClient, GroqError } from '../src/groq.js';

test('missing Groq key fails before any outbound request', async () => {
  const client = createGroqClient({ apiKey: () => '', fetchImpl: () => assert.fail('must not call provider') });
  await assert.rejects(client.checkConnection(), e => e.code === 'GROQ_NOT_CONFIGURED');
});
test('connection check verifies model availability without exposing credentials', async () => {
  const client = createGroqClient({ apiKey: () => 'test-secret', model: () => 'test-model', fetchImpl: async (url, options) => {
    assert.equal(url, 'https://api.groq.com/openai/v1/models');
    assert.equal(options.headers.Authorization, 'Bearer test-secret');
    assert.equal(options.redirect, 'error');
    return Response.json({ data: [{ id: 'test-model' }] });
  } });
  assert.deepEqual(await client.checkConnection(), { connected: true, model: 'test-model' });
});
test('provider failures never expose the key or provider diagnostic body', async () => {
  for (const status of [401, 429, 500]) {
    const client = createGroqClient({ apiKey: () => 'test-secret', fetchImpl: async () => new Response('test-secret private input', { status }) });
    await assert.rejects(client.checkConnection(), e => e instanceof GroqError && !e.message.includes('test-secret') && e.status === (status === 429 ? 429 : 503) && e.upstreamStatus === status);
  }
});
test('JSON calls reject malformed, truncated and oversized responses', async () => {
  for (const response of [
    () => Response.json({ choices: [{ finish_reason: 'length', message: { content: '{}' } }] }),
    () => Response.json({ choices: [{ finish_reason: 'stop', message: { content: 'not JSON' } }] }),
    () => new Response('x'.repeat(1024 * 1024 + 1)),
  ]) {
    const client = createGroqClient({ apiKey: () => 'test-secret', fetchImpl: async () => response() });
    await assert.rejects(client.json({ system: 'Return JSON.', content: [{ type: 'text', text: 'test' }] }), e => e instanceof GroqError);
  }
});
test('JSON transport returns only assistant content, never reasoning fields', async () => {
  const client = createGroqClient({ apiKey: () => 'test-secret', fetchImpl: async () => Response.json({ choices: [{ finish_reason: 'stop', message: { content: '{"ok":true}', reasoning: 'not returned' } }] }) });
  assert.deepEqual(await client.json({ system: 'Return JSON.', content: [{ type: 'text', text: 'test' }] }), { ok: true });
});
