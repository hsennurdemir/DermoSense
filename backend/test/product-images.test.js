import test from 'node:test';
import assert from 'node:assert/strict';
import { extractImageCandidates, linkedNaosPage } from '../scripts/sync-product-images.mjs';
import { getProductImage } from '../src/product-images.js';

test('Product schema image takes priority over social media metadata', () => {
  const html = `<meta property="og:image" content="https://cdn.example.org/social.jpg">
    <script type="application/ld+json">{"@type":"Product","image":{"url":"/product.png"}}</script>`;
  assert.deepEqual(extractImageCandidates(html, 'https://example.org/product'),
    ['https://example.org/product.png', 'https://cdn.example.org/social.jpg']);
});

test('JSON-LD graph and image arrays are supported', () => {
  const html = `<script type='application/ld+json'>{"@graph":[{"@type":"WebSite"},{"@type":["Product"],"image":["https://cdn.example.org/a.jpg",{"contentUrl":"https://cdn.example.org/b.png"}]}]}</script>`;
  assert.deepEqual(extractImageCandidates(html, 'https://example.org/product'),
    ['https://cdn.example.org/a.jpg', 'https://cdn.example.org/b.png']);
});

test('Malformed JSON falls back to OG; attribute order and HTML entities work', () => {
  const html = `<script type="application/ld+json">broken</script>
    <meta content='//cdn.example.org/photo.jpg?a=1&amp;b=2' property='og:image'>`;
  assert.deepEqual(extractImageCandidates(html, 'https://example.org/product'),
    ['https://cdn.example.org/photo.jpg?a=1&b=2']);
});

test('Logos, placeholders and non-HTTPS image candidates are excluded', () => {
  const html = `<script type="application/ld+json">{"@type":"Product","image":["https://example.org/logo.png","javascript:alert(1)","http://example.org/a.jpg","https://cdn.example.org/a.jpg"]}</script>`;
  assert.deepEqual(extractImageCandidates(html, 'https://example.org/product'), ['https://cdn.example.org/a.jpg']);
});

test('Unknown and path traversal keys do not expose local files', () => {
  assert.equal(getProductImage('../../.env'), null);
  assert.equal(getProductImage('real-unknown-product'), null);
});

test('Manufacturer lazy product images are extracted without unrelated icons', () => {
  const html = `<img class="product-image" data-src="/photo.png"><img class="footer-logo" src="/footer.png">`;
  assert.deepEqual(extractImageCandidates(html, 'https://example.org/product'), ['https://example.org/photo.png']);
});

test('Bioderma packshots are recognized even with an empty alt and no image class', () => {
  const html = '<img loading="lazy" src="/sites/tr/files/styles/product_packshot_slider/public/product.png?itok=abc" alt="">';
  assert.deepEqual(extractImageCandidates(html, 'https://www.bioderma.com.tr/urunlerimiz/sebium/foaming-gel'),
    ['https://www.bioderma.com.tr/sites/tr/files/styles/product_packshot_slider/public/product.png?itok=abc']);
});

test('Only manufacturer-linked NAOS product pages are eligible as fallback', () => {
  assert.equal(linkedNaosPage('<a href="https://ask-naos.com.tr/product/sebium-foaming-gel">Details</a>'), 'https://ask-naos.com.tr/product/sebium-foaming-gel');
  assert.equal(linkedNaosPage('<a href="https://unrelated.example/product/foo">Details</a>'), null);
});
