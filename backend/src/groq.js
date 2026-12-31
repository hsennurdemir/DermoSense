// Server-only Groq transport. Never import credentials into Flutter or return them.
export class GroqError extends Error {
  constructor(code, status = 503, upstreamStatus) { super('Yapay zekâ hizmeti şu anda kullanılamıyor.'); this.code = code; this.status = status; this.upstreamStatus = upstreamStatus; }
}

export function createGroqClient({
  apiKey = () => process.env.GROQ_API_KEY,
  model = () => process.env.GROQ_MODEL || 'qwen/qwen3.8-27b',
  fetchImpl = fetch,
} = {}) {
  async function request(route, payload) {
    const key = apiKey();
    if (typeof key !== 'string' || !key.trim()) throw new GroqError('GROQ_NOT_CONFIGURED');
    let response;
    try {
      response = await fetchImpl(`https://api.groq.com/openai/v1/${route}`, {
        method: payload ? 'POST' : 'GET',
        headers: { Authorization: `Bearer ${key.trim()}`, ...(payload ? { 'Content-Type': 'application/json' } : {}) },
        ...(payload ? { body: JSON.stringify(payload) } : {}),
        signal: AbortSignal.timeout(25000),
        redirect: 'error',
      });
      if (!response.ok) {
        // Provider error bodies can contain inputs. Do not log or expose them.
        await response.body?.cancel();
        throw new GroqError(response.status === 429 ? 'GROQ_RATE_LIMITED' : response.status === 401 ? 'GROQ_KEY_INVALID' : 'GROQ_UPSTREAM_FAILED', response.status === 429 ? 429 : 503, response.status);
      }
      const declared = Number(response.headers.get('content-length') || 0);
      if (declared > 1024 * 1024) throw new GroqError('GROQ_RESPONSE_TOO_LARGE');
      const reader = response.body.getReader();
      const chunks = [];
      let size = 0;
      try {
        for (;;) {
          const { value, done } = await reader.read();
          if (done) break;
          size += value.byteLength;
          if (size > 1024 * 1024) throw new GroqError('GROQ_RESPONSE_TOO_LARGE');
          chunks.push(Buffer.from(value));
        }
      } finally { await reader.cancel(); }
      return JSON.parse(Buffer.concat(chunks).toString('utf8'));
    } catch (error) {
      if (error instanceof GroqError) throw error;
      throw new GroqError('GROQ_UNAVAILABLE');
    }
  }
  return {
    async checkConnection() {
      const result = await request('models');
      const available = Array.isArray(result.data) && result.data.some(item => item.id === model());
      if (!available) throw new GroqError('GROQ_MODEL_UNAVAILABLE');
      return { connected: true, model: model() };
    },
    async json({ system, content, maxTokens = 2048 }) {
      if (typeof system !== 'string' || !system.trim() || !Array.isArray(content) || !content.length) throw new GroqError('GROQ_REQUEST_INVALID', 400);
      const result = await request('chat/completions', {
        model: model(), temperature: 0, max_completion_tokens: Math.min(4096, Math.max(256, maxTokens)),
        response_format: { type: 'json_object' },
        messages: [{ role: 'system', content: system }, { role: 'user', content }],
      });
      const choice = result.choices?.[0];
      if (choice?.finish_reason !== 'stop' || typeof choice.message?.content !== 'string') throw new GroqError('GROQ_RESPONSE_INVALID');
      try {
        const parsed = JSON.parse(choice.message.content);
        if (!parsed || typeof parsed !== 'object' || Array.isArray(parsed)) throw new Error('invalid');
        return parsed;
      } catch { throw new GroqError('GROQ_RESPONSE_INVALID'); }
    },
  };
}
