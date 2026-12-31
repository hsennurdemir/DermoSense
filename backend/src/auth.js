import { randomBytes, scrypt as scryptCallback, timingSafeEqual, createHash } from 'node:crypto';
import { promisify } from 'node:util';
import express from 'express';
import { queryDatabase, transactionDatabase } from './db.js';
import { GoogleVerificationError, verifyGoogleIdToken } from './google-auth.js';

const scrypt = promisify(scryptCallback);
const parameters = { N: 131072, r: 8, p: 1, maxmem: 256 * 1024 * 1024 };
let hashing = 0;
export class AuthError extends Error {
  constructor(status, message, code) { super(message); this.status = status; this.code = code; }
}
async function derive(password, salt) {
  if (hashing >= 2) throw new AuthError(503, 'Giriş işlemleri yoğun. Biraz sonra tekrar dene.');
  hashing++;
  try { return await scrypt(password, salt, 64, parameters); }
  finally { hashing--; }
}
export async function hashPassword(password) {
  const salt = randomBytes(16).toString('hex');
  return `scrypt$131072$8$1$${salt}$${(await derive(password, salt)).toString('hex')}`;
}
export async function verifyPassword(password, stored) {
  if (typeof stored !== 'string' || !/^scrypt\$131072\$8\$1\$[a-f0-9]{32}\$[a-f0-9]{128}$/.test(stored)) return false;
  const parts = stored.split('$');
  const actual = await derive(password, parts[4]);
  return timingSafeEqual(actual, Buffer.from(parts[5], 'hex'));
}
const tokenHash = token => createHash('sha256').update(token).digest('hex');
const publicUser = row => ({ id: String(row.id), email: row.email, displayName: row.display_name });
function credentials(body, registration = false) {
  const { email, password, displayName } = body ?? {};
  if (typeof email !== 'string' || email.length > 254 || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.trim()) ||
      typeof password !== 'string' || password.length < 8 || password.length > 128 ||
      (registration && (typeof displayName !== 'string' || !displayName.trim() || displayName.trim().length > 80))) {
    throw new AuthError(400, registration ? 'Geçerli bir e-posta, ad ve 8–128 karakterlik şifre kullan.' : 'Geçerli bir e-posta ve 8–128 karakterlik şifre kullan.');
  }
  return { email: email.trim().toLowerCase(), password, displayName: registration ? displayName.trim() : undefined };
}
function bearer(req) {
  const match = /^Bearer ([a-f0-9]{64})$/i.exec(req.get('Authorization') ?? '');
  if (!match) throw new AuthError(401, 'Bu işlem için giriş yapmalısın.');
  return match[1];
}

export function createAuthService({ query = queryDatabase, transaction = transactionDatabase, verifyGoogle = verifyGoogleIdToken } = {}) {
  async function session(execute, user) {
    const token = randomBytes(32).toString('hex');
    await execute('INSERT INTO user_sessions (token_hash,user_id,expires_at) VALUES (?,?,DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 24 HOUR))', [tokenHash(token), user.id]);
    return { token, user: publicUser(user), expiresInSeconds: 86400 };
  }
  return {
    async google(body) {
      if (typeof body?.idToken !== 'string' || body.idToken.length > 16384 ||
          !/^[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+$/.test(body.idToken) ||
          (body.password !== undefined && (typeof body.password !== 'string' || body.password.length < 8 || body.password.length > 128))) {
        throw new AuthError(400, 'Geçerli bir Google oturumu gönder.');
      }
      let identity;
      try { identity = await verifyGoogle(body.idToken); }
      catch (error) {
        if (error instanceof GoogleVerificationError) throw new AuthError(error.status, error.message, error.code);
        throw new AuthError(401, 'Google oturumu doğrulanamadı. Tekrar giriş yap.', 'GOOGLE_TOKEN_INVALID');
      }
      if (!identity || typeof identity.sub !== 'string' || !/^[\x21-\x7e]{1,255}$/.test(identity.sub) ||
          identity.email_verified !== true || typeof identity.email !== 'string' ||
          identity.email.length > 254 || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(identity.email.trim())) {
        throw new AuthError(401, 'Doğrulanmış e-posta içeren bir Google hesabı kullan.', 'GOOGLE_TOKEN_INVALID');
      }
      const email = identity.email.trim().toLowerCase();
      const displayName = (typeof identity.name === 'string' ? identity.name.trim() : '').slice(0, 80) || email.split('@')[0].slice(0, 80);
      const linkedSql = `SELECT u.id,u.email,u.display_name FROM google_identities g
        JOIN users u ON u.id=g.user_id WHERE g.google_subject=? LIMIT 1`;
      const linked = await query(linkedSql, [identity.sub]);
      if (linked[0]) return session(query, linked[0]);

      // An unverified local-email registration must never be silently linked.
      const existing = (await query('SELECT id,email,display_name,password_hash FROM users WHERE email=? LIMIT 1', [email]))[0];
      const linkRequired = () => new AuthError(409,
        'Bu e-posta ile bir DermoSense hesabın var. Google hesabını bağlamak için mevcut DermoSense şifreni bir kez doğrula.',
        'GOOGLE_ACCOUNT_LINK_REQUIRED');
      if (existing && body.password === undefined) throw linkRequired();
      if (existing && !(await verifyPassword(body.password, existing.password_hash))) {
        throw new AuthError(401, 'Mevcut DermoSense şifren doğrulanamadı.', 'GOOGLE_LINK_PASSWORD_INVALID');
      }
      try {
        return await transaction(async execute => {
          const concurrentLink = (await execute(linkedSql, [identity.sub]))[0];
          if (concurrentLink) return session(execute, concurrentLink);
          let user = (await execute('SELECT id,email,display_name,password_hash FROM users WHERE email=? LIMIT 1 FOR UPDATE', [email]))[0];
          if (user) {
            if (!existing || String(user.id) !== String(existing.id) || user.password_hash !== existing.password_hash) throw linkRequired();
            const otherIdentity = (await execute('SELECT google_subject FROM google_identities WHERE user_id=? LIMIT 1', [user.id]))[0];
            if (otherIdentity && otherIdentity.google_subject !== identity.sub) {
              throw new AuthError(409, 'Bu DermoSense hesabına başka bir Google hesabı bağlı.', 'GOOGLE_ACCOUNT_CONFLICT');
            }
          } else {
            const result = await execute('INSERT INTO users (email,password_hash,display_name) VALUES (?,NULL,?)', [email, displayName]);
            user = { id: result.insertId, email, display_name: displayName };
          }
          await execute('INSERT INTO google_identities (user_id,google_subject) VALUES (?,?)', [user.id, identity.sub]);
          return session(execute, user);
        });
      } catch (error) {
        if (['ER_DUP_ENTRY', 'ER_LOCK_DEADLOCK'].includes(error.code)) {
          throw new AuthError(409, 'Hesap bağlantısı değişti. Google ile girişi tekrar dene.', 'GOOGLE_RETRY_REQUIRED');
        }
        throw error;
      }
    },
    async register(body) {
      const input = credentials(body, true);
      const passwordHash = await hashPassword(input.password);
      try {
        return await transaction(async execute => {
          const result = await execute('INSERT INTO users (email,password_hash,display_name) VALUES (?,?,?)', [input.email, passwordHash, input.displayName]);
          return session(execute, { id: result.insertId, email: input.email, display_name: input.displayName });
        });
      } catch (error) {
        if (error.code === 'ER_DUP_ENTRY') throw new AuthError(409, 'Bu e-posta ile zaten bir hesap var. Giriş yapabilirsin.');
        throw error;
      }
    },
    async login(body) {
      const input = credentials(body);
      const rows = await query('SELECT id,email,display_name,password_hash FROM users WHERE email=? LIMIT 1', [input.email]);
      const user = rows[0];
      // Unknown accounts still incur a password derivation to reduce timing differences.
      const stored = user?.password_hash ?? 'scrypt$131072$8$1$' + '0'.repeat(32) + '$' + '0'.repeat(128);
      const valid = await verifyPassword(input.password, stored);
      if (!user || !valid) throw new AuthError(401, 'E-posta veya şifre hatalı.');
      return session(query, user);
    },
    async authenticate(req) {
      const token = bearer(req);
      const rows = await query(`SELECT u.id,u.email,u.display_name FROM user_sessions s
        JOIN users u ON u.id=s.user_id WHERE s.token_hash=? AND s.expires_at>UTC_TIMESTAMP(6) LIMIT 1`, [tokenHash(token)]);
      if (!rows[0]) throw new AuthError(401, 'Oturumun sona ermiş. Tekrar giriş yap.');
      return publicUser(rows[0]);
    },
    async logout(req) {
      const token = bearer(req);
      await query('DELETE FROM user_sessions WHERE token_hash=?', [tokenHash(token)]);
    },
  };
}

export function createAuthRouter(service = createAuthService()) {
  const router = express.Router();
  const attempts = new Map();
  router.use((_req, res, next) => { res.set('Cache-Control', 'no-store'); next(); });
  router.use((req, res, next) => {
    if (req.method !== 'POST' || !['/login', '/register', '/google'].includes(req.path)) return next();
    const now = Date.now();
    if (attempts.size > 10000) for (const [key, entry] of attempts) if (entry.until <= now) attempts.delete(key);
    const key = req.ip ?? 'local';
    let entry = attempts.get(key);
    if (!entry || entry.until <= now) { entry = { count: 0, until: now + 15 * 60000 }; attempts.set(key, entry); }
    if (++entry.count > 30 || attempts.size > 10000) {
      res.set('Retry-After', String(Math.max(1, Math.ceil((entry.until - now) / 1000))));
      return res.status(429).json({ message: 'Çok fazla deneme yaptın. Biraz sonra tekrar dene.' });
    }
    next();
  });
  const action = (fn, status = 200) => async (req, res) => {
    try { res.status(status).json(await fn(req)); }
    catch (error) {
      if (error instanceof AuthError) return res.status(error.status).json({ message: error.message, ...(error.code ? { code: error.code } : {}) });
      console.error('Hesap işlemi:', error.code ?? 'AUTH_FAILED');
      res.status(503).json({ message: 'Hesap işlemi tamamlanamadı. Sunucu bağlantısını kontrol et.' });
    }
  };
  router.post('/register', action(req => service.register(req.body), 201));
  router.post('/login', action(req => service.login(req.body)));
  router.post('/google', action(req => service.google(req.body)));
  router.get('/me', action(async req => ({ user: await service.authenticate(req) })));
  router.post('/logout', action(async req => { await service.logout(req); return { message: 'Çıkış yapıldı.' }; }));
  return router;
}
