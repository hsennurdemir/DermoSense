import test from 'node:test';
import assert from 'node:assert/strict';
import { IncomingMessage, ServerResponse } from 'node:http';
import { PassThrough } from 'node:stream';
import { createApp } from '../src/app.js';

// Express is exercised without opening a network port.
function request(app, url) {
  return new Promise((resolve, reject) => {
    const req = new IncomingMessage(new PassThrough());
    req.method = 'GET'; req.url = url; req.headers = {};
    const res = new ServerResponse(req);
    res.end = (body) => resolve({ status: res.statusCode, body: JSON.parse(body), headers: res.getHeaders() });
    app(req, res, reject);
  });
}

test('returns one product with ordered ingredients and multiple skin types', async () => {
  const calls = [];
  const query = async (sql, values) => {
    calls.push({ sql, values });
    if (sql.includes('FROM products p')) return [{ id: 7, catalogue_key: 'real-test', name: 'Test cream', brand: 'Test', category: 'moisturizer', ingredient_list_status: 'complete', ingredient_source: 'https://example.org', checked_on: '2026-12-06' }];
    if (sql.includes('JOIN ingredients')) return [{ product_id: 7, inci_name: 'Aqua' }, { product_id: 7, inci_name: 'Glycerin' }];
    return [{ product_id: 7, skin_type: 'combination' }, { product_id: 7, skin_type: 'dry' }];
  };
  const response = await request(createApp({ query, imageLookup: key => key === 'real-test'
    ? { url: '/product-images/real-test', filePath: '/tmp/test.jpg' } : null }), '/products?category=moisturizer&skinType=combination&q=cream');
  assert.equal(response.status, 200);
  assert.equal(response.body.total, 1);
  assert.deepEqual(response.body.products[0].ingredients, ['Aqua', 'Glycerin']);
  assert.deepEqual(response.body.products[0].skinTypes, ['combination', 'dry']);
  assert.equal(response.body.products[0].id, '7');
  assert.equal(response.body.products[0].imageUrl, '/product-images/real-test');
  assert.match(calls[0].sql, /data_label='REAL'/);
  assert.match(calls[0].sql, /is_active=1/);
  assert.deepEqual(calls[0].values, ['moisturizer', 'combination', 'cream', 'cream']);
  assert.deepEqual(calls[1].values, [7]);
  assert.equal(response.headers['access-control-allow-origin'], '*');
});

test('invalid filters are rejected before querying the database', async () => {
  const query = () => assert.fail('Invalid filter reached DB');
  for (const url of ['/products?category=serum', '/products?skinType=sensitive', '/products?q[x]=a', '/products?category=cleanser&category=sunscreen']) {
    assert.equal((await request(createApp({ query }), url)).status, 400);
  }
});

test('empty search does not load ingredient or skin tables', async () => {
  let calls = 0;
  const response = await request(createApp({ query: async () => { calls++; return []; } }), '/products?q=unknown');
  assert.deepEqual(response.body, { products: [], total: 0 });
  assert.equal(calls, 1);
});

test('database outage returns a generic error without connection secrets', async () => {
  const response = await request(createApp({ query: async () => { throw Object.assign(new Error('secret password'), { code: 'TEST_DB_DOWN' }); } }), '/products');
  assert.equal(response.status, 503);
  assert.ok(!JSON.stringify(response.body).includes('secret'));
});

test('search text stays in bound parameters', async () => {
  let captured;
  await request(createApp({ query: async (sql, values) => { captured = { sql, values }; return []; } }), "/products?q=%27%20OR%201%3D1--");
  assert.ok(!captured.sql.includes("' OR 1=1--"));
  assert.deepEqual(captured.values, ["' OR 1=1--", "' OR 1=1--"]);
});
