import express from 'express';
import { createFavoritesRouter, createFavoritesService } from './favorites.js';
import { checkDatabase, queryDatabase } from './db.js';
import path from 'node:path';
import { getProductImage, imageDirectory } from './product-images.js';
import { createAuthRouter, createAuthService } from './auth.js';
import { createCommunityRouter, createCommunityService } from './community.js';
import { createIngredientSignalsRouter, createIngredientSignalsService } from './ingredient-signals.js';
import { createProductScanRouter, createProductScanService } from './product-scan.js';
import { createWebProductImages } from './web-product-images.js';

const categories = new Set(['cleanser', 'moisturizer', 'sunscreen']);
const skinTypes = new Set(['normal', 'dry', 'combination', 'oily']);

export function createApp({ query = queryDatabase, check = checkDatabase, imageLookup = getProductImage, authService = createAuthService(), communityService = createCommunityService(), ingredientSignalsService = createIngredientSignalsService(), favoritesService = createFavoritesService(), productScanService = createProductScanService() } = {}) {
  const app = express();
  app.disable('x-powered-by');
  app.use('/product-scans', createProductScanRouter({ auth: authService, service: productScanService }));
  app.use(express.json({ limit: '100kb' }));
  app.use('/auth', (_req, res, next) => {
    res.set('Access-Control-Allow-Origin', '*');
    res.set('Access-Control-Allow-Headers', 'Content-Type, Authorization');
    res.set('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
    if (_req.method === 'OPTIONS') return res.sendStatus(204);
    next();
  }, createAuthRouter(authService));
  app.use(createCommunityRouter({ auth: authService, service: communityService }));
  app.use(createIngredientSignalsRouter({ auth: authService, service: ingredientSignalsService }));
  app.use(createFavoritesRouter({ auth: authService, service: favoritesService }));
  // Katalog herkese açıktır; kullanıcı geçmişi veya hesap verisi içermez.
  app.use('/products', (_req, res, next) => {
    res.set('Access-Control-Allow-Origin', '*');
    res.set('Cache-Control', 'no-store');
    next();
  });
  app.get('/health', (_req, res) => {
    res.json({ status: 'ok', message: 'DermoSense API çalışıyor' });
  });
  const webImages = createWebProductImages({ query });
  app.get('/product-web-images/:id', async (req, res) => {
    if (!/^[1-9][0-9]{0,15}$/.test(req.params.id)) return res.sendStatus(404);
    try {
      const asset = await webImages.read(req.params.id);
      if (!asset) return res.sendStatus(404);
      res.set('Access-Control-Allow-Origin', '*');
      res.set('X-Content-Type-Options', 'nosniff');
      res.set('Cache-Control', 'public, max-age=3600');
      res.type(asset.mime_type).send(asset.image_bytes);
    } catch { res.sendStatus(503); }
  });
  app.get('/product-images/:key', (req, res) => {
    res.set('Access-Control-Allow-Origin', '*');
    const image = imageLookup(req.params.key);
    if (!image) return res.status(404).json({ message: 'Ürün fotoğrafı bulunamadı.' });
    res.sendFile(path.basename(image.filePath), { root: imageDirectory, dotfiles: 'deny', maxAge: '1h' });
  });
  app.get('/health/db', async (_req, res) => {
    res.set('Cache-Control', 'no-store');
    try {
      await check();
      res.json({ status: 'ok', message: 'MySQL bağlantısı başarılı' });
    } catch (error) {
      console.error('MySQL bağlantı kontrolü:', error.code || 'DB_CHECK_FAILED');
      res.status(503).json({ status: 'error', message: 'MySQL bağlantısı kurulamadı.' });
    }
  });
  app.get('/products', async (req, res) => {
    const { category, skinType, q } = req.query;
    if (Object.keys(req.query).some(key => !['category', 'skinType', 'q'].includes(key)) ||
        (category !== undefined && !categories.has(category)) ||
        (skinType !== undefined && !skinTypes.has(skinType)) ||
        (q !== undefined && (typeof q !== 'string' || q.length > 100))) {
      return res.status(400).json({ message: 'Ürün filtreleri geçersiz.' });
    }
    const clauses = ["p.data_label='REAL'", 'p.is_active=1',
      "(EXISTS (SELECT 1 FROM product_skin_types target WHERE target.product_id=p.id) OR p.catalogue_key LIKE 'scan-%')",
      "p.category IN ('cleanser','moisturizer','sunscreen')"];
    const values = [];
    if (category) { clauses.push('p.category=?'); values.push(category); }
    if (skinType) {
      clauses.push('EXISTS (SELECT 1 FROM product_skin_types s WHERE s.product_id=p.id AND s.skin_type=?)');
      values.push(skinType);
    }
    if (q?.trim()) {
      clauses.push('(LOCATE(?, p.name)>0 OR LOCATE(?, p.brand)>0)');
      values.push(q.trim(), q.trim());
    }
    try {
      const products = await query(`SELECT p.id, p.catalogue_key, p.name, p.brand,
        p.category, p.ingredient_list_status, p.ingredient_source,
        CAST(p.ingredient_source_checked_on AS CHAR) AS checked_on
        FROM products p WHERE ${clauses.join(' AND ')} ORDER BY p.brand, p.name, p.id`, values);
      if (!products.length) return res.json({ products: [], total: 0 });
      const ids = products.map(p => p.id);
      const placeholders = ids.map(() => '?').join(',');
      const ingredients = await query(`SELECT pi.product_id, i.inci_name
        FROM product_ingredients pi JOIN ingredients i ON i.id=pi.ingredient_id
        WHERE pi.product_id IN (${placeholders}) ORDER BY pi.product_id, pi.ingredient_position`, ids);
      const skins = await query(`SELECT product_id, skin_type FROM product_skin_types
        WHERE product_id IN (${placeholders}) ORDER BY product_id, skin_type`, ids);
      const webIds = await webImages.ids();
      const result = products.map(p => ({
        id: String(p.id), catalogueKey: p.catalogue_key, name: p.name, brand: p.brand,
        category: p.category, ingredientListStatus: p.ingredient_list_status,
        sourceUrl: p.ingredient_source === 'user-confirmed-photo' ? null : p.ingredient_source, checkedOn: p.checked_on,
        sourceKind: p.catalogue_key.startsWith('scan-') ? (p.ingredient_source?.startsWith('https://') ? 'user_confirmed_web' : 'user_confirmed_photo') : 'catalogue',
        imageUrl: imageLookup(p.catalogue_key)?.url ?? (webIds.has(String(p.id)) ? `/product-web-images/${p.id}` : null),
        ingredients: ingredients.filter(i => String(i.product_id) === String(p.id)).map(i => i.inci_name),
        skinTypes: skins.filter(s => String(s.product_id) === String(p.id)).map(s => s.skin_type),
      }));
      res.json({ products: result, total: result.length });
    } catch (error) {
      console.error('Ürün kataloğu:', error.code || 'CATALOGUE_FAILED');
      res.status(503).json({ message: 'Ürünler şu anda yüklenemedi. Lütfen tekrar dene.' });
    }
  });
  app.use((_req, res) => res.status(404).json({ message: 'Bu adres bulunamadı.' }));
  app.use((error, _req, res, _next) => {
    if (error.type === 'entity.parse.failed') return res.status(400).json({ message: 'İstek biçimi geçersiz.' });
    if (error.type === 'entity.too.large') return res.status(413).json({ message: 'İstek çok büyük.' });
    console.error('API işlemi:', error.code ?? 'REQUEST_FAILED');
    res.status(500).json({ message: 'İşlem tamamlanamadı.' });
  });
  return app;
}
