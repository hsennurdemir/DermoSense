import test from 'node:test';
import assert from 'node:assert/strict';
import {extractManufacturerIngredients,createWebIngredients,compatibleIngredientVariant} from '../src/web-ingredients.js';
import {createProductScanService} from '../src/product-scan.js';
const brand='La Roche Posay',name='Cicaplast Baume B5+';
const url='https://www.laroche-posay.com.tr/cicaplast-baume-b5';
const html='<h1>Cicaplast Baume B5+</h1><h2>Ingredients</h2><p>Aqua • Glycerin • Panthenol</p><h2>Usage</h2><p>Apply daily</p>';
const row={id:1,brand,name,category:'moisturizer',ingredient_source:url,ingredient_source_inci:'Aqua, Glycerin, Panthenol',checked_on:'2026-12-01'};
const get=async u=>({url:u,bytes:Buffer.from(html)});
test('website extracts explicit full INCI and rejects active highlights or conflicting product lists',()=>{
 assert.deepEqual(extractManufacturerIngredients(html).ingredients,['Aqua','Glycerin','Panthenol']);
 assert.equal(extractManufacturerIngredients('<h2>Active ingredients</h2><p>Vitamin B5, Madecassoside</p>'),null);
 assert.equal(extractManufacturerIngredients('<h2>Ingredients</h2><p>Aqua, Glycerin,</p><h2>Usage</h2>'),null);
 const graph={'@graph':[{'@type':'Product',ingredients:'Aqua, Glycerin'},{'@type':'Product',ingredients:'Aqua, Alcohol'}]};
 assert.equal(extractManufacturerIngredients(`<script type="application/ld+json">${JSON.stringify(graph)}</script>`),null);
});
test('B5/SPF plus variants are not silently substituted',()=>{
 assert.equal(compatibleIngredientVariant('Baume B5','Baume B5+'),false);
 assert.equal(compatibleIngredientVariant('Baume B5+','Baume B5'),false);
 assert.equal(compatibleIngredientVariant('SPF50+','SPF50'),false);
 assert.equal(compatibleIngredientVariant(name,name),true);
 assert.equal(compatibleIngredientVariant('Baume B5+', 'Baume B5 +'),true);
 assert.equal(compatibleIngredientVariant('SPF50+', 'SPF 50 +'),true);
});
test('fresh manufacturer list has URL and is bound to its owner and identity',async()=>{
 const s=createWebIngredients({query:async()=>[row],get});
 const r=await s.search('1',{brand,name});
 assert.equal(r.candidate.sourceUrl,url);assert.equal(r.candidate.cached,false);assert.equal(r.candidate.requiresConfirmation,true);
 const body={brand,name,ingredientSourceToken:r.candidate.token};
 assert.ok(s.approved('1',body));
 assert.throws(()=>s.approved('2',body),e=>e.status===400);
 assert.throws(()=>s.approved('1',{...body,name:'Other'}),e=>e.status===400);
 assert.throws(()=>s.approved('1',{...body,ingredientSourceToken:'expired'}),e=>e.status===400);
});
test('unavailable website uses only exact previously manufacturer-sourced catalogue row and labels it cached',async()=>{
 const s=createWebIngredients({query:async sql=>{assert.match(sql,/catalogue_key NOT LIKE 'scan-%'/);return[row];},get:async()=>{throw new Error('offline');}});
 const r=await s.search('1',{brand,name});assert.equal(r.candidate.cached,true);assert.equal(r.candidate.sourceCheckedOn,'2026-12-01');
 assert.equal((await s.search('1',{brand,name:'Different Variant'})).candidate,null);
});
test('fallback never fetches arbitrary URLs supplied in catalogue data',async()=>{
 const fetched=[];
 const s=createWebIngredients({query:async()=>[{...row,ingredient_source:'http://169.254.169.254/private'}],get:async u=>{fetched.push(u);throw new Error('no results');}});
 assert.equal((await s.search('1',{brand,name})).candidate,null);
 assert.ok(fetched.length&&fetched.every(u=>u.startsWith('https://www.laroche-posay.com.tr/')||u.startsWith('https://world.openbeautyfacts.org/cgi/search.pl?')));
});
test('empty OCR triggers web lookup while valid OCR never gets overwritten',async()=>{
 let searches=0;
 const web={search:async()=>{searches++;return {candidate:{token:'test',ingredients:['Aqua','Glycerin'],sourceUrl:url}};},approved:()=>null};
 const s=createProductScanService({webIngredients:web,query:async()=>[],personalSignals:{scannedSignals:async(_u,{ingredients})=>({status:'checked',checked:ingredients,reportedMatches:[]})},groq:{json:async()=>({readable:true,brand,name,category:'moisturizer'})}});
 const image={mimeType:'image/png',base64:'iVBORw0KGgo=',role:'ingredients'};
 const a=await s.scan({consent:true,images:[image],labelText:''},'1');
 assert.equal(a.labelStatus,'web_source');assert.deepEqual(a.personalAlerts.checked,['Aqua','Glycerin']);assert.equal(searches,1);
 const b=await s.scan({consent:true,images:[image],labelText:'Ingredients: Aqua, Panthenol'});
 assert.deepEqual(b.draft.ingredients,['Aqua','Panthenol']);assert.equal(searches,1);
});
test('punctuation/case variations reuse existing page but distinct B5+ variants do not merge',async()=>{
 const s=createProductScanService({transaction:async fn=>fn(async sql=>{
  if(sql.startsWith('SELECT p.id'))return[{id:7,brand:'La Roche-Posay',name:'CICAPLAST BAUME B5+ 40ML'}];
  if(sql.startsWith('SELECT i.inci_name'))return[{inci_name:'Aqua'},{inci_name:'Glycerin'}];
  assert.fail('must reuse page');
 })});
 const r=await s.save({confirmed:true,brand:'la roche posay',name:'Cicaplast Baume B5+ 40 ml',category:'moisturizer',ingredients:['Aqua','Glycerin']});
 assert.equal(r.productId,'7');assert.equal(r.existing,true);
});
test('web source token is required and its actual URL/raw INCI are retained with an unverified shared record',async()=>{
 const web=createWebIngredients({query:async()=>[row],get});const found=await web.search('1',{brand,name});
 const writes=[];
 const s=createProductScanService({webIngredients:web,personalSignals:{scannedSignals:async()=>({status:'no_reported_match',reportedMatches:[]})},transaction:async fn=>fn(async(sql,v)=>{
  if(sql.startsWith('SELECT'))return[];writes.push({sql,v});
  if(sql.startsWith('INSERT INTO products'))return{insertId:18};
  if(sql.startsWith('INSERT INTO ingredients'))return{insertId:v[0]==='Aqua'?1:2};return{};
 })});
 const body={confirmed:true,brand,name,category:'moisturizer',ingredients:['Aqua','Glycerin'],ingredientSourceToken:found.candidate.token};
 await assert.rejects(s.save({...body,ingredientSourceToken:'forged'},'1'),e=>e.status===400);assert.equal(writes.length,0);
 const result=await s.save(body,'1');assert.equal(result.productId,'18');
 assert.equal(writes[0].v[4],url);assert.equal(writes[0].v[6],'Aqua • Glycerin • Panthenol');assert.match(writes[0].sql,/'incomplete'/);
});

test('current structured product name outranks stale SEO title without merging different formulas',async()=>{
 const page='<title>Cicaplast Baume B5</title><script type="application/ld+json">'+JSON.stringify({'@type':'Product',name:'CICAPLAST BAUME B5+',ingredients:'Aqua, Glycerin, Panthenol'})+'</script>';
 const s=createWebIngredients({query:async()=>[row],get:async u=>({url:u,bytes:Buffer.from(page)})});
 assert.equal((await s.search('1',{brand,name})).candidate.sourceProductName,'CICAPLAST BAUME B5+');
 const old=createWebIngredients({query:async()=>[{...row,name:'Cicaplast Baume B5'}],get:async u=>({url:u,bytes:Buffer.from(page)})});
 assert.equal((await old.search('1',{brand,name:'Cicaplast Baume B5'})).candidate,null);
});

test('labels with no manufacturer list are filled from a close Open Beauty Facts match only',async()=>{
 const products=[{code:'8999999581947',brands:'Vaseline',product_name:'Vaseline Gluta-Hya Serum Etkili Losyon',ingredients_text:'Aqua, Glycerin, Niacinamide'},
  {code:'1111111',brands:'Vaseline',product_name:'Vaseline Cocoa Radiant Losyon',ingredients_text:'Aqua, Cocoa Butter'}];
 const urls=[];
 const s=createWebIngredients({query:async()=>[],get:async u=>{urls.push(u);return {url:u,bytes:Buffer.from(JSON.stringify({products}))};}});
 const r=await s.search('1',{brand:'Vaseline',name:'Gluta-Hya Serum Etkili Losyon'});
 assert.deepEqual(r.candidate.ingredients,['Aqua','Glycerin','Niacinamide']);
 assert.equal(r.candidate.sourceUrl,'https://world.openbeautyfacts.org/product/8999999581947');
 assert.ok(urls.every(u=>u.startsWith('https://world.openbeautyfacts.org/cgi/search.pl?')));
 assert.equal((await s.search('1',{brand:'Vaseline',name:'Aloe Fresh Jel'})).candidate,null);
});
