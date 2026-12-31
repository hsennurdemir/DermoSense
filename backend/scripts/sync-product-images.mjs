import fs from 'node:fs/promises';
import path from 'node:path';
import { pathToFileURL } from 'node:url';
import { createHash } from 'node:crypto';
import { imageDirectory, imageManifest } from '../src/product-images.js';
import { queryDatabase, closeDatabase } from '../src/db.js';

const officialHosts = new Set(['www.maruderm.com', 'tr.caudalie.com', 'www.cerave.com.tr',
  'www.nivea.com.tr', 'www.laroche-posay.com.tr', 'www.eau-thermale-avene.com.tr',
  'www.bioderma.com.tr', 'creamco.com.tr', 'www.aveneusa.com', 'www.laroche-posay.fr', 'www.bioderma.sa']);
const lastRequest = new Map();
const pause = milliseconds => new Promise(resolve => setTimeout(resolve, milliseconds));

import { extractImageCandidates, linkedNaosPage } from '../src/product-image-metadata.js';
export { extractImageCandidates, linkedNaosPage };

async function fetchPublic(url) {
  // Never follow redirects to local addresses. URLs originate in fixed catalogue pages.
  let target = new URL(url);
  for (let hops = 0; hops < 5; hops++) {
    if (target.protocol !== 'https:' || target.username || target.password || target.port ||
        !/^[a-z0-9.-]+\.[a-z]{2,}$/i.test(target.hostname) ||
        /(?:^|\.)(?:localhost|local|internal|test|invalid)$/i.test(target.hostname)) {
      throw new Error('Görsel bağlantısı geçersiz.');
    }
    const wait = 1500 - (Date.now() - (lastRequest.get(target.hostname) ?? 0));
    if (wait > 0) await pause(wait);
    lastRequest.set(target.hostname, Date.now());
    const response = await fetch(target, { redirect: 'manual', signal: AbortSignal.timeout(20000),
      headers: { 'User-Agent': 'DermoSense-University-Prototype/1.0', Accept: 'text/html,image/webp,image/png,image/jpeg' } });
    if ([301, 302, 303, 307, 308].includes(response.status)) {
      const next = response.headers.get('location');
      await response.body?.cancel();
      if (!next) throw new Error('Boş yönlendirme.');
      target = new URL(next, target);
      continue;
    }
    if (!response.ok) {
      await response.body?.cancel();
      throw new Error(`HTTP ${response.status}`);
    }
    return response;
  }
  throw new Error('Çok fazla yönlendirme.');
}

async function readLimited(response, limit) {
  const chunks = []; let size = 0;
  for await (const chunk of response.body) {
    size += chunk.length;
    if (size > limit) { throw new Error('Dosya çok büyük.'); }
    chunks.push(chunk);
  }
  return Buffer.concat(chunks);
}

function imageExtension(bytes) {
  if (bytes.subarray(0, 3).equals(Buffer.from([0xff, 0xd8, 0xff]))) return 'jpg';
  if (bytes.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]))) return 'png';
  if (bytes.toString('ascii', 0, 4) === 'RIFF' && bytes.toString('ascii', 8, 12) === 'WEBP') return 'webp';
  // AVIF support varies across test devices; prefer JPEG/PNG/WebP for this prototype.
  throw new Error('Desteklenmeyen görsel; JPEG, PNG veya WebP gerekli.');
}

export async function syncImages() {
  await fs.mkdir(imageDirectory, { recursive: true });
  let manifest;
  try { manifest = JSON.parse(await fs.readFile(imageManifest, 'utf8')); }
  catch { manifest = { version: 1, images: {} }; }
  const overrides = JSON.parse(await fs.readFile(new URL('../catalogue/product_image_overrides.json', import.meta.url), 'utf8'));
  const sourceDirectory = path.join(imageDirectory, 'source-pages');
  await fs.mkdir(sourceDirectory, { recursive: true });
  let products;
  try {
    products = await queryDatabase(`SELECT p.catalogue_key, p.name, p.brand,
      p.ingredient_source AS source_url FROM products p
      WHERE p.data_label='REAL' AND p.is_active=1
      AND p.category IN ('cleanser','moisturizer','sunscreen')
      AND EXISTS (SELECT 1 FROM product_skin_types s WHERE s.product_id=p.id)
      ORDER BY p.brand, p.name`);
  } finally { await closeDatabase(); }
  const records = new Map(products.map(record => [record.catalogue_key, record]));
  const failures = []; let completed = 0;
  // Sequential fetching avoids sending dozens of requests to a manufacturer at once.
  for (const [key, record] of records) {
    if (!/^[a-z0-9-]{1,64}$/.test(key)) continue;
    let allowedSource = false;
    try { allowedSource = officialHosts.has(new URL(record.source_url).hostname); } catch { /* Missing source. */ }
    if (!allowedSource) {
      failures.push({ catalogueKey: key, name: record.name, reason: 'Onaylı üretici sayfası eksik.' });
      continue;
    }
    const existing = manifest.images[key];
    if (existing && await fs.stat(path.join(imageDirectory, existing.fileName)).then(s => s.isFile()).catch(() => false)) {
      completed++; continue;
    }
    try {
      console.log(`ARA ${record.brand} — ${record.name}`);
      const override = overrides[key];
      let sourcePage = record.source_url;
      let candidates;
      if (override?.imageUrl) {
        sourcePage = override.sourcePage;
        candidates = [override, ...(override.alternatives ?? [])];
      } else {
        const html = (await readLimited(await fetchPublic(record.source_url), 5 * 1024 * 1024)).toString('utf8');
        if (record.source_url.includes('bioderma.')) await fs.writeFile(path.join(sourceDirectory, `${key}.html`), html);
        candidates = extractImageCandidates(html, record.source_url);
        if (candidates.length === 0) {
          await fs.writeFile(path.join(sourceDirectory, `${key}.html`), html);
          if (record.source_url.includes('bioderma.')) {
            const linked = linkedNaosPage(html);
            if (linked) {
              sourcePage = linked;
              const naosHtml = (await readLimited(await fetchPublic(linked), 5 * 1024 * 1024)).toString('utf8');
              candidates = extractImageCandidates(naosHtml, linked);
              if (!candidates.length) await fs.writeFile(path.join(sourceDirectory, `${key}-naos.html`), naosHtml);
            }
          }
        }
      }
      let saved = false;
      let lastImageError = 'Üretici sayfasında fotoğraf bağlantısı bulunamadı.';
      for (const candidate of candidates) {
        const imageUrl = typeof candidate === 'string' ? candidate : candidate.imageUrl;
        const candidateSource = typeof candidate === 'string' ? sourcePage : candidate.sourcePage;
        try {
          const response = await fetchPublic(imageUrl);
          if (!(response.headers.get('content-type') ?? '').startsWith('image/')) {
            lastImageError = 'Fotoğraf bağlantısı bir görsel dosyası döndürmedi.';
            await response.body?.cancel(); continue;
          }
          const bytes = await readLimited(response, 8 * 1024 * 1024);
          const ext = imageExtension(bytes);
          const fileName = `${key}.${ext}`;
          await fs.writeFile(path.join(imageDirectory, fileName), bytes);
          manifest.images[key] = { fileName, sourcePage: candidateSource, imageUrl,
            ...(override?.sourceNote ? { sourceNote: override.sourceNote } : {}),
            checkedOn: new Date().toISOString().slice(0,10), sha256: createHash('sha256').update(bytes).digest('hex') };
          saved = true; completed++;
          console.log(`OK ${record.brand} — ${record.name}`);
          break;
        } catch (error) { lastImageError = error.cause?.code ?? error.message; }
      }
      if (!saved) throw new Error(lastImageError);
    } catch (error) {
      failures.push({ catalogueKey: key, name: record.name, sourcePage: record.source_url, reason: error.cause?.code ?? error.message });
      console.log(`EKSİK ${record.brand} — ${record.name}`);
    }
    const temporary = `${imageManifest}.tmp`;
    await fs.writeFile(temporary, JSON.stringify(manifest, null, 2) + '\n');
    await fs.rename(temporary, imageManifest);
  }
  await fs.writeFile(path.join(imageDirectory, 'missing-images.json'), JSON.stringify(failures, null, 2) + '\n');
  console.log(`Fotoğraf hazır: ${completed}/${records.size}. Eksik: ${failures.length}.`);
  console.log('Eksik fotoğraflar .local/product-images/missing-images.json dosyasında listelendi.');
}

if (process.argv[1] && import.meta.url === pathToFileURL(path.resolve(process.argv[1])).href) {
  await syncImages();
}
