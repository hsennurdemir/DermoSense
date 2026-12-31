import test from 'node:test';
import assert from 'node:assert/strict';
import { IncomingMessage, ServerResponse } from 'node:http';
import { PassThrough } from 'node:stream';
import { createAuthService } from '../src/auth.js';
import { GoogleVerificationError, verifyGoogleIdToken } from '../src/google-auth.js';
import { createApp } from '../src/app.js';

const idToken = 'header.payload.signature';
const identity = { sub: 'google-subject-123', email: 'skin@example.com', email_verified: true, name: 'Google Test' };
function repository() {
  let users = [], identities = [], sessions = [], nextId = 1;
  const repo = {
    failSession: false,
    get users() { return users; }, get identities() { return identities; }, get sessions() { return sessions; },
    async query(sql, values) {
      if (sql.includes('FROM google_identities g')) {
        const link = identities.find(g => g.google_subject === values[0]);
        return link ? users.filter(u => u.id === link.user_id) : [];
      }
      if (sql.startsWith('SELECT google_subject')) return identities.filter(g => g.user_id === values[0]);
      if (sql.startsWith('SELECT id,email')) return users.filter(u => u.email === values[0]);
      if (sql.startsWith('INSERT INTO users')) {
        if (users.some(u => u.email === values[0])) throw Object.assign(new Error('duplicate'), { code: 'ER_DUP_ENTRY' });
        const googleOnly = sql.includes('NULL');
        const user = { id: nextId++, email: values[0], password_hash: googleOnly ? null : values[1], display_name: values[googleOnly ? 1 : 2] };
        users.push(user); return { insertId: user.id };
      }
      if (sql.startsWith('INSERT INTO google_identities')) {
        if (identities.some(g => g.user_id === values[0] || g.google_subject === values[1])) throw Object.assign(new Error('duplicate'), { code: 'ER_DUP_ENTRY' });
        identities.push({ user_id: values[0], google_subject: values[1] }); return {};
      }
      if (sql.startsWith('INSERT INTO user_sessions')) {
        if (repo.failSession) throw new Error('session failure');
        sessions.push({ hash: values[0], userId: values[1] }); return {};
      }
      assert.fail(`Unexpected SQL: ${sql}`);
    },
    async transaction(work) {
      const before = structuredClone({ users, identities, sessions });
      try { return await work(repo.query); }
      catch (error) { ({ users, identities, sessions } = before); throw error; }
    },
  };
  return repo;
}

test('Google verifier delegates signature, audience and expiry checks to the maintained library', async () => {
  const clientId = '123-server.apps.googleusercontent.com';
  let received;
  const result = await verifyGoogleIdToken(idToken, { clientId, client: {
    async verifyIdToken(input) { received = input; return { getPayload: () => identity }; },
  } });
  assert.deepEqual(received, { idToken, audience: clientId });
  assert.equal(result.sub, identity.sub);
});

test('unconfigured Google auth fails closed; verifier errors never expose the token', async () => {
  await assert.rejects(verifyGoogleIdToken(idToken, { clientId: '', client: { verifyIdToken: () => assert.fail('called without audience') } }), e => e.status === 503);
  await assert.rejects(verifyGoogleIdToken(idToken, { clientId: '123-server.apps.googleusercontent.com', client: {
    verifyIdToken: async () => { throw new Error('secret token: ' + idToken); },
  } }), e => e.status === 401 && !e.message.includes(idToken));
});

test('new Google account creates one passwordless user and returns only an app session', async () => {
  const repo = repository();
  const service = createAuthService({ ...repo, verifyGoogle: async () => identity });
  const result = await service.google({ idToken, email: 'forged@example.com', userId: '999' });
  assert.equal(result.user.email, identity.email);
  assert.equal(repo.users[0].password_hash, null);
  assert.deepEqual(repo.identities, [{ user_id: repo.users[0].id, google_subject: identity.sub }]);
  assert.match(result.token, /^[a-f0-9]{64}$/);
  assert.notEqual(repo.sessions[0].hash, result.token);
  assert.ok(!JSON.stringify(result).includes(idToken));
  await assert.rejects(service.login({ email: identity.email, password: 'AnyPassword-123' }), e => e.status === 401);
});

test('repeat Google login uses immutable subject, even if the verified Google email changes', async () => {
  const repo = repository();
  let claims = identity;
  const service = createAuthService({ ...repo, verifyGoogle: async () => claims });
  const first = await service.google({ idToken });
  claims = { ...identity, email: 'changed@example.com' };
  const second = await service.google({ idToken });
  assert.equal(first.user.id, second.user.id);
  assert.equal(repo.users.length, 1);
  assert.equal(repo.identities.length, 1);
});

test('existing email is never auto-linked; correct existing password preserves the user ID', async () => {
  const repo = repository();
  const service = createAuthService({ ...repo, verifyGoogle: async () => identity });
  const local = await service.register({ email: identity.email, displayName: 'Original name', password: 'ExistingPassword-123' });
  await assert.rejects(service.google({ idToken }), e => e.code === 'GOOGLE_ACCOUNT_LINK_REQUIRED');
  await assert.rejects(service.google({ idToken, password: 'WrongPassword-123' }), e => e.status === 401);
  assert.equal(repo.identities.length, 0);
  const linked = await service.google({ idToken, password: 'ExistingPassword-123' });
  assert.equal(linked.user.id, local.user.id);
  assert.equal(linked.user.displayName, 'Original name');
  assert.equal(repo.users.length, 1);
});

test('unverified emails, missing subjects and invalid tokens cannot create users', async () => {
  const repo = repository();
  for (const claims of [{ ...identity, email_verified: false }, { ...identity, sub: '' }, { ...identity, email: 'invalid' }]) {
    const service = createAuthService({ ...repo, verifyGoogle: async () => claims });
    await assert.rejects(service.google({ idToken }), e => e.status === 401);
  }
  const service = createAuthService({ ...repo, verifyGoogle: async () => { throw new GoogleVerificationError(401, 'invalid', 'GOOGLE_TOKEN_INVALID'); } });
  await assert.rejects(service.google({ idToken }), e => e.status === 401);
  await assert.rejects(service.google({ idToken: 'not a token' }), e => e.status === 400);
  assert.equal(repo.users.length, 0);
});

test('session failure rolls back both Google identity and new account', async () => {
  const repo = repository(); repo.failSession = true;
  const service = createAuthService({ ...repo, verifyGoogle: async () => identity });
  await assert.rejects(service.google({ idToken }));
  assert.equal(repo.users.length, 0);
  assert.equal(repo.identities.length, 0);
});

test('a different Google subject cannot replace an existing Google account link', async () => {
  const repo = repository();
  const local = createAuthService({ ...repo, verifyGoogle: async () => identity });
  await local.register({ email: identity.email, displayName: 'Original', password: 'ExistingPassword-123' });
  await local.google({ idToken, password: 'ExistingPassword-123' });
  const other = createAuthService({ ...repo, verifyGoogle: async () => ({ ...identity, sub: 'different-google-account' }) });
  await assert.rejects(other.google({ idToken, password: 'ExistingPassword-123' }), e => e.code === 'GOOGLE_ACCOUNT_CONFLICT');
  assert.equal(repo.identities[0].google_subject, identity.sub);
});

test('Google HTTP endpoint emits a normal session and rejects malformed tokens', async () => {
  const repo = repository();
  const app = createApp({ authService: createAuthService({ ...repo, verifyGoogle: async () => identity }) });
  const request = body => new Promise((resolve, reject) => {
    const req = new IncomingMessage(new PassThrough());
    const bytes = Buffer.from(JSON.stringify(body));
    req.method = 'POST'; req.url = '/auth/google';
    req.headers = { 'content-type': 'application/json', 'content-length': String(bytes.length) };
    req.push(bytes); req.push(null);
    const res = new ServerResponse(req);
    res.end = value => resolve({ status: res.statusCode, body: JSON.parse(value), headers: res.getHeaders() });
    app(req, res, reject);
  });
  const success = await request({ idToken });
  assert.equal(success.status, 200);
  assert.equal(success.headers['cache-control'], 'no-store');
  assert.equal(success.body.user.email, identity.email);
  assert.equal((await request({ idToken: 'malformed' })).status, 400);
});
