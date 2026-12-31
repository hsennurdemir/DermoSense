import fs from 'node:fs';
import { randomUUID } from 'node:crypto';
import { AuthError } from './auth.js';
import { queryDatabase } from './db.js';
import { getProductImage, imageManifest } from './product-images.js';
import { extractImageCandidates, manufacturerProductTitle, compatibleIngredientVariant } from './product-image-metadata.js';
import { createPublicImageFetcher, imageMime } from './public-image-fetch.js';
import { defaultImageStore } from './image-store.js';
import { clearProductImage } from './image-quality.js';

const normal = value => String(value).normalize('NFKD').replace(/\p{M}/gu,'').toLowerCase().replace(/ı/g,'i').replace(/[^a-z0-9]+/g,' ').trim();
const brands = new Map([
 ['larocheposay',['www.laroche-posay.com.tr','www.laroche-posay.fr']],
 ['avene',['www.eau-thermale-avene.com.tr']], ['caudalie',['tr.caudalie.com']],
 ['cerave',['www.cerave.com.tr']], ['bioderma',['www.bioderma.com.tr','ask-naos.com.tr']],
 ['nivea',['www.nivea.com.tr']], ['maruderm',['www.maruderm.com']], ['creamco',['creamco.com.tr']],
]);
const cdnHosts = ['media-pierre-fabre.wedia-group.com','caudalie-europe.imgix.net','cdn.maruderm.com','assets.beiersdorf.com','naos.dam-broadcast.com','products.dm-static.com'];
const generic = new Set(['ml','gr','cream','creme','krem','kremi','nemlendirici','gel','jel','jeli','icin','cilt','ciltler','ciltlere','ve','the','with','yuz','temizleme','temizleyici','koruyucu','gunes','spf']);
export function imageMatchScore(name, candidate) {
 const tokens = [...new Set(normal(name).split(' ').filter(t => t.length >= 2 && !generic.has(t)))];
 if (!tokens.length) return 0;
 const haystack = normal(candidate).split(' ');
 return tokens.filter(t => haystack.includes(t)).length / tokens.length;
}
// Open Beauty Facts: open product database (no API key); used when the manufacturer has no match.
const obfHosts = new Set(['world.openbeautyfacts.org','images.openbeautyfacts.org','static.openbeautyfacts.org']);
const sizeWord = /^(?:\d+(?:[.,]\d+)?\s*(?:ml|gr?|oz)?|ml|gr?|oz)$/i;
export function openBeautyFactsQueries(brand, rankName) {
 const words = (rankName.match(/[\p{L}\p{N}+%-]+/gu) ?? []).filter(w => !sizeWord.test(w));
 // OBF full-text search requires every word, so long Turkish names are shortened step by step.
 // The middle words skip sub-brands ("Healthy Bright") that local packaging often drops.
 return [...new Set([words, words.slice(0,4), words.length > 4 ? words.slice(2,5) : [], words.slice(0,2)].filter(w => w.length).map(w => `${brand} ${w.join(' ')}`.slice(0,200)))];
}
const scoreTokens = s => [...new Set(normal(s).split(' ').filter(t => t.length >= 2 && !generic.has(t)))];
// Like imageMatchScore, but Turkish suffixes count (losyon ~ losyonu, krem ~ kremi).
function fuzzyScore(wanted, candidate) {
 const a = scoreTokens(wanted), b = scoreTokens(candidate);
 if(!a.length) return 0;
 // Form words in another language count as the same word (emulsion ~ emülsiyon, mask ~ maske).
 const form = t => forms.find(([,re]) => re.test(t))?.[0];
 return a.filter(t => b.some(u => u === t || (Math.min(t.length,u.length) >= 5 && (t.startsWith(u) || u.startsWith(t))) || (!!form(t) && form(t) === form(u)))).length / a.length;
}
const spfValues = s => [...String(s).matchAll(/spf\s*(\d+)/gi)].map(m => m[1]);
const sameSpf = (a, b) => { const x = spfValues(a), y = spfValues(b); return !x.length || !y.length || x.some(v => y.includes(v)); };
// Product form words. When both names state a form, they must share one: a mask is not a serum.
const forms = [
 ['mask',/^(?:mask|masks|maske|maskesi)$/], ['serum',/^(?:serum|serumu|ampoule|ampul)$/], ['lotion',/^(?:lotion|losyon|losyonu)$/],
 ['cream',/^(?:cream|creme|krem|kremi)$/], ['toner',/^(?:toner|tonik|tonigi)$/], ['gel',/^(?:gel|jel|jeli)$/],
 ['foam',/^(?:foam|kopuk|kopugu|mousse)$/], ['oil',/^(?:oil|yag|yagi)$/], ['emulsion',/^(?:emulsion|emulsiyon|emulsiyonu)$/],
 ['balm',/^(?:balm|balsam|balsami)$/], ['essence',/^(?:essence|esans)$/], ['mist',/^(?:mist|sprey|spray)$/],
 ['water',/^(?:micellar|misel)$/], ['stick',/^(?:stick)$/], ['patch',/^(?:patch|patches|ped|pad|pads)$/],
];
const formsOf = s => new Set(normal(s).split(' ').flatMap(w => forms.filter(([,re]) => re.test(w)).map(([f]) => f)));
export function sameProductForm(a, b) {
 const x = formsOf(a), y = formsOf(b);
 return !x.size || !y.size || [...x].some(f => y.has(f));
}
export function rankOpenBeautyFacts(brand, name, rankName, products) {
 const wantedBrand = normal(brand).replace(/ /g,'');
 return products.map(p => {
  const title = typeof p?.product_name === 'string' ? p.product_name.replace(/\s+/g,' ').trim().slice(0,200) : '';
  let image = null;
  try { const u = new URL(p.image_front_url); if(u.protocol==='https:' && obfHosts.has(u.hostname)) image = u.href; } catch {}
  const ingredients = [p?.ingredients_text_en, p?.ingredients_text, p?.ingredients_text_tr].find(t => typeof t === 'string' && t.trim().length >= 10 && t.length <= 20000) ?? null;
  const owner = normal(`${typeof p?.brands==='string'?p.brands:''} ${title}`).replace(/ /g,'');
  const code = typeof p?.code === 'string' && /^\d{6,14}$/.test(p.code) ? p.code : null;
  const bare = title.replace(new RegExp(`^\\s*${(brand.match(/[\p{L}\p{N}]+/gu) ?? []).join('[\\s.-]*')}[\\s.-]*`,'iu'),'');
  return { title, image, ingredients, code, score: fuzzyScore(rankName, title), reverse: fuzzyScore(bare, rankName), brandOk: !!wantedBrand && owner.includes(wantedBrand) };
 }).filter(c => c.title && (c.image || c.ingredients) && c.code && c.brandOk && c.score >= 0.5 && compatibleIngredientVariant(name, c.title) && sameSpf(name, c.title) && sameProductForm(name, c.title))
  .sort((a,b) => b.score-a.score || b.reverse-a.reverse);
}
const locations = xml => [...xml.matchAll(/<loc\b[^>]*>([\s\S]*?)<\/loc>/gi)].map(m => m[1].trim().replace(/&amp;/g,'&'));
export const manufacturerHostsFor = brand => brands.get(normal(brand).replace(/ /g, '')) ?? [];
export const productNameWithoutBrand = (brand, name) => {
 const brandWords = brand.match(/[\p{L}\p{N}]+/gu) ?? [];
 return (brandWords.length ? name.replace(new RegExp('^\\s*'+brandWords.join('[\\s.-]*')+'\\s*','iu'),'') : name).trim() || name;
};
// Ranked Open Beauty Facts records for one product. want = 'image' or 'ingredients'.
export async function searchOpenBeautyFacts(get, brand, name, want) {
 const rankName = productNameWithoutBrand(brand, name);
 const seen = new Set(), ranked = [];
 const usable = c => want === 'image' ? c.image : c.ingredients;
 for(const terms of openBeautyFactsQueries(brand.trim(), rankName)) {
  try {
   const params = new URLSearchParams({search_terms:terms,search_simple:'1',action:'process',json:'1',page_size:'20',fields:'code,product_name,brands,image_front_url,ingredients_text,ingredients_text_en,ingredients_text_tr'});
   const response = await get(`https://world.openbeautyfacts.org/cgi/search.pl?${params}`, obfHosts, 1024*1024);
   const products = JSON.parse(response.bytes.toString('utf8')).products;
   for(const c of rankOpenBeautyFacts(brand,name,rankName,Array.isArray(products)?products:[])) if(usable(c) && !seen.has(c.code)) { seen.add(c.code); ranked.push(c); }
  } catch { /* Unreachable or malformed search: try the shorter query, then give up. */ }
  if(ranked.some(c => c.score >= 0.8)) break;
 }
 return ranked.sort((a,b) => b.score-a.score || b.reverse-a.reverse);
}
export const openBeautyFactsHosts = obfHosts;

const serpHosts = new Set(['serpapi.com']);
const percentValues = s => [...String(s).matchAll(/%\s*(\d+(?:[.,]\d+)?)|(\d+(?:[.,]\d+)?)\s*%/g)].map(m => (m[1] ?? m[2]).replace(',','.'));
const samePercent = (a, b) => { const x = percentValues(a), y = percentValues(b); return !x.length || !y.length || x.some(v => y.includes(v)); };
// Pictures from Google results may live on any public website; the fetcher still refuses
// private, loopback and metadata addresses and anything that is not a real image.
const anyPublicHost = { has: () => true };
// User posts and second-hand listings often show used, opened or mislabelled products.
const userContentHosts = /(?:^|\.)(?:instagram\.com|facebook\.com|pinterest\.[a-z.]+|tiktok\.com|youtube\.com|x\.com|twitter\.com|reddit\.com|gardrops\.com|dolap\.com|letgo\.com|sahibinden\.com|kizlarsoruyor\.com|eksisozluk\.com|lookaside\.[a-z.]+|farmalog\.info|ilac101\.com|medicabazaar\.com|saglikdergisi\.com\.tr)$/;
const userContentSources = /instagram|facebook|pinterest|tiktok|youtube|reddit|gardrops|dolap|letgo|sahibinden|kizlarsoruyor|eksi/;
export function rankGoogleImages(brand, name, rankName, results) {
 const wantedBrand = normal(brand).replace(/ /g,'');
 // The product line ("Excipial") identifies the product when shops leave the maker's name out.
 const line = scoreTokens(rankName)[0];
 const lineOk = !!line && line.length >= 5 && !/^\d+$/.test(line) && !formsOf(line).size;
 const host = value => { try { return new URL(value).hostname; } catch { return ''; } };
 const https = value => { try { const u = new URL(value); if(u.protocol==='http:') u.protocol='https:'; return u.protocol==='https:' && !u.username && !u.password && !u.port ? u.href : null; } catch { return null; } };
 return results.map((r, position) => {
  const title = typeof r?.title === 'string' ? r.title.replace(/\s+/g,' ').trim().slice(0,200) : '';
  const source = typeof r?.source==='string' ? r.source : '';
  const owner = normal(`${title} ${source}`).replace(/ /g,'');
  const words = normal(title).split(' ');
  const w = Number(r?.original_width) || 0, h = Number(r?.original_height) || 0;
  // A shop may reuse another product's picture; a named image file must still point to this product.
  const file = (() => { try { return normal(decodeURIComponent(new URL(r?.original).pathname.split('/').pop().replace(/\.[a-z0-9]+$/i,''))); } catch { return ''; } })();
  const fileWords = file.split(' ').filter(x => /^[a-z]{4,}$/.test(x));
  const fileOk = fileWords.length < 2 || (!!wantedBrand && file.replace(/ /g,'').includes(wantedBrand)) || (lineOk ? fileWords.includes(line) : fuzzyScore(rankName, file) >= 0.5);
  const placeholder = /no[-_]?image|placeholder|default[-_]?(?:image|img)|resim[-_]?yok/i.test(String(r?.original ?? ''));
  const userContent = userContentSources.test(normal(source).replace(/ /g,'')) || [r?.link, r?.original].some(u => userContentHosts.test(host(u)));
  return { title, page: https(r?.link), original: https(r?.original), thumbnail: https(r?.thumbnail), score: fuzzyScore(rankName, title), position,
   brandOk: (!!wantedBrand && owner.includes(wantedBrand)) || (lineOk && words.includes(line)), userContent, placeholder, fileOk, small: (w > 0 && w < 300) || (h > 0 && h < 300) };
 }).filter(c => c.title && (c.original || c.thumbnail) && c.original && c.brandOk && !c.userContent && !c.placeholder && c.fileOk && !c.small && c.score >= 0.8 && compatibleIngredientVariant(name, c.title) && sameSpf(name, c.title) && samePercent(name, c.title) && sameProductForm(name, c.title))
  .sort((a,b) => b.score-a.score || a.position-b.position);
}

export function createWebProductImages({ query = queryDatabase, get = createPublicImageFetcher(), now = Date.now, store = defaultImageStore, isEnabled = () => store.ready(), env = process.env } = {}) {
 const pending = new Map();
 function prune() { for (const [key,value] of pending) if(value.expires <= now()) pending.delete(key); }
 function remember(userId, brand, name, { bytes, mimeType, sourcePage, sourceImage, sourceTitle }) {
   prune(); if(pending.size >= 80) throw new AuthError(429,'Görsel araması yoğun. Biraz sonra tekrar dene.');
   const token = randomUUID();
   pending.set(token, { userId:String(userId),brand:normal(brand),name:normal(name),bytes,mimeType,sourcePage,sourceImage,expires:now()+600000 });
   return { token, previewBase64:bytes.toString('base64'),mimeType,sourcePage,sourceTitle };
 }
 const found = (bytes, mimeType, sourcePage, sourceImage, sourceTitle) => ({ bytes, mimeType, sourcePage, sourceImage, sourceTitle });
 async function openBeautyFacts(brand, name) {
  for(const c of (await searchOpenBeautyFacts(get, brand, name, 'image')).slice(0,2)) {
   try {
    const fetched = await get(c.image, obfHosts); const mime = imageMime(fetched.bytes);
    if(mime && clearProductImage(fetched.bytes)) return found(fetched.bytes,mime,`https://world.openbeautyfacts.org/product/${c.code}`,fetched.url,`${c.title} · Open Beauty Facts`);
   } catch { /* A failed picture is skipped, never replaced by an unrelated one. */ }
  }
  return null;
 }
 // Google Images through SerpApi (key in SERPAPI_KEY). Results come from any website, so each one
 // must name the brand and match the product name, variant, form and SPF before its picture is used.
 async function googleImages(brand, name) {
  const key = env.SERPAPI_KEY;
  if(typeof key!=='string' || !/^[A-Za-z0-9]{20,128}$/.test(key)) return null;
  const rankName = productNameWithoutBrand(brand, name);
  let results = [];
  try {
   const params = new URLSearchParams({engine:'google_images',q:`${brand.trim()} ${rankName}`.slice(0,200),hl:'tr',gl:'tr',api_key:key});
   const response = await get(`https://serpapi.com/search.json?${params}`, serpHosts, 2*1024*1024, 0, 25000);
   results = JSON.parse(response.bytes.toString('utf8')).images_results ?? [];
  } catch { return null; }
  const ranked = rankGoogleImages(brand, name, rankName, Array.isArray(results) ? results : []);
  for(const c of ranked.slice(0,4)) {
   for(const url of [c.original].filter(Boolean)) {
    try {
     const fetched = await get(url, anyPublicHost); const mime = imageMime(fetched.bytes);
     if(mime && clearProductImage(fetched.bytes)) return found(fetched.bytes,mime,c.page ?? url,fetched.url,`${c.title} · Google Görseller`);
    } catch { /* Never use a low-resolution search thumbnail when the original cannot be fetched. */ }
   }
  }
  return null;
 }
 const notFound = {candidate:null,message:'Bu ürün için yeterince net bir internet görseli bulunamadı. Ürünü görselsiz kaydedebilir veya kendi fotoğrafını önizleyebilirsin.'};
 const api = {
  enabled: () => isEnabled(),
  async search(userId, {brand,name,sourcePage} = {}) {
   if(!await isEnabled()) return {candidate:null,message:'İnternet görselleri şu anda kullanılamıyor. Ürün görselsiz kaydedilecek.'};
   if(typeof brand!=='string'||typeof name!=='string'||!brand.trim()||!name.trim()||brand.length>100||name.length>160) throw new AuthError(400,'Önce marka ve ürün adını kontrol et.');
   const picture = await api.find(brand, name, sourcePage);
   return picture ? {candidate:remember(userId,brand,name,picture),message:'İnternetten bulundu; ürünle birlikte kaydedilecek.'} : notFound;
  },
  // Finds a picture without a user token: used when a product is saved automatically.
  async find(brand, name, sourcePage) {
   if(typeof brand!=='string'||typeof name!=='string'||!brand.trim()||!name.trim()||brand.length>100||name.length>160) return null;
   const rankName = productNameWithoutBrand(brand, name);
   const hosts = brands.get(normal(brand).replace(/ /g,''));
   if(!hosts) return (await googleImages(brand,name)) ?? openBeautyFacts(brand,name);
   const allowed = new Set([...hosts,...cdnHosts]);
   // Reuse already downloaded manufacturer packshots where identity matches well.
   const rows = await query("SELECT catalogue_key,name,ingredient_source FROM products WHERE is_active=1 AND data_label='REAL' AND LOWER(TRIM(brand))=LOWER(?) LIMIT 100",[brand.trim()]);
   const scored = rows.map(p=>({...p,score:imageMatchScore(rankName,p.name)})).filter(p=>p.score>=0.8 && compatibleIngredientVariant(name,p.name) && sameProductForm(name,p.name)).sort((a,b)=>b.score-a.score);
   const manifest = JSON.parse(fs.readFileSync(imageManifest,'utf8')).images ?? {};
   for(const p of scored) {
    const image = getProductImage(p.catalogue_key), record = manifest[p.catalogue_key];
    if(image && record) {
     const bytes=fs.readFileSync(image.filePath), mime=imageMime(bytes);
     if(mime && bytes.length<=1048576) return found(bytes,mime,record.sourcePage,record.imageUrl,p.name);
    }
   }
   let suppliedPage = null;
   try { const u = new URL(sourcePage); if(u.protocol==='https:' && hosts.includes(u.hostname) && !u.username && !u.password && !u.port && u.href.length<=500) suppliedPage=u.href; } catch {}
   const pages = [...new Set([...(suppliedPage ? [suppliedPage] : []), ...scored.map(p=>p.ingredient_source).filter(url=> {try{return allowed.has(new URL(url).hostname);}catch{return false;}})])];
   // Manufacturer sitemaps are used directly; no extra search API key is required.
   if(pages.length<2) {
    try {
     const root = await get(`https://${hosts[0]}/sitemap.xml`,allowed);
     const xml=root.bytes.toString('utf8');
     let urls=locations(xml);
     if(/<sitemapindex\b/i.test(xml)) {
      const childUrls=urls.filter(u=>{try{return hosts.includes(new URL(u).hostname)&&!u.endsWith('.gz');}catch{return false;}}).slice(0,2);
      const children=await Promise.allSettled(childUrls.map(u=>get(u,allowed)));
      urls=children.flatMap(r=>r.status==='fulfilled'?locations(r.value.bytes.toString('utf8')):[]);
     }
     pages.push(...urls.filter(u=>{try{return hosts.includes(new URL(u).hostname)&&imageMatchScore(rankName,decodeURIComponent(new URL(u).pathname))>=0.8;}catch{return false;}}).sort((a,b)=>imageMatchScore(name,b)-imageMatchScore(name,a)).slice(0,3));
    } catch { /* Missing sitemap or blocked manufacturer is a normal no-image outcome. */ }
   }
   for(const page of [...new Set(pages)].slice(0,2)) {
    try {
     const response=await get(page,allowed);
     const html=response.bytes.toString('utf8');
     const title=manufacturerProductTitle(html);
     if(!title || !compatibleIngredientVariant(name,title) || !sameProductForm(name,title) || imageMatchScore(rankName,`${title} ${decodeURIComponent(new URL(page).pathname)}`)<0.8) continue;
     for(const url of extractImageCandidates(html,page).slice(0,2)) {
      try {
       const fetched=await get(url,allowed); const mime=imageMime(fetched.bytes);
       if(!mime || !clearProductImage(fetched.bytes)) continue;
       return found(fetched.bytes,mime,page,fetched.url,title.slice(0,200));
      } catch { /* Do not replace a failed product picture with a generic logo. */ }
     }
    } catch { /* Try at most one more bounded candidate. */ }
   }
   return (await googleImages(brand,name)) ?? openBeautyFacts(brand,name);
  },
  approved(userId,body) {
   if(body.imageToken === undefined || body.imageToken === null) return null;
   prune(); const value = pending.get(body.imageToken);
   if(!value || value.userId!==String(userId)||value.brand!==normal(body.brand)||value.name!==normal(body.name)||body.imageConfirmed!==true) throw new AuthError(400,'Görsel onayı geçersiz veya süresi dolmuş. Ürün adı değiştiyse görseli yeniden ara.');
   return value;
  },
  // Keeps an existing picture. Called after the product is committed; a failed picture
  // never undoes or blocks saving the product itself.
  async persist(productId,asset) {
   if(!asset || !await isEnabled()) return false;
   try { return await store.put(String(productId), asset); }
   catch (error) { console.warn('Ürün görseli kaydedilemedi:', error.code ?? 'IMAGE_SAVE_FAILED'); return false; }
  },
  async hasPicture(productId) {
   if(!await isEnabled()) return false;
   return store.has(String(productId));
  },
  ids: () => store.ids(),
  async read(productId) {
   if(!await isEnabled()) return null;
   const rows=await query(`SELECT id FROM products WHERE id=? AND is_active=1 AND data_label='REAL'`,[productId]);
   if(!rows.length) return null;
   const asset=await store.get(String(productId));
   return asset ? { image_bytes: asset.bytes, mime_type: asset.mimeType } : null;
  },
 };
 return api;
}
