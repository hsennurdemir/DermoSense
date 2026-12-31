import { randomUUID } from 'node:crypto';
import { AuthError } from './auth.js';
import { queryDatabase } from './db.js';
import { createPublicImageFetcher } from './public-image-fetch.js';
import { manufacturerHostsFor, imageMatchScore, searchOpenBeautyFacts } from './web-product-images.js';
import { ingredientsFromLabel } from './label-ingredients.js';
import { manufacturerProductTitle, compatibleIngredientVariant } from './product-image-metadata.js';
export { compatibleIngredientVariant } from './product-image-metadata.js';

const normalized = s => String(s).normalize('NFKC').toLocaleLowerCase('en-US').replace(/\s+/g,' ').trim();
function decode(s) {
 return s.replace(/&(?:amp|quot|apos|lt|gt|nbsp|bull|middot|#\d+|#x[\da-f]+);/gi, e=>{
  const names={'&amp;':'&','&quot;':'"','&apos;':"'",'&lt;':'<','&gt;':'>','&nbsp;':' ','&bull;':'•','&middot;':'·'};
  if(names[e.toLowerCase()])return names[e.toLowerCase()];
  const hex=/^&#x/i.test(e),n=parseInt(e.slice(hex?3:2,-1),hex?16:10);
  return n>0 && n<=0x10ffff?String.fromCodePoint(n):'';
 });
}
export function manufacturerText(html) {
 return decode(html.replace(/<(script|style|noscript|nav|footer|header|aside)\b[^>]*>[\s\S]*?<\/\1\s*>/gi,' ')
  .replace(/<br\s*\/?\s*>|<\/(?:p|div|li|section|button|h[1-6])\s*>/gi,'\n').replace(/<[^>]*>/g,' '))
  .replace(/[\t ]+/g,' ').replace(/\n[ ]+/g,'\n');
}
function parseList(raw) {
 const text=raw.replace(/[•·●]/g,',').replace(/\s+/g,' ').trim();
 return ingredientsFromLabel(`Ingredients: ${text}`);
}
export function extractManufacturerIngredients(html) {
 if(typeof html!=='string'||html.length>1048576)return null;
 // Only explicit ingredient properties on Product data, never descriptions or model text.
 const structured=[];
 function walk(node){
  if(Array.isArray(node)){node.forEach(walk);return;}
  if(!node||typeof node!=='object')return;
  if([].concat(node['@type']??[]).some(t=>/(?:^|\/)Product$/.test(t))){
   if(typeof node.ingredients==='string')structured.push(node.ingredients);
   for(const item of [].concat(node.additionalProperty??[]))if(/^(?:ingredients|inci|içindekiler)$/i.test(item?.name??'')&&typeof item.value==='string')structured.push(item.value);
  }
  if(node['@graph'])walk(node['@graph']);if(node.mainEntity)walk(node.mainEntity);
 }
 for(const script of html.matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script\s*>/gi)){
  if(!/type\s*=\s*["']application\/ld\+json["']/i.test(script[1]))continue;
  try{walk(JSON.parse(script[2]));}catch{}
 }
 const text=manufacturerText(html);
 // Full-list headings only: a highlight such as "active ingredients" is insufficient.
 const heading=/(?:T[ÜU]M\s+[ÜU]R[ÜU]N\s+[İI]ÇER[İI]KLER[İI]N[İI]\s+G[ÖO]R[ÜU]NT[ÜU]LE|(?:FULL|COMPLETE)\s+INGREDIENTS|(?:^|\n)\s*(?:INGREDIENTS(?:\s+LIST)?|INCI|[İI]Ç[İI]NDEK[İI]LER|COMPOSITION|INGR[ÉE]DIENTS)\s*[:：\n])/giu;
 for(const match of text.matchAll(heading)){
  const after=text.slice(match.index+match[0].length).replace(/^\s+/,'');
  const first=after.split('\n')[0].trim();
  // The complete list is one visible paragraph; a partial wrapped paragraph is not guessed.
  if(first.length<=20000&&!/[,;•·]\s*$/.test(first))structured.push(first);
 }
 const found=structured.map(raw=>({raw,ingredients:parseList(raw)})).filter(r=>r.ingredients.length>=2&&r.ingredients.length<=150);
 const distinct=new Map(found.map(r=>[JSON.stringify(r.ingredients.map(normalized)),r]));
 return distinct.size===1?[...distinct.values()][0]:null;
}
const locs=xml=>[...xml.matchAll(/<loc\b[^>]*>([\s\S]*?)<\/loc>/gi)].map(m=>decode(m[1].trim()));

export function createWebIngredients({query=queryDatabase,get=createPublicImageFetcher(),now=Date.now}={}) {
 const pending=new Map();
 function prune(){for(const [k,v] of pending)if(v.expires<=now())pending.delete(k);}
 function candidate(userId,brand,name,list,url,title,cached=false,checkedOn=null){
  prune();if(pending.size>=100)return {candidate:null,message:'İçerik araması yoğun. Biraz sonra tekrar dene.'};
  const token=randomUUID(),checkedAt=new Date(now()).toISOString();
  const c={token,ingredients:list.ingredients,raw:list.raw,sourceUrl:url,sourceProductName:title,checkedAt,cached,sourceCheckedOn:checkedOn,requiresConfirmation:true};
  pending.set(token,{...c,userId:String(userId),brand:normalized(brand),name:normalized(name),expires:now()+20*60000});
  return {candidate:c,message:cached?'Etiket okunamadı; içerikler üretici kaynaklı önceki katalog kaydından dolduruldu.':url.startsWith('https://world.openbeautyfacts.org/')?'Etiket okunamadı; içerikler internetten (Open Beauty Facts) bulunup dolduruldu.':'Etiket okunamadı; içerikler üreticinin sitesinden bulunup dolduruldu.'};
 }
 // Open product database, used when the manufacturer site has no full list. Only a close
 // brand + name + variant match is used, so another product's list is never filled in.
 async function openBeautyFacts(userId,brand,name){
  try{
   for(const c of await searchOpenBeautyFacts(get,brand,name,'ingredients')){
    if(c.score<0.75)continue;
    const list={raw:c.ingredients.replace(/\s+/g,' ').trim(),ingredients:parseList(c.ingredients)};
    if(list.ingredients.length>=2&&list.ingredients.length<=150)return candidate(userId,brand,name,list,`https://world.openbeautyfacts.org/product/${c.code}`,`${c.title} · Open Beauty Facts`);
   }
  }catch{}
  return null;
 }
 return {
  async search(userId,body){
   const {brand,name}=body??{};
   if(typeof brand!=='string'||typeof name!=='string'||!brand.trim()||!name.trim()||brand.length>100||name.length>160)throw new AuthError(400,'İnternette arama için önce marka ve tam ürün adını gir.');
   const hosts=manufacturerHostsFor(brand),allowed=new Set(hosts);
   const brandWords=brand.match(/[\p{L}\p{N}]+/gu)??[];
   const rankName=brandWords.length ? name.replace(new RegExp('^\\s*'+brandWords.join('[\\s.-]*')+'\\s*','iu'),'') : name;
   if(!hosts.length)return await openBeautyFacts(userId,brand,name)??{candidate:null,message:'İnternette bu ürünün içerik listesi bulunamadı. İçerikler tahmin edilmedi; listeyi ambalajdan yazabilirsin.'};
   const rows=await query(`SELECT id,name,brand,category,ingredient_source,ingredient_source_inci,CAST(ingredient_source_checked_on AS CHAR) AS checked_on FROM products
    WHERE is_active=1 AND data_label='REAL' AND catalogue_key NOT LIKE 'scan-%' AND LOWER(TRIM(brand))=LOWER(?) LIMIT 100`,[brand.trim()]);
   const exact=rows.filter(p=>normalized(p.name)===normalized(name)&&(!body.category||p.category===body.category));
   const eligible=url=>{try{const u=new URL(url);return u.href.length<=500&&u.protocol==='https:'&&allowed.has(u.hostname)&&!u.username&&!u.password&&!u.port;}catch{return false;}};
   const pages=exact.filter(p=>eligible(p.ingredient_source)).map(p=>({url:p.ingredient_source,exact:true,title:p.name}));
   if(!pages.length){
    try{
     const root=await get(`https://${hosts[0]}/sitemap.xml`,allowed);const xml=root.bytes.toString('utf8');let urls=locs(xml);
     if(/<sitemapindex\b/i.test(xml)){
      const children=await Promise.allSettled(urls.filter(eligible).filter(u=>!u.endsWith('.gz')).slice(0,2).map(u=>get(u,allowed)));
      urls=children.flatMap(r=>r.status==='fulfilled'?locs(r.value.bytes.toString('utf8')):[]);
     }
     pages.push(...urls.filter(eligible).map(url=>({url,score:imageMatchScore(rankName,decodeURIComponent(new URL(url).pathname))})).filter(p=>p.score>=0.8).sort((a,b)=>b.score-a.score).slice(0,2));
    }catch{}
   }
   const rejectedSources=new Set();
   for(const page of pages.slice(0,2)){
    try{
     const fetched=await get(page.url,allowed),html=fetched.bytes.toString('utf8');
     const title=manufacturerProductTitle(html);
     if(!title)continue;
     if(!page.exact&&imageMatchScore(rankName,`${title} ${decodeURIComponent(new URL(fetched.url??page.url).pathname)}`)<0.8)continue;
     if(!compatibleIngredientVariant(name,title)){rejectedSources.add(page.url);continue;}
     const list=extractManufacturerIngredients(html);
     if(list)return candidate(userId,brand,name,list,fetched.url??page.url,title||page.title||name);
    }catch{}
   }
   // Never silently substitute another variant or an AI/user submitted catalogue record.
   for(const p of exact){
    if(rejectedSources.has(p.ingredient_source)||!eligible(p.ingredient_source)||typeof p.ingredient_source_inci!=='string')continue;
    const ingredients=parseList(p.ingredient_source_inci);
    if(ingredients.length>=2)return candidate(userId,brand,name,{ingredients,raw:p.ingredient_source_inci},p.ingredient_source,p.name,true,p.checked_on);
   }
   return await openBeautyFacts(userId,brand,name)??{candidate:null,message:'İnternette bu ürünün tam içerik listesi bulunamadı. Başka ürünün içeriği kullanılmadı; listeyi ambalajdan yazabilirsin.'};
  },
  approved(userId,body){
   if(!body?.ingredientSourceToken)return null;
   prune();const c=pending.get(body.ingredientSourceToken);
   // The token ties the list to this user and this exact brand/name; the final product
   // confirmation covers checking it against the package.
   if(!c||c.userId!==String(userId)||c.brand!==normalized(body.brand)||c.name!==normalized(body.name))throw new AuthError(400,'İnternetten bulunan içerik listesinin süresi doldu veya ürün adı değişti. İçerikleri yeniden ara.');
   return c;
  },
 };
}
