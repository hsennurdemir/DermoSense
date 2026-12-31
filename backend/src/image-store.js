import { createHash } from 'node:crypto';
import { GoogleAuth } from 'google-auth-library';

// Internet product pictures live in a Google Cloud Storage bucket (PRODUCT_IMAGE_BUCKET),
// one object per product: products/<id>. The bucket stays private; the API serves the bytes.
// Cloud Run's own disk is wiped on every restart, so pictures cannot be kept there.
const api = 'https://storage.googleapis.com/storage/v1/b';
const upload = 'https://storage.googleapis.com/upload/storage/v1/b';
const objectName = id => `products/${id}`;
const validId = id => /^[1-9][0-9]{0,15}$/.test(String(id));

function defaultToken() {
  const auth = new GoogleAuth({ scopes: ['https://www.googleapis.com/auth/devstorage.read_write'] });
  return async () => (await auth.getAccessToken()) ?? '';
}

// Pictures are on when the bucket is set and reachable. PRODUCT_WEB_IMAGES_ENABLED=0 turns
// them off. A failed check is retried after 5 minutes; meanwhile the catalogue works without them.
export function createImageStore({ env = process.env, fetch = globalThis.fetch, token = defaultToken(), now = Date.now } = {}) {
  const bucket = env.PRODUCT_IMAGE_BUCKET;
  const usable = typeof bucket === 'string' && /^[a-z0-9][a-z0-9._-]{1,220}[a-z0-9]$/.test(bucket);
  let ready = false, failedAt = -Infinity, pending = null, listed = null, listedAt = -Infinity;
  async function call(url, init = {}) {
    const response = await fetch(url, { ...init, headers: { ...init.headers, Authorization: `Bearer ${await token()}` }, signal: AbortSignal.timeout(8000) });
    return response;
  }
  async function listIds() {
    const ids = new Set();
    let pageToken = '';
    for (let page = 0; page < 20; page++) {
      const params = new URLSearchParams({ prefix: 'products/', fields: 'items(name),nextPageToken', maxResults: '1000', ...(pageToken ? { pageToken } : {}) });
      const response = await call(`${api}/${encodeURIComponent(bucket)}/o?${params}`);
      if (!response.ok) throw Object.assign(new Error('list failed'), { code: `GCS_LIST_${response.status}` });
      const body = await response.json();
      for (const item of body.items ?? []) { const id = item.name.slice('products/'.length); if (validId(id)) ids.add(id); }
      if (!body.nextPageToken) break;
      pageToken = body.nextPageToken;
    }
    listed = ids; listedAt = now();
    return ids;
  }
  async function probe() {
    try { await listIds(); console.log('Ürün görselleri Cloud Storage deposunda tutuluyor.'); return true; } catch (error) {
      console.warn('Ürün görsel deposuna erişilemedi:', error.code ?? error.name ?? 'GCS_CHECK_FAILED');
      return false;
    }
  }
  const store = {
    async ready() {
      if (env.PRODUCT_WEB_IMAGES_ENABLED === '0' || !usable) return false;
      if (ready) return true;
      if (now() - failedAt < 300000) return false;
      pending ??= probe().then(ok => { ready = ok; if (!ok) failedAt = now(); pending = null; return ok; });
      return pending;
    },
    // Product ids that have a picture. Cached for a minute so the catalogue list stays fast.
    async ids() {
      if (!await store.ready()) return new Set();
      if (listed && now() - listedAt < 60000) return listed;
      try { return await listIds(); } catch (error) { console.warn('Ürün görselleri listelenemedi:', error.code ?? 'GCS_LIST_FAILED'); return listed ?? new Set(); }
    },
    async has(id) {
      if (!validId(id) || !await store.ready()) return false;
      const response = await call(`${api}/${encodeURIComponent(bucket)}/o/${encodeURIComponent(objectName(id))}?fields=name`);
      if (response.status === 404) return false;
      if (!response.ok) throw Object.assign(new Error('check failed'), { code: `GCS_GET_${response.status}` });
      return true;
    },
    // Stores the picture unless the product already has one (ifGenerationMatch=0 never overwrites).
    async put(id, { bytes, mimeType, sourcePage, sourceImage }) {
      if (!validId(id) || !await store.ready()) return false;
      const boundary = `dermosense-${createHash('sha256').update(bytes).digest('hex').slice(0, 24)}`;
      const metadata = { name: objectName(id), contentType: mimeType, cacheControl: 'private, max-age=0', metadata: {
        sourcePage: String(sourcePage ?? '').slice(0, 1000), sourceImage: String(sourceImage ?? '').slice(0, 2000), sha256: createHash('sha256').update(bytes).digest('hex') } };
      const body = Buffer.concat([
        Buffer.from(`--${boundary}\r\nContent-Type: application/json; charset=UTF-8\r\n\r\n${JSON.stringify(metadata)}\r\n--${boundary}\r\nContent-Type: ${mimeType}\r\n\r\n`),
        bytes, Buffer.from(`\r\n--${boundary}--`)]);
      const response = await call(`${upload}/${encodeURIComponent(bucket)}/o?uploadType=multipart&ifGenerationMatch=0&fields=name`, {
        method: 'POST', headers: { 'Content-Type': `multipart/related; boundary=${boundary}` }, body });
      if (response.status === 412) return true; // Already has a picture: kept as it is.
      if (!response.ok) throw Object.assign(new Error('upload failed'), { code: `GCS_PUT_${response.status}` });
      listed?.add(String(id));
      return true;
    },
    async get(id) {
      if (!validId(id) || !await store.ready()) return null;
      const response = await call(`${api}/${encodeURIComponent(bucket)}/o/${encodeURIComponent(objectName(id))}?alt=media`);
      if (response.status === 404) return null;
      if (!response.ok) throw Object.assign(new Error('read failed'), { code: `GCS_READ_${response.status}` });
      const mimeType = response.headers.get('content-type');
      if (!['image/jpeg', 'image/png', 'image/webp'].includes(mimeType)) return null;
      return { bytes: Buffer.from(await response.arrayBuffer()), mimeType };
    },
  };
  return store;
}

export const defaultImageStore = createImageStore();
