import test from 'node:test';
import assert from 'node:assert/strict';
import { createImageStore } from '../src/image-store.js';

// A tiny in-memory stand-in for the Cloud Storage JSON API.
function fakeStorage({ listStatus = 200 } = {}) {
  const objects = new Map(), calls = [];
  const fetch = async (url, init = {}) => {
    const u = new URL(url); calls.push(`${init.method ?? 'GET'} ${u.pathname}`);
    assert.equal(init.headers.Authorization, 'Bearer t');
    const reply = (status, body = {}, type = 'application/json') => new Response(type === 'application/json' ? JSON.stringify(body) : body, { status, headers: { 'content-type': type } });
    if (u.pathname.startsWith('/upload/')) {
      const body = Buffer.from(init.body), text = body.toString('latin1');
      const meta = JSON.parse(text.slice(text.indexOf('{'), text.indexOf('}\r\n') + 1));
      if (u.searchParams.get('ifGenerationMatch') === '0' && objects.has(meta.name)) return reply(412);
      const start = text.indexOf('\r\n\r\n', text.indexOf(meta.contentType, text.indexOf('}\r\n'))) + 4;
      objects.set(meta.name, { bytes: body.subarray(start, body.length - text.length + text.lastIndexOf('\r\n--')), type: meta.contentType, metadata: meta.metadata });
      return reply(200, { name: meta.name });
    }
    const match = u.pathname.match(/^\/storage\/v1\/b\/([^/]+)\/o(?:\/(.+))?$/);
    assert.equal(match[1], 'pics');
    if (!match[2]) {
      if (listStatus !== 200) return reply(listStatus);
      return reply(200, { items: [...objects.keys()].filter(n => n.startsWith(u.searchParams.get('prefix'))).map(name => ({ name })) });
    }
    const object = objects.get(decodeURIComponent(match[2]));
    if (!object) return reply(404);
    return u.searchParams.get('alt') === 'media' ? reply(200, object.bytes, object.type) : reply(200, { name: match[2] });
  };
  return { fetch, objects, calls };
}
const picture = { bytes: Buffer.from([0xff, 0xd8, 0xff, 1, 2, 3, 13, 10, 45, 45]), mimeType: 'image/jpeg', sourcePage: 'https://world.openbeautyfacts.org/product/1', sourceImage: 'https://images.openbeautyfacts.org/1.jpg' };

test('pictures are stored in the bucket, listed, read back and never overwritten', async () => {
  const gcs = fakeStorage();
  const store = createImageStore({ env: { PRODUCT_IMAGE_BUCKET: 'pics' }, fetch: gcs.fetch, token: async () => 't' });
  assert.equal(await store.ready(), true);
  assert.equal(await store.has('140'), false);
  assert.equal(await store.put('140', picture), true);
  assert.deepEqual(gcs.objects.get('products/140').bytes, picture.bytes);
  assert.equal(gcs.objects.get('products/140').metadata.sourcePage, picture.sourcePage);
  assert.equal(await store.has('140'), true);
  assert.deepEqual([...await store.ids()], ['140']);
  const read = await store.get('140');
  assert.deepEqual(read, { bytes: picture.bytes, mimeType: 'image/jpeg' });
  // A second picture for the same product keeps the first one.
  assert.equal(await store.put('140', { ...picture, bytes: Buffer.from('other') }), true);
  assert.deepEqual(gcs.objects.get('products/140').bytes, picture.bytes);
  assert.equal(await store.get('99'), null);
  assert.equal(await store.put('../x', picture), false);
});

test('without a bucket or access pictures stay off and are retried after five minutes; 0 turns them off', async () => {
  const none = createImageStore({ env: {}, fetch: () => assert.fail('no bucket, no calls'), token: async () => 't' });
  assert.equal(await none.ready(), false);
  assert.deepEqual([...await none.ids()], []);
  let time = 0;
  const denied = fakeStorage({ listStatus: 403 });
  const store = createImageStore({ env: { PRODUCT_IMAGE_BUCKET: 'pics' }, fetch: denied.fetch, token: async () => 't', now: () => time });
  assert.equal(await store.ready(), false);
  assert.equal(await store.ready(), false); assert.equal(denied.calls.length, 1);
  time = 300001; assert.equal(await store.ready(), false); assert.equal(denied.calls.length, 2);
  const off = createImageStore({ env: { PRODUCT_IMAGE_BUCKET: 'pics', PRODUCT_WEB_IMAGES_ENABLED: '0' }, fetch: () => assert.fail('off'), token: async () => 't' });
  assert.equal(await off.ready(), false);
});
