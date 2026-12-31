import test from 'node:test';
import assert from 'node:assert/strict';
import { IncomingMessage, ServerResponse } from 'node:http';
import { PassThrough } from 'node:stream';
import { createApp } from '../src/app.js';
import { AuthError } from '../src/auth.js';
import { createProductScanService, validateScanImages, validateScanProduct } from '../src/product-scan.js';
const image = { mimeType: 'image/png', base64: 'iVBORw0KGgo=' };
const payload = { consent: true, images: [image] };
const product = { brand: 'Example', name: 'Cream 50 ml', category: 'moisturizer', ingredients: ['Aqua', 'Glycerin'], confirmed: true };
function request(app, body, token = 'yes') {
  return new Promise((resolve, reject) => {
    const req = new IncomingMessage(new PassThrough()); req.method = 'POST'; req.url = '/product-scans/scan';
    const bytes = Buffer.from(JSON.stringify(body));
    req.headers = { 'content-type': 'application/json', 'content-length': String(bytes.length), ...(token ? { authorization: `Bearer ${token}` } : {}) };
    req.push(bytes); req.push(null);
    const res = new ServerResponse(req);
    res.end = body => { res.emit('finish'); resolve({ status: res.statusCode, body: JSON.parse(body) }); };
    app(req, res, reject);
  });
}
const auth = { authenticate: async req => { if (!req.headers.authorization) throw new AuthError(401, 'Giriş yap.'); return { id: '7' }; } };
test('photos require consent, enforce size limits and reject URLs or disguised files', () => {
  assert.equal(validateScanImages(payload).length, 1);
  for (const body of [{ ...payload, consent: false }, { consent: true, images: [{ url: 'http://localhost/private' }] },
    { consent: true, images: [{ mimeType: 'image/png', base64: Buffer.from('not png').toString('base64') }] },
    { consent: true, images: [image, image, image] }, { consent: true, images: [{ ...image, base64: 'a'.repeat(2097153) }] }]) assert.throws(() => validateScanImages(body), e => e.status === 400);
});
test('scan uses only supplied images and suggests catalogue matches without writing', async () => {
  let requested;
  const service = createProductScanService({ groq: { json: async args => { requested = args; return { readable: true, ...product, uncertain: true }; } },
    query: async sql => { assert.match(sql, /^SELECT/); return [{ id: 20, name: product.name, brand: product.brand }]; }, transaction: () => assert.fail('must not write') });
  const result = await service.scan(payload);
  assert.equal(result.matches[0].id, '20'); assert.equal(result.draft.uncertain, true);
  assert.equal(requested.content.filter(i => i.type === 'image_url').length, 1);
  assert.ok(!JSON.stringify(requested).includes('userId'));
});
test('scan returns the existing catalogue product despite case, dashes, brand prefix and size spacing', async () => {
  const groq = { json: async () => ({ readable: true, brand: 'LA ROCHE POSAY', name: 'La Roche-Posay Effaclar Duo+ 40ml', category: 'moisturizer', uncertain: false }) };
  const rows = [{ id: 31, brand: 'La Roche-Posay', name: 'Effaclar Duo+ 40 ml', category: 'moisturizer' },
    { id: 32, brand: 'La Roche-Posay', name: 'Effaclar Duo+ SPF 30', category: 'moisturizer' },
    { id: 33, brand: 'Avene', name: 'Effaclar Duo+ 40 ml', category: 'moisturizer' }];
  const personalSignals = { scannedSignals: async () => ({ reportedMatches: [] }) };
  const service = createProductScanService({ groq, query: async () => rows, personalSignals, webIngredients: { search: async () => ({ candidate: null }) }, transaction: () => assert.fail('must not write') });
  const result = await service.scan(payload, '7');
  assert.deepEqual(result.existingProduct, { id: '31', brand: 'La Roche-Posay', name: 'Effaclar Duo+ 40 ml', category: 'moisturizer', imageAdded: false, hasImage: false });
  assert.ok(!result.matches.some(m => m.id === '33'));
  const other = createProductScanService({ groq: { json: async () => ({ readable: true, brand: 'La Roche-Posay', name: 'Effaclar Duo+ 40 ml', category: 'sunscreen' }) },
    query: async () => rows, personalSignals, webIngredients: { search: async () => ({ candidate: null }) } });
  assert.equal((await other.scan(payload, '7')).existingProduct, null);
});
test('confirm reuses an existing page when only the brand prefix or Turkish letters differ', async () => {
  const service = createProductScanService({ transaction: async fn => fn(async sql => {
    if (sql.startsWith('SELECT p.id')) return [{ id: 136, brand: 'Eczacıbaşı', name: 'Excipial HYDRO %2 Emülsiyon 200 mL' }];
    if (sql.startsWith('SELECT i.inci_name')) return [{ inci_name: 'Urea' }];
    assert.fail('must not insert a duplicate');
  }) });
  const result = await service.save({ ...product, brand: 'Eczacibasi', name: 'Eczacıbaşı Excipial Hydro %2 Emülsiyon 200ml' });
  assert.equal(result.productId, '136'); assert.equal(result.existing, true);
});
test('an existing product without a picture gets one from the internet when it is scanned', async () => {
  const picture = { bytes: Buffer.from('x'), mimeType: 'image/png', sourcePage: 'https://world.openbeautyfacts.org/product/1' };
  const persisted = [];
  const make = ({ catalogueImage = null, stored = false, found = picture } = {}) => createProductScanService({
    groq: { json: async () => ({ readable: true, brand: 'Vaseline', name: 'Gluta-Hya Losyon 200ml', category: 'moisturizer' }) },
    query: async () => [{ id: 139, brand: 'Vaseline', name: 'Gluta-Hya Losyon 200 ml', category: 'moisturizer', catalogue_key: 'scan-abc' }],
    personalSignals: { scannedSignals: async () => ({ reportedMatches: [] }) },
    webIngredients: { search: async () => assert.fail('existing page needs no ingredient search') },
    imageLookup: () => catalogueImage,
    webImages: { enabled: async () => true, hasPicture: async () => stored, find: async () => found, persist: async (id, asset) => { persisted.push([id, asset]); return true; } },
  });
  assert.equal((await make().scan(payload, '7')).existingProduct.imageAdded, true);
  assert.deepEqual(persisted, [['139', picture]]);
  for (const options of [{ stored: true }, { catalogueImage: { url: '/x' } }, { found: null }]) assert.equal((await make(options).scan(payload, '7')).existingProduct.imageAdded, false);
  assert.equal(persisted.length, 1);
});
test('saving a new product stores an internet picture automatically unless the user removed it', async () => {
  const picture = { bytes: Buffer.from('x'), mimeType: 'image/png' };
  const run = async (body, find = async () => picture) => {
    const saved = [];
    const service = createProductScanService({
      imageWaitMs: 50,
      personalSignals: { scannedSignals: async () => ({ reportedMatches: [] }) },
      webImages: { approved: () => null, enabled: async () => true, find, persist: async (id, asset) => { if (asset) saved.push(id); return !!asset; } },
      transaction: async fn => fn(async (sql, v) => {
        if (sql.startsWith('SELECT')) return [];
        if (sql.startsWith('INSERT INTO products')) return { insertId: 40 };
        if (sql.startsWith('INSERT INTO ingredients')) return { insertId: v[0] === 'Aqua' ? 1 : 2 };
        return {};
      }) });
    return { result: await service.save(body, '7'), saved };
  };
  const auto = await run(product);
  assert.equal(auto.result.imageSaved, true); assert.deepEqual(auto.saved, ['40']);
  const declined = await run({ ...product, imageDeclined: true }, () => assert.fail('must not search'));
  assert.equal(declined.result.imageSaved, false); assert.deepEqual(declined.saved, []);
  const slow = await run(product, () => new Promise(() => {}));
  assert.equal(slow.result.productId, '40');
});
test('unreadable images do not invent or search products', async () => {
  const service = createProductScanService({ groq: { json: async () => ({ readable: false, name: 'hallucination' }) }, query: () => assert.fail('no search') });
  assert.equal((await service.scan(payload)).readable, false);
});
test('confirmation validates mandatory fields and normalizes duplicates', async () => {
  const service = createProductScanService({ transaction: () => assert.fail('invalid must not write') });
  for (const body of [{ ...product, confirmed: false }, { ...product, ingredients: [] }, { ...product, category: 'medicine' }]) await assert.rejects(service.save(body), e => e.status === 400);
  assert.deepEqual(validateScanProduct({ ...product, ingredients: ['Aqua', ' aqua ', 'Glycerin'] }).ingredients, ['aqua', 'Glycerin']);
});
test('an existing exact formula is reused without overwriting verified data', async () => {
  const service = createProductScanService({ transaction: async fn => fn(async sql => {
    if (sql.startsWith('SELECT p.id')) return [{ id: 12, brand: product.brand, name: product.name }];
    if (sql.startsWith('SELECT i.inci_name')) return [{ inci_name: 'Aqua' }, { inci_name: 'Glycerin' }];
    assert.fail('must not write');
  }) });
  assert.deepEqual(await service.save(product), { productId: '12', existing: true, imageSaved: false, message: 'Kullanıcı onaylı tarama olarak ortak kataloğa kaydedildi.' });
});
test('new products keep provenance and ingredient order without inventing skin suitability', async () => {
  const writes = [];
  const service = createProductScanService({ transaction: async fn => fn(async (sql, values) => {
    if (sql.startsWith('SELECT')) return [];
    writes.push({ sql, values });
    if (sql.startsWith('INSERT INTO products')) return { insertId: 21, affectedRows: 1 };
    if (sql.startsWith('INSERT INTO ingredients')) return { insertId: values[0] === 'Aqua' ? 1 : 2 };
    return {};
  }) });
  assert.equal((await service.save(product)).productId, '21');
  assert.match(writes[0].sql, /ingredient_source_checked_on/);
  assert.equal(writes[0].values[4], 'user-confirmed-photo');
  assert.equal(writes[0].values[0].length, 64);
  assert.deepEqual(writes.filter(w => w.sql.startsWith('INSERT INTO product_ingredients')).map(w => w.values[2]), [1, 2]);
  assert.ok(!writes.some(w => w.sql.includes('product_skin_types')));
});
test('concurrent retry cannot duplicate ingredient links', async () => {
  const service = createProductScanService({ transaction: async fn => fn(async sql => {
    if (sql.startsWith('SELECT p.id')) return [];
    if (sql.startsWith('INSERT INTO products')) return { insertId: 21, affectedRows: 1 };
    if (sql.startsWith('SELECT ingredient_id')) return [{ ingredient_id: 1 }];
    assert.fail('retry must not write links');
  }) });
  assert.deepEqual(await service.save(product), { productId: '21', existing: true, imageSaved: false, message: 'Kullanıcı onaylı tarama olarak ortak kataloğa kaydedildi.' });
});
test('HTTP authenticates before processing larger photo payloads and limits repeated requests', async () => {
  let calls = 0;
  const app = createApp({ authService: auth, productScanService: { scan: async () => { calls++; return { readable: false }; } } });
  assert.equal((await request(app, payload, null)).status, 401);
  for (let i = 0; i < 5; i++) assert.equal((await request(app, { ...payload, pad: 'a'.repeat(200000) })).status, 200);
  assert.equal((await request(app, payload)).status, 429); assert.equal(calls, 5);
});
test('the user cut-out photo is saved with a new product and can fill an existing product without a picture', async () => {
  const png = Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), Buffer.alloc(40, 1)]);
  const ownImage = { base64: png.toString('base64') };
  const saved = [];
  const webImages = { approved: () => null, enabled: async () => true, find: async () => assert.fail('own photo needs no search'),
    hasPicture: async id => id === '9', persist: async (id, asset) => { saved.push([id, asset.mimeType, asset.sourcePage, asset.bytes.equals(png)]); return true; } };
  const service = createProductScanService({ imageWaitMs: 50, webImages,
    personalSignals: { scannedSignals: async () => ({ reportedMatches: [] }) },
    imageLookup: key => key === 'real-has-file' ? { url: '/x' } : null,
    query: async (_sql, [id]) => id === '404' ? [] : [{ id, catalogue_key: id === '8' ? 'real-has-file' : 'scan-x' }],
    transaction: async fn => fn(async (sql, v) => {
      if (sql.startsWith('SELECT')) return [];
      if (sql.startsWith('INSERT INTO products')) return { insertId: 41 };
      if (sql.startsWith('INSERT INTO ingredients')) return { insertId: v[0] === 'Aqua' ? 1 : 2 };
      return {};
    }) });
  const result = await service.save({ ...product, ownImage }, '7');
  assert.equal(result.imageSaved, true);
  assert.deepEqual(saved, [['41', 'image/png', 'user-photo', true]]);
  assert.equal((await service.addOwnImage('7', { productId: '140', ownImage })).imageSaved, true);
  for (const productId of ['9', '8']) assert.equal((await service.addOwnImage('7', { productId, ownImage })).imageSaved, false);
  await assert.rejects(service.addOwnImage('7', { productId: '404', ownImage }), /bulunamadı/);
  await assert.rejects(service.save({ ...product, ownImage: { base64: Buffer.from('<svg></svg>').toString('base64') } }, '7'), /geçersiz/);
  await assert.rejects(service.addOwnImage('7', { productId: '../1', ownImage }), /bulunamadı/);
  assert.equal(saved.length, 2);
});
test('re-adding a product that was taken off the catalogue brings its page back instead of a hidden row', async () => {
  let insertSql = '';
  const service = createProductScanService({ imageWaitMs: 50,
    personalSignals: { scannedSignals: async () => ({ reportedMatches: [] }) },
    webImages: { approved: () => null, enabled: async () => false, persist: async () => false },
    transaction: async fn => fn(async (sql) => {
      if (sql.startsWith('INSERT INTO products')) { insertSql = sql; return { insertId: 136 }; }
      if (sql.startsWith('SELECT ingredient_id FROM product_ingredients WHERE product_id=? LIMIT 1')) return [{ ingredient_id: 1 }];
      if (sql.startsWith('SELECT')) return [];
      return {};
    }) });
  const result = await service.save(product, '7');
  assert.equal(result.productId, '136'); assert.equal(result.existing, true);
  assert.match(insertSql, /ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID\(id\), is_active=1/);
});
