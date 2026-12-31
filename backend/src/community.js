import express from 'express';
import { usagePeriod, localToday } from './usage-period.js';
import { AuthError, createAuthService } from './auth.js';
import { queryDatabase, transactionDatabase } from './db.js';

const skins = new Set(['dry','oily','combination','normal']);
const levels = new Set(['none','low','medium','high']);
const experiences = new Set(['positive','negative','neutral']);
function id(value) {
  if (typeof value !== 'string' || !/^[1-9][0-9]{0,19}$/.test(value) || BigInt(value) > 18446744073709551615n) throw new AuthError(400, 'Ürün veya yorum kimliği geçersiz.');
  return value;
}
function reviewInput(body) {
  if (!Number.isInteger(body?.rating) || body.rating < 1 || body.rating > 5 || typeof body.comment !== 'string' || !body.comment.trim() || body.comment.trim().length > 4000) throw new AuthError(400, '1–5 arasında puan seçip en fazla 4000 karakterlik yorum yaz.');
  return { rating: body.rating, comment: body.comment.trim() };
}
const reviewSelect = `SELECT r.id,r.product_id,r.user_id,r.rating,r.comment,r.skin_type_at_review,
 r.is_sensitive_at_review,r.sensitivity_level_at_review,r.from_experience,r.experience,r.usage_days,r.usage_ongoing,
 u.display_name AS author_name FROM reviews r JOIN users u ON u.id=r.user_id`;
function publicReview(row, viewer) {
  return { id: String(row.id), productId: String(row.product_id), rating: row.rating,
    comment: row.comment, skinType: row.skin_type_at_review,
    isSensitive: !!row.is_sensitive_at_review, sensitivityLevel: row.sensitivity_level_at_review,
    authorName: row.author_name, mine: String(row.user_id) === String(viewer),
    fromExperience: !!row.from_experience, experience: row.experience, usageDays: row.usage_days ?? null, usageOngoing: row.usage_ongoing == null ? null : !!row.usage_ongoing };
}

export function createCommunityService({ query = queryDatabase, transaction = transactionDatabase, today = () => localToday() } = {}) {
  async function product(execute, productId) {
    const rows = await execute("SELECT id FROM products WHERE id=? AND is_active=1 AND data_label='REAL'", [id(productId)]);
    if (!rows.length) throw new AuthError(404, 'Ürün bulunamadı.');
  }
  async function skinProfile(execute, userId) {
    const rows = await execute('SELECT skin_type,is_sensitive,sensitivity_level FROM skin_profiles WHERE user_id=?', [userId]);
    if (!rows.length) throw new AuthError(409, 'Önce cilt profilini kaydet.');
    return rows[0];
  }
  async function upsertReview(execute, userId, productId, body, fromExperience, experience, usage = null) {
    const input = reviewInput(body);
    const profile = await skinProfile(execute, userId);
    await execute(`INSERT INTO reviews (user_id,product_id,rating,comment,skin_type_at_review,is_sensitive_at_review,sensitivity_level_at_review,from_experience,experience,usage_days,usage_ongoing)
      VALUES (?,?,?,?,?,?,?,?,?,?,?) AS incoming ON DUPLICATE KEY UPDATE rating=incoming.rating,
      comment=incoming.comment,skin_type_at_review=incoming.skin_type_at_review,
      is_sensitive_at_review=incoming.is_sensitive_at_review,sensitivity_level_at_review=incoming.sensitivity_level_at_review,
      from_experience=incoming.from_experience,experience=incoming.experience,usage_days=incoming.usage_days,usage_ongoing=incoming.usage_ongoing`,
      [userId, productId, input.rating, input.comment, profile.skin_type, profile.is_sensitive,
        profile.sensitivity_level, fromExperience ? 1 : 0, experience, usage?.days ?? null, usage?.ongoing == null ? null : (usage.ongoing ? 1 : 0)]);
  }
  return {
    async getProfile(userId) {
      const rows = await query('SELECT u.display_name,s.skin_type,s.is_sensitive,s.sensitivity_level FROM users u LEFT JOIN skin_profiles s ON s.user_id=u.id WHERE u.id=?', [userId]);
      const row = rows[0];
      if (!row) throw new AuthError(401, 'Hesap bulunamadı.');
      return { displayName: row.display_name, skinType: row.skin_type, isSensitive: !!row.is_sensitive, sensitivityLevel: row.sensitivity_level };
    },
    async saveProfile(userId, body) {
      if (!skins.has(body?.skinType) || !levels.has(body?.sensitivityLevel) || typeof body.displayName !== 'string' || !body.displayName.trim() || body.displayName.trim().length > 80) throw new AuthError(400, 'Adını, cilt tipini ve hassasiyet seviyeni seç.');
      await transaction(async execute => {
        await execute('UPDATE users SET display_name=? WHERE id=?', [body.displayName.trim(), userId]);
        await execute(`INSERT INTO skin_profiles (user_id,skin_type,is_sensitive,sensitivity_level) VALUES (?,?,?,?) AS incoming
          ON DUPLICATE KEY UPDATE skin_type=incoming.skin_type,is_sensitive=incoming.is_sensitive,sensitivity_level=incoming.sensitivity_level`,
          [userId, body.skinType, body.sensitivityLevel === 'none' ? 0 : 1, body.sensitivityLevel]);
      });
      return { message: 'Cilt profilin kaydedildi.' };
    },
    async reviews(productId, viewer, filters = {}) {
      await product(query, productId);
      const clauses = ['r.product_id=?']; const values = [productId];
      if (filters.skinType !== undefined) {
        if (!skins.has(filters.skinType)) throw new AuthError(400, 'Cilt tipi geçersiz.');
        clauses.push('r.skin_type_at_review=?'); values.push(filters.skinType);
      }
      if (filters.sensitivityLevel !== undefined) {
        if (!levels.has(filters.sensitivityLevel)) throw new AuthError(400, 'Hassasiyet seviyesi geçersiz.');
        clauses.push('r.sensitivity_level_at_review=?'); values.push(filters.sensitivityLevel);
      }
      const rows = await query(`${reviewSelect} WHERE ${clauses.join(' AND ')} ORDER BY r.updated_at DESC,r.id DESC LIMIT 200`, values);
      return { reviews: rows.map(row => publicReview(row, viewer)) };
    },
    async ownReviews(userId) {
      return { reviews: (await query(`${reviewSelect} WHERE r.user_id=? ORDER BY r.updated_at DESC,r.id DESC`, [userId])).map(row => publicReview(row, userId)) };
    },
    async writeReview(userId, productId, body) {
      await transaction(async execute => { await product(execute, productId); await upsertReview(execute, userId, productId, body, false, null); });
      return { message: 'Yorumun paylaşıldı.' };
    },
    async editReview(userId, reviewId, body) {
      const input = reviewInput(body);
      const result = await query('UPDATE reviews SET rating=?,comment=? WHERE id=? AND user_id=?', [input.rating, input.comment, id(reviewId), userId]);
      if (!result.affectedRows) throw new AuthError(404, 'Düzenleyebileceğin yorum bulunamadı.');
      return { message: 'Yorum güncellendi.' };
    },
    async deleteReview(userId, reviewId) {
      const result = await query('DELETE FROM reviews WHERE id=? AND user_id=?', [id(reviewId), userId]);
      if (!result.affectedRows) throw new AuthError(404, 'Silebileceğin yorum bulunamadı.');
      return { message: 'Yorum silindi.' };
    },
    async history(userId) {
      const rows = await query('SELECT product_id,experience,private_note,CAST(used_from AS CHAR) AS used_from,CAST(used_until AS CHAR) AS used_until,is_ongoing FROM user_product_history WHERE user_id=? ORDER BY updated_at DESC,id DESC', [userId]);
      return { history: rows.map(row => ({ productId: String(row.product_id), experience: row.experience, privateNote: row.private_note ?? '', usedFrom: row.used_from ?? null, usedUntil: row.used_until ?? null, isOngoing: row.is_ongoing == null ? null : !!row.is_ongoing })) };
    },
    async saveHistory(userId, productId, body) {
      if (!experiences.has(body?.experience) || typeof body.privateNote !== 'string' || body.privateNote.length > 4000 || typeof body.shareReview !== 'boolean') throw new AuthError(400, 'Deneyim bilgisi geçersiz.');
      if (body.shareUsage !== undefined && typeof body.shareUsage !== 'boolean') throw new AuthError(400, 'Süre paylaşım tercihi geçersiz.');
      if (body.shareUsage === true && !body.shareReview) throw new AuthError(400, 'Süre yalnızca yorumla birlikte paylaşılabilir.');
      const period = usagePeriod(body, today());
      if (body.shareUsage && !period?.days) throw new AuthError(400, 'Süre paylaşmak için kullanım tarihi gir.');
      if (body.shareReview) reviewInput(body);
      await transaction(async execute => {
        await product(execute, productId);
        if (period) {
          await execute(`INSERT INTO user_product_history (user_id,product_id,experience,private_note,used_from,used_until,is_ongoing)
            VALUES (?,?,?,?,?,?,?) AS incoming ON DUPLICATE KEY UPDATE experience=incoming.experience,private_note=incoming.private_note,
            used_from=incoming.used_from,used_until=incoming.used_until,is_ongoing=incoming.is_ongoing`,
            [userId, productId, body.experience, body.privateNote, period.from, period.until, period.ongoing == null ? null : (period.ongoing ? 1 : 0)]);
        } else {
          await execute(`INSERT INTO user_product_history (user_id,product_id,experience,private_note) VALUES (?,?,?,?) AS incoming
            ON DUPLICATE KEY UPDATE experience=incoming.experience,private_note=incoming.private_note`, [userId, productId, body.experience, body.privateNote]);
        }
        if (body.shareReview) await upsertReview(execute, userId, productId, body, true, body.experience, body.shareUsage ? period : null);
        else await execute('DELETE FROM reviews WHERE user_id=? AND product_id=? AND from_experience=1', [userId, productId]);
      });
      return { message: body.shareReview ? 'Deneyimin kaydedildi, yorumun paylaşıldı.' : 'Özel deneyimin kaydedildi.' };
    },
    async deleteHistory(userId, productId) {
      await query('DELETE FROM user_product_history WHERE user_id=? AND product_id=?', [userId, id(productId)]);
      return { message: 'Ürün özel geçmişinden kaldırıldı. Paylaştığın yorum korunur.' };
    },
  };
}

export function createCommunityRouter({ auth = createAuthService(), service = createCommunityService() } = {}) {
  const router = express.Router();
  router.use(['/me', '/reviews', '/products'], (req, res, next) => {
    res.set('Access-Control-Allow-Origin', '*'); res.set('Access-Control-Allow-Headers', 'Content-Type, Authorization');
    res.set('Access-Control-Allow-Methods', 'GET, PUT, DELETE, OPTIONS'); res.set('Cache-Control', 'no-store');
    if (req.method === 'OPTIONS') return res.sendStatus(204);
    next();
  });
  const run = fn => async (req, res) => {
    try { res.json(await fn(req)); }
    catch (error) {
      if (error instanceof AuthError) return res.status(error.status).json({ message: error.message });
      console.error('Deneyim işlemi:', error.code ?? 'COMMUNITY_FAILED');
      res.status(503).json({ message: 'Kayıt tamamlanamadı veya veriler alınamadı. Tekrar dene.' });
    }
  };
  const owner = req => auth.authenticate(req);
  router.get('/me/profile', run(async req => service.getProfile((await owner(req)).id)));
  router.put('/me/profile', run(async req => service.saveProfile((await owner(req)).id, req.body)));
  router.get('/me/reviews', run(async req => service.ownReviews((await owner(req)).id)));
  router.get('/me/history', run(async req => service.history((await owner(req)).id)));
  router.put('/me/history/:id', run(async req => service.saveHistory((await owner(req)).id, req.params.id, req.body)));
  router.delete('/me/history/:id', run(async req => service.deleteHistory((await owner(req)).id, req.params.id)));
  router.get('/products/:id/reviews', run(async req => {
    const viewer = req.get('Authorization') ? (await owner(req)).id : null;
    return service.reviews(req.params.id, viewer, req.query);
  }));
  router.put('/products/:id/review', run(async req => service.writeReview((await owner(req)).id, req.params.id, req.body)));
  router.put('/reviews/:id', run(async req => service.editReview((await owner(req)).id, req.params.id, req.body)));
  router.delete('/reviews/:id', run(async req => service.deleteReview((await owner(req)).id, req.params.id)));
  return router;
}
