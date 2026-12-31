function attributes(tag) {
  const result = {};
  for (const pair of tag.matchAll(/([\w:-]+)\s*=\s*(["'])([\s\S]*?)\2/g)) result[pair[1].toLowerCase()] = decode(pair[3]);
  return result;
}

export function linkedNaosPage(html) {
  for (const tag of html.matchAll(/<a\b[^>]*>/gi)) {
    try {
      const url = new URL(attributes(tag[0]).href);
      if (url.protocol === 'https:' && ['ask-naos.com.tr', 'ask-naos.com'].includes(url.hostname) && url.pathname.startsWith('/product/')) return url.href;
    } catch { /* Only explicit manufacturer-linked product pages qualify. */ }
  }
  return null;
}

function decode(value) {
  return value.replace(/&(?:amp|quot|apos|lt|gt|#\d+|#x[0-9a-f]+);/gi, entity => {
    const names = { '&amp;': '&', '&quot;': '"', '&apos;': "'", '&lt;': '<', '&gt;': '>' };
    if (names[entity.toLowerCase()]) return names[entity.toLowerCase()];
    const hex = entity.toLowerCase().startsWith('&#x');
    const code = parseInt(entity.slice(hex ? 3 : 2, -1), hex ? 16 : 10);
    return code >= 0 && code <= 0x10ffff ? String.fromCodePoint(code) : '';
  });
}

function imageStrings(value) {
  if (typeof value === 'string') return [value];
  if (Array.isArray(value)) return value.flatMap(imageStrings);
  if (value && typeof value === 'object') return imageStrings(value.contentUrl ?? value.url ?? []);
  return [];
}

export function extractImageCandidates(html, pageUrl) {
  const candidates = [];
  const walk = (node) => {
    if (Array.isArray(node)) return node.forEach(walk);
    if (!node || typeof node !== 'object') return;
    const types = [].concat(node['@type'] ?? []);
    if (types.some(type => /(?:^|\/)Product$/.test(type))) {
      candidates.push(...imageStrings(node.image));
      return; // Related recommendations must not replace this product's image.
    }
    if (node['@graph']) walk(node['@graph']);
    if (node.mainEntity) walk(node.mainEntity);
  };
  for (const script of html.matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script\s*>/gi)) {
    if (!/type\s*=\s*["']application\/ld\+json["']/i.test(script[1])) continue;
    try { walk(JSON.parse(script[2])); } catch { /* A malformed block is not executed. */ }
  }
  // Open Graph is the manufacturer's main image for this exact product page.
  for (const meta of html.matchAll(/<meta\b[^>]*>/gi)) {
    const attrs = {};
    for (const pair of meta[0].matchAll(/([\w:-]+)\s*=\s*(["'])([\s\S]*?)\2/g)) {
      attrs[pair[1].toLowerCase()] = decode(pair[3]);
    }
    if (['og:image', 'og:image:secure_url'].includes((attrs.property ?? attrs.name ?? '').toLowerCase()) && attrs.content) {
      candidates.push(attrs.content);
    }
  }
  // Some manufacturer galleries expose photos only as lazy-loaded product images.
  for (const tag of html.matchAll(/<img\b[^>]*>/gi)) {
    const attrs = attributes(tag[0]);
    if (!/(?:product[-_ ]?(?:image|img|visual|photo)|packshot)/i.test(`${attrs.class ?? ''} ${attrs.id ?? ''} ${attrs['data-src'] ?? ''} ${attrs.src ?? ''}`)) continue;
    for (const key of ['data-src', 'data-original', 'data-lazy-src', 'src']) {
      if (attrs[key]) candidates.push(attrs[key]);
    }
  }
  return [...new Set(candidates.map(candidate => {
    try {
      const url = new URL(decode(candidate), pageUrl);
      if (url.protocol !== 'https:' || /(?:logo|favicon|placeholder|no[-_]image)/i.test(url.pathname)) return null;
      return url.href;
    } catch { return null; }
  }).filter(Boolean))];
}


// Product metadata identifies the current variant; SEO titles may describe an older formula.
export function manufacturerProductTitle(html) {
  const names = new Set();
  const walk = node => {
    if (Array.isArray(node)) return node.forEach(walk);
    if (!node || typeof node !== 'object') return;
    if ([].concat(node['@type'] ?? []).some(t => /(?:^|\/)Product$/.test(t))) {
      if (typeof node.name === 'string' && node.name.trim()) names.add(decode(node.name).replace(/\s+/g,' ').trim());
      return;
    }
    if (node['@graph']) walk(node['@graph']);
    if (node.mainEntity) walk(node.mainEntity);
  };
  for (const m of html.matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script\s*>/gi)) {
    if (!/type\s*=\s*["']application\/ld\+json["']/i.test(m[1])) continue;
    try { walk(JSON.parse(m[2])); } catch {}
  }
  if (names.size === 1) return [...names][0];
  if (names.size > 1) return ''; // An ambiguous multi-product page is not a product match.
  return decode((html.match(/<h1\b[^>]*>([\s\S]*?)<\/h1>/i)?.[1] ?? html.match(/<title\b[^>]*>([\s\S]*?)<\/title>/i)?.[1] ?? '').replace(/<[^>]*>/g,' ').replace(/\s+/g,' ').trim());
}

export function compatibleIngredientVariant(requested, title) {
  const codes = s => [...String(s).toLowerCase().matchAll(/\b(?:b5|spf\s*\d+)(?:\s*\+)?/g)].map(m => m[0].replace(/\s/g,''));
  const wanted = codes(requested), found = codes(title);
  return wanted.every(code => !found.some(other => other.replace(/\+$/,'') === code.replace(/\+$/,'') && other !== code));
}
