import test from 'node:test';
import assert from 'node:assert/strict';
import { IncomingMessage, ServerResponse } from 'node:http';
import { PassThrough } from 'node:stream';
import { createAuthService, hashPassword, verifyPassword, AuthError } from '../src/auth.js';
import { createApp } from '../src/app.js';

function repository() {
  let users = [], sessions = [];
  let nextId = 1;
  const repo = {
    failSession: false,
    get users() { return users; }, get sessions() { return sessions; },
    async query(sql, values) {
      if (sql.startsWith('INSERT INTO users')) {
        if (users.some(u => u.email === values[0])) throw Object.assign(new Error('duplicate'), { code: 'ER_DUP_ENTRY' });
        const user = { id: nextId++, email: values[0], password_hash: values[1], display_name: values[2] };
        users.push(user); return { insertId: user.id };
      }
      if (sql.startsWith('INSERT INTO user_sessions')) {
        if (repo.failSession) throw new Error('Session store failed');
        sessions.push({ hash: values[0], userId: values[1], expired: false }); return {};
      }
      if (sql.startsWith('SELECT id,email')) return users.filter(u => u.email === values[0]);
      if (sql.startsWith('SELECT u.id')) {
        const session = sessions.find(s => s.hash === values[0] && !s.expired);
        return session ? users.filter(u => u.id === session.userId) : [];
      }
      if (sql.startsWith('DELETE FROM user_sessions')) { sessions = sessions.filter(s => s.hash !== values[0]); return {}; }
      assert.fail(`Unexpected SQL ${sql}`);
    },
    async transaction(work) {
      const before = structuredClone({ users, sessions });
      try { return await work(repo.query); }
      catch (error) { users = before.users; sessions = before.sessions; throw error; }
    },
  };
  return repo;
}
const input = { displayName: 'Şennur', email: 'TEST@example.com', password: 'TestPassword-123' };
const requestWithToken = token => ({ get: () => `Bearer ${token}` });

test('password hashes use different salts and verify only the correct password', async () => {
  const a = await hashPassword(input.password), b = await hashPassword(input.password);
  assert.notEqual(a, b);
  assert.ok(!a.includes(input.password));
  assert.equal(await verifyPassword(input.password, a), true);
  assert.equal(await verifyPassword('WrongPassword', a), false);
  assert.equal(await verifyPassword(input.password, 'legacy SAMPLE value'), false);
});

test('registration normalizes email; password and token are never stored in plaintext', async () => {
  const repo = repository(), service = createAuthService(repo);
  const result = await service.register(input);
  assert.equal(result.user.email, 'test@example.com');
  assert.equal(result.user.displayName, 'Şennur');
  assert.equal(result.user.password_hash, undefined);
  assert.match(result.token, /^[a-f0-9]{64}$/);
  assert.notEqual(repo.sessions[0].hash, result.token);
  assert.notEqual(repo.users[0].password_hash, input.password);
  await assert.rejects(service.register({ ...input, email: 'test@example.com' }), e => e.status === 409);
  assert.equal(repo.users.length, 1);
});

test('two accounts stay separate; wrong password and unknown email both return 401', async () => {
  const repo = repository(), service = createAuthService(repo);
  const a = await service.register(input);
  const b = await service.register({ ...input, email: 'second@example.com', displayName: 'İkinci' });
  assert.notEqual(a.user.id, b.user.id);
  assert.equal((await service.authenticate(requestWithToken(a.token))).id, a.user.id);
  assert.equal((await service.authenticate(requestWithToken(b.token))).id, b.user.id);
  const login = await service.login({ email: input.email, password: input.password });
  assert.equal(login.user.id, a.user.id);
  for (const values of [{ email: input.email, password: 'WrongPassword' }, { email: 'unknown@example.com', password: input.password }]) {
    await assert.rejects(service.login(values), e => e.status === 401 && e.message === 'E-posta veya şifre hatalı.');
  }
});

test('logout, expiry and forged tokens cannot access the account', async () => {
  const repo = repository(), service = createAuthService(repo);
  const a = await service.register(input);
  await assert.rejects(service.authenticate(requestWithToken('f'.repeat(64))), e => e.status === 401);
  await assert.rejects(service.authenticate({ get: () => '' }), e => e.status === 401);
  repo.sessions[0].expired = true;
  await assert.rejects(service.authenticate(requestWithToken(a.token)), e => e.status === 401);
  const b = await service.login(input);
  await service.logout(requestWithToken(b.token));
  await assert.rejects(service.authenticate(requestWithToken(b.token)), e => e.status === 401);
});

test('session creation failure rolls back new user creation', async () => {
  const repo = repository(), service = createAuthService(repo);
  repo.failSession = true;
  await assert.rejects(service.register(input));
  assert.equal(repo.users.length, 0);
  assert.equal(repo.sessions.length, 0);
});

function request(app, url, { method = 'GET', body, token } = {}) {
  return new Promise((resolve, reject) => {
    const req = new IncomingMessage(new PassThrough());
    req.method = method; req.url = url; req.headers = {};
    if (token) req.headers.authorization = `Bearer ${token}`;
    if (body !== undefined) {
      const bytes = Buffer.from(JSON.stringify(body));
      req.headers['content-type'] = 'application/json'; req.headers['content-length'] = String(bytes.length);
      req.push(bytes);
    }
    req.push(null);
    const res = new ServerResponse(req);
    res.end = body => resolve({ status: res.statusCode, body: body ? JSON.parse(body) : null, headers: res.getHeaders() });
    app(req, res, reject);
  });
}

test('HTTP registration/login/me/logout work and public catalogue stays public', async () => {
  const service = createAuthService(repository());
  const app = createApp({ authService: service, query: async () => [] });
  const register = await request(app, '/auth/register', { method: 'POST', body: input });
  assert.equal(register.status, 201);
  assert.equal(register.headers['cache-control'], 'no-store');
  const token = register.body.token;
  assert.equal((await request(app, '/auth/me', { token })).body.user.email, 'test@example.com');
  assert.equal((await request(app, '/auth/me')).status, 401);
  assert.equal((await request(app, '/products')).status, 200);
  assert.equal((await request(app, '/auth/login', { method: 'POST', body: { email: input.email, password: input.password } })).status, 200);
  assert.equal((await request(app, '/auth/logout', { method: 'POST', body: {}, token })).status, 200);
  assert.equal((await request(app, '/auth/me', { token })).status, 401);
  assert.equal((await request(app, '/auth/register', { method: 'POST', body: { ...input, password: 'short' } })).status, 400);
});

test('login attempts are rate limited without hashing or database access', async () => {
  const app = createApp({ authService: { login: async () => { throw new AuthError(401, 'E-posta veya şifre hatalı.'); } } });
  for (let i = 0; i < 30; i++) assert.equal((await request(app, '/auth/login', { method: 'POST', body: {} })).status, 401);
  const blocked = await request(app, '/auth/login', { method: 'POST', body: {} });
  assert.equal(blocked.status, 429);
  assert.ok(Number(blocked.headers['retry-after']) > 0);
});
