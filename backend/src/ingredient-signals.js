import express from 'express';
import { AuthError } from './auth.js';
import { queryDatabase } from './db.js';

const reactionTypes = new Set(['reported_allergy', 'reported_sensitivity']);
const ingredientKey = value => value.normalize('NFKC').toLowerCase().replace(/\s+/g, ' ').trim();
function validId(value) {
  if (typeof value !== 'string' || !/^[1-9][0-9]{0,19}$/.test(value) || BigInt(value) > 18446744073709551615n) {
    throw new AuthError(400, 'İçerik veya ürün kimliği geçersiz.');
  }
  return value;
}

// Only explicit user input is persisted in allergies_sensitivities.
// Ingredient overlaps are derived from history; they never create a reaction record.
export function createIngredientSignalsService({ query = queryDatabase } = {}) {
  return {
    async scannedSignals(userId, body) {
      if (!Array.isArray(body?.ingredients) || body.ingredients.length > 150 || body.ingredients.some(i => typeof i !== 'string' || !i.trim() || i.length > 150 || /[\x00-\x1f]/.test(i))) {
        throw new AuthError(400, 'Karşılaştırılacak içerik listesi geçersiz.');
      }
      const names = new Map(body.ingredients.map(i => [ingredientKey(i), i.trim()]));
      const reports = await query(`SELECT r.ingredient_id,r.reaction_type,i.inci_name
        FROM allergies_sensitivities r JOIN ingredients i ON i.id=r.ingredient_id
        WHERE r.user_id=? ORDER BY r.id`, [userId]);
      const matches = reports.filter(r => names.has(ingredientKey(r.inci_name))).map(r => ({
        ingredientId: String(r.ingredient_id), ingredientName: r.inci_name,
        labelName: names.get(ingredientKey(r.inci_name)), type: r.reaction_type, source: 'user_report',
      }));
      return {
        status: !names.size ? 'missing_ingredients' : matches.length ? 'reported_match' : 'no_reported_match',
        checkedIngredientCount: names.size, reportedIngredientCount: new Set(reports.map(r => String(r.ingredient_id))).size,
        reportedMatches: matches,
        warning: !names.size ? 'İçerik etiketi okunmadığı için kişisel karşılaştırma yapılamadı.'
          : matches.length ? 'Etikette daha önce alerji veya hassasiyet bildirdiğin içerikler bulundu.'
          : 'Bildiğin ve kaydettiğin içerik bildirimleriyle birebir eşleşme bulunmadı. Bu sonuç ürünün güvenli olduğunu göstermez.',
        disclaimer: 'Bu karşılaştırma kullanıcı beyanına ve okunan etiket metnine dayanır; teşhis koymaz. Eksik okuma ve farklı içerik adları eşleşmeyi engelleyebilir. Kişisel bildirimlerin ortak kataloğa eklenmez.',
      };
    },
    async ingredientOptions(search = '') {
      if (typeof search !== 'string' || search.length > 100) throw new AuthError(400, 'İçerik araması geçersiz.');
      const rows = await query(`SELECT i.id,i.inci_name FROM ingredients i
        WHERE LOCATE(?,i.inci_name)>0 AND EXISTS (
          SELECT 1 FROM product_ingredients pi JOIN products p ON p.id=pi.product_id
          WHERE pi.ingredient_id=i.id AND p.is_active=1 AND p.data_label='REAL'
        ) ORDER BY i.inci_name,i.id LIMIT 40`, [search.trim()]);
      return { ingredients: rows.map(r => ({ id: String(r.id), name: r.inci_name })) };
    },
    async reportedReactions(userId) {
      const rows = await query(`SELECT r.id,r.ingredient_id,r.reaction_type,r.note,i.inci_name
        FROM allergies_sensitivities r JOIN ingredients i ON i.id=r.ingredient_id
        WHERE r.user_id=? ORDER BY i.inci_name,r.id`, [userId]);
      return { reactions: rows.map(r => ({ id: String(r.id), ingredientId: String(r.ingredient_id),
        ingredientName: r.inci_name, type: r.reaction_type, note: r.note ?? '', source: 'user_report' })) };
    },
    async saveReaction(userId, ingredientId, body) {
      validId(ingredientId);
      if (!reactionTypes.has(body?.type) || typeof body.note !== 'string' || body.note.length > 1000) {
        throw new AuthError(400, 'Bildirim türünü seç; not en fazla 1000 karakter olabilir.');
      }
      const found = await query(`SELECT i.id FROM ingredients i WHERE i.id=? AND EXISTS (
        SELECT 1 FROM product_ingredients pi JOIN products p ON p.id=pi.product_id
        WHERE pi.ingredient_id=i.id AND p.is_active=1 AND p.data_label='REAL'
      )`, [ingredientId]);
      if (!found.length) throw new AuthError(404, 'Katalogda bu içerik bulunamadı.');
      await query(`INSERT INTO allergies_sensitivities (user_id,ingredient_id,reaction_type,note)
        VALUES (?,?,?,?) AS incoming ON DUPLICATE KEY UPDATE note=incoming.note`,
        [userId, ingredientId, body.type, body.note.trim()]);
      return { message: 'Kendi bildirdiğin içerik kaydedildi.' };
    },
    async deleteReaction(userId, reactionId) {
      const result = await query('DELETE FROM allergies_sensitivities WHERE id=? AND user_id=?', [validId(reactionId), userId]);
      if (!result.affectedRows) throw new AuthError(404, 'Silebileceğin içerik bildirimi bulunamadı.');
      return { message: 'İçerik bildirimin kaldırıldı. Ürün geçmişin korunur.' };
    },
    async productSignals(userId, productId) {
      validId(productId);
      const products = await query("SELECT id,ingredient_list_status FROM products WHERE id=? AND is_active=1 AND data_label='REAL'", [productId]);
      if (!products.length) throw new AuthError(404, 'Ürün bulunamadı.');
      const [reported, overlaps] = await Promise.all([
        query(`SELECT r.ingredient_id,r.reaction_type,i.inci_name FROM allergies_sensitivities r
          JOIN product_ingredients pi ON pi.ingredient_id=r.ingredient_id
          JOIN ingredients i ON i.id=r.ingredient_id
          WHERE r.user_id=? AND pi.product_id=? ORDER BY pi.ingredient_position,r.id`, [userId, productId]),
        query(`SELECT h.product_id,p.name AS product_name,p.ingredient_list_status,
          current_pi.ingredient_id,i.inci_name FROM user_product_history h
          JOIN products p ON p.id=h.product_id
          JOIN product_ingredients previous_pi ON previous_pi.product_id=h.product_id
          JOIN product_ingredients current_pi ON current_pi.ingredient_id=previous_pi.ingredient_id AND current_pi.product_id=?
          JOIN ingredients i ON i.id=current_pi.ingredient_id
          WHERE h.user_id=? AND h.experience='negative' AND h.product_id<>?
          ORDER BY h.product_id,current_pi.ingredient_position`, [productId, userId, productId]),
      ]);
      const history = new Map();
      for (const row of overlaps) {
        const key = String(row.product_id);
        if (!history.has(key)) history.set(key, { productId: key, productName: row.product_name,
          ingredientListStatus: row.ingredient_list_status, source: 'negative_product_overlap', ingredients: [] });
        history.get(key).ingredients.push({ id: String(row.ingredient_id), name: row.inci_name });
      }
      return {
        productId, ingredientListStatus: products[0].ingredient_list_status,
        reportedMatches: reported.map(r => ({ ingredientId: String(r.ingredient_id), ingredientName: r.inci_name,
          type: r.reaction_type, source: 'user_report' })),
        experienceMatches: [...history.values()],
        warning: 'Bildirilen alerji ve hassasiyetler kullanıcı beyanıdır. Ürünlerle ortak içerikler reaksiyonun nedenini göstermez. Eşleşme bulunmaması güvenlik garantisi değildir.',
      };
    },
  };
}

export function createIngredientSignalsRouter({ auth, service = createIngredientSignalsService() }) {
  const router = express.Router();
  const run = fn => async (req, res) => {
    res.set('Cache-Control', 'no-store');
    try {
      const user = await auth.authenticate(req);
      res.json(await fn(req, user.id));
    } catch (error) {
      if (error instanceof AuthError) return res.status(error.status).json({ message: error.message });
      console.error('İçerik bildirimi:', error.code ?? 'INGREDIENT_SIGNALS_FAILED');
      res.status(503).json({ message: 'İçerik bilgileri şu anda işlenemedi. Tekrar dene.' });
    }
  };
  router.get('/me/ingredient-options', run(req => service.ingredientOptions(req.query.q)));
  router.get('/me/ingredient-reactions', run((req, userId) => service.reportedReactions(userId)));
  router.put('/me/ingredient-reactions/:id', run((req, userId) => service.saveReaction(userId, req.params.id, req.body)));
  router.delete('/me/ingredient-reactions/:id', run((req, userId) => service.deleteReaction(userId, req.params.id)));
  router.get('/products/:id/ingredient-signals', run((req, userId) => service.productSignals(userId, req.params.id)));
  return router;
}
