import test from 'node:test';
import assert from 'node:assert/strict';
import { EventEmitter } from 'node:events';
import { PassThrough } from 'node:stream';
import { createPublicImageFetcher, publicIpv4, imageMime } from '../src/public-image-fetch.js';
import { createWebProductImages, imageMatchScore, openBeautyFactsQueries, rankOpenBeautyFacts, sameProductForm, rankGoogleImages } from '../src/web-product-images.js';

test('public downloader rejects private, mapped, loopback and metadata addresses', async () => {
 for(const ip of ['127.0.0.1','10.1.2.3','169.254.169.254','172.16.0.1','192.168.1.1','100.64.0.1','::1','::ffff:127.0.0.1']) assert.equal(publicIpv4(ip),false);
 assert.equal(publicIpv4('8.8.8.8'),true);
 const get=createPublicImageFetcher({resolve:async()=>[{address:'127.0.0.1'}],request:()=>assert.fail('private network must not be contacted')});
 await assert.rejects(get('https://example.org/photo',new Set(['example.org'])));
 for(const url of ['http://example.org/a','https://example.org:3000/a','https://other.org/a','https://user:pass@example.org/a']) await assert.rejects(get(url,new Set(['example.org'])));
});
test('redirects are revalidated and DNS is pinned rather than resolved a second time', async () => {
 let calls=0;
 const get=createPublicImageFetcher({resolve:async()=>[{address:'8.8.8.8'}],request:(_target,options,callback)=>{
  calls++; options.lookup('example.org',{all:true},(_err,addresses)=>assert.deepEqual(addresses,[{address:'8.8.8.8',family:4}]));
  const req=new EventEmitter();req.end=()=>{const res=new PassThrough();res.statusCode=302;res.headers={location:'https://127.0.0.1/secret'};callback(res);res.end();queueMicrotask(()=>req.emit('close'));};req.destroy=e=>req.emit('error',e);return req;
 }});
 await assert.rejects(get('https://example.org/a',new Set(['example.org']))); assert.equal(calls,1);
});
test('image payloads must have raster signatures; HTML and SVG are never served as pictures',()=>{
 assert.equal(imageMime(Buffer.from('<svg>not an image</svg>')),null);
 assert.equal(imageMime(Buffer.from('<html>not an image</html>')),null);
 assert.equal(imageMime(Buffer.from('RIFF0000WEBPdata')), 'image/webp');
 assert.equal(imageMatchScore('Cicaplast Baume B5 40 ml','Cicaplast Baume B5 40 ml'),1);
 assert.equal(imageMatchScore('Cicaplast Baume B5 40 ml','Effaclar Cleanser'),0);
});
test('image candidates are owner scoped, expire and cannot be attached after product identity changes',async()=>{
 let time=0;
 const service=createWebProductImages({isEnabled:()=>true,now:()=>time,query:async()=>[{catalogue_key:'real-avene-cleanance-aqua-gel-20261206',name:'Cleanance Aqua Gel'}]});
 const found=await service.search('7',{brand:'Avene',name:'Cleanance Aqua Gel'});
 assert.ok(found.candidate?.previewBase64);
 const body={brand:'Avene',name:'Cleanance Aqua Gel',imageToken:found.candidate.token,imageConfirmed:true};
 assert.ok(service.approved('7',body).bytes.length);
 assert.throws(()=>service.approved('8',body),e=>e.status===400);
 assert.throws(()=>service.approved('7',{...body,name:'Different cream'}),e=>e.status===400);
 assert.throws(()=>service.approved('7',{...body,imageConfirmed:false}),e=>e.status===400);
 time=600001;assert.throws(()=>service.approved('7',body),e=>e.status===400);
});
test('unsupported brand only asks Open Beauty Facts and never takes another brand’s picture',async()=>{
 const fetched=[];
 const service=createWebProductImages({isEnabled:()=>true,query:()=>assert.fail('do not query'),get:async(url,hosts)=>{
  fetched.push(url); assert.ok(hosts.has(new URL(url).hostname));
  return {bytes:Buffer.from(JSON.stringify({products:[{code:'123456789',brands:'Other',product_name:'Some Product',image_front_url:'https://images.openbeautyfacts.org/a.jpg'}]}))};
 }});
 assert.equal((await service.search('7',{brand:'unknown',name:'product'})).candidate,null);
 assert.ok(fetched.length && fetched.every(u=>u.startsWith('https://world.openbeautyfacts.org/cgi/search.pl?')));
 const disabled=createWebProductImages({isEnabled:()=>false,get:()=>assert.fail('disabled must not fetch')});
 assert.equal((await disabled.search('7',{brand:'Avene',name:'Cream'})).candidate,null);
});
test('Open Beauty Facts fallback shortens long names and returns a confirmable picture with its source',async()=>{
 const png=Buffer.alloc(24); Buffer.from([137,80,78,71,13,10,26,10]).copy(png); png.write('IHDR',12); png.writeUInt32BE(800,16); png.writeUInt32BE(1000,20);
 assert.deepEqual(openBeautyFactsQueries('Vaseline','Healthy Bright Gluta-Hya Serum Etkili Losyon 200ml'),
  ['Vaseline Healthy Bright Gluta-Hya Serum Etkili Losyon','Vaseline Healthy Bright Gluta-Hya Serum','Vaseline Gluta-Hya Serum Etkili','Vaseline Healthy Bright']);
 const service=createWebProductImages({isEnabled:()=>true,query:()=>assert.fail('unsupported brand skips the catalogue'),get:async url=>{
  if(url.includes('search.pl')) return {bytes:Buffer.from(JSON.stringify({products:url.includes('Etkili')?[]:[
   {code:'8999999581947',brands:'Unilever',product_name:'Vaseline Healthy Bright Gluta-Hya Serum Etkili Losyon',image_front_url:'https://images.openbeautyfacts.org/x/front.400.jpg'},
   {code:'111111111',brands:'Nivea',product_name:'Healthy Bright Gluta-Hya Serum',image_front_url:'https://images.openbeautyfacts.org/y.jpg'},
   {code:'222222222',brands:'Vaseline',product_name:'Gluta-Hya Serum',image_front_url:'https://evil.example/z.jpg'}]}))};
  assert.equal(url,'https://images.openbeautyfacts.org/x/front.400.jpg');
  return {bytes:png,url};
 }});
 const {candidate}=await service.search('7',{brand:'Vaseline',name:'Healthy Bright Gluta-Hya Serum Etkili Losyon 200ml'});
 assert.equal(candidate.sourcePage,'https://world.openbeautyfacts.org/product/8999999581947');
 assert.match(candidate.sourceTitle,/Open Beauty Facts$/);
 assert.ok(service.approved('7',{brand:'Vaseline',name:'Healthy Bright Gluta-Hya Serum Etkili Losyon 200ml',imageToken:candidate.token,imageConfirmed:true}));
 assert.equal(rankOpenBeautyFacts('Vaseline','Gluta-Hya SPF 50','Gluta-Hya SPF 50',[{code:'123456',brands:'Vaseline',product_name:'Gluta-Hya SPF 30',image_front_url:'https://images.openbeautyfacts.org/a.jpg'}]).length,0);
});
test('a different product form is never matched: a mask does not take a serum picture or list', () => {
 const serum = [{code:'8809800940644',brands:'Isntree',product_name:'Ultra-Low Molecular Hyaluronic Acid Serum',image_front_url:'https://images.openbeautyfacts.org/a.jpg'}];
 assert.equal(rankOpenBeautyFacts('Isntree','Ultra-Low Molecular Hyaluronic Acid Mask','Ultra-Low Molecular Hyaluronic Acid Mask',serum).length,0);
 assert.equal(rankOpenBeautyFacts('Isntree','Ultra-Low Molecular Hyaluronic Acid Serum 50ml','Ultra-Low Molecular Hyaluronic Acid Serum 50ml',serum).length,1);
 assert.equal(sameProductForm('Healthy Bright Gluta-Hya Serum Etkili Losyon','Gluta-Hya Serum Etkili Canlandırıcı Vücut Losyonu'),true);
 assert.equal(sameProductForm('Excipial HYDRO %2 Emülsiyon 200 mL','Excipial Hydro Emulsion'),true);
 assert.equal(sameProductForm('Nemlendirici Krem','Hyaluronic Toner'),false);
 assert.equal(sameProductForm('Effaclar Duo+','Effaclar Duo+ Krem'),true);
});
test('Google Images results must name the brand and match name, variant, percentage and form', () => {
 const r = (title, extra = {}) => ({ title, link: 'https://shop.example/p', original: 'https://cdn.example/a.jpg', thumbnail: 'https://encrypted-tbn0.gstatic.com/x', source: 'Shop', ...extra });
 const name = 'Excipial HYDRO %2 Emülsiyon 200 mL', rank = name;
 const ranked = rankGoogleImages('Eczacıbaşı', name, rank, [
  r('Eczacıbaşı Excipial Lipo %4 Emülsiyon 200 ml'),
  r('Eczacıbaşı Excipial Hydro %4 Emülsiyon 200 ml'),
  r('Urederm Hydro %2 Emülsiyon 200 ml', { source: 'Başka Marka' }),
  r('Eczacıbaşı Excipial Hydro %2 Emülsiyon 200 ml'),
  r('Eczacıbaşı Excipial Hydro %2 Emülsiyon 200 ml', { original: 'https://user:pass@insecure.example/a.jpg', thumbnail: null }),
 ]);
 assert.deepEqual(ranked.map(c => c.title), ['Eczacıbaşı Excipial Hydro %2 Emülsiyon 200 ml']);
 assert.equal(rankGoogleImages('Isntree','Ultra-Low Molecular Hyaluronic Acid Mask','Ultra-Low Molecular Hyaluronic Acid Mask',[r('Isntree Ultra-Low Molecular Hyaluronic Acid Serum 50ml')]).length, 0);
});
test('Google Images are searched with the key before Open Beauty Facts, and skipped without a key', async () => {
 const jpeg = Buffer.from([255,216,255,192,0,11,8,3,232,3,32,1,1,17,0,255,217]);
 const calls = [];
 const get = async (url, hosts) => {
  calls.push(new URL(url).hostname);
  if (url.startsWith('https://serpapi.com/')) {
   assert.equal(new URL(url).searchParams.get('engine'), 'google_images'); assert.ok(hosts.has('serpapi.com')); assert.ok(!hosts.has('evil.example'));
   return { bytes: Buffer.from(JSON.stringify({ images_results: [{ title: 'Isntree Ultra-Low Molecular Hyaluronic Acid Mask 25g', link: 'https://shop.example/mask', original: 'https://cdn.example/mask.jpg', source: 'shop' }] })) };
  }
  if (url === 'https://cdn.example/mask.jpg') return { bytes: jpeg, url };
  if (url.startsWith('https://world.openbeautyfacts.org/')) return { bytes: Buffer.from('{"products":[]}') };
  throw new Error('unexpected ' + url);
 };
 const withKey = createWebProductImages({ isEnabled: () => true, query: async () => [], get, env: { SERPAPI_KEY: 'a'.repeat(64) } });
 const picture = await withKey.find('Isntree', 'Ultra-Low Molecular Hyaluronic Acid Mask');
 assert.equal(picture.sourcePage, 'https://shop.example/mask'); assert.equal(picture.mimeType, 'image/jpeg');
 assert.match(picture.sourceTitle, /Google Görseller/);
 assert.deepEqual(calls, ['serpapi.com', 'cdn.example']);
 calls.length = 0;
 const noKey = createWebProductImages({ isEnabled: () => true, query: async () => [], get, env: {} });
 assert.equal(await noKey.find('Isntree', 'Ultra-Low Molecular Hyaluronic Acid Mask'), null);
 assert.ok(!calls.includes('serpapi.com'));
});
test('Google Images accept the product line without the maker, and skip user posts and reused pictures', () => {
 const r = (title, extra = {}) => ({ title, link: 'https://shop.example/p', original: 'https://cdn.example/a.jpg', source: 'Shop', original_width: 800, original_height: 800, ...extra });
 const name = 'Excipial LIPO %4 Emülsiyon 200 mL';
 const titles = rankGoogleImages('Eczacıbaşı', name, name, [
  r('Excipial Lipo %4 Emulsiyon 200 ml', { original: 'https://cdn.example/files/urederm-lipo-10-emulsiyon.jpg' }),
  r('Excipial Lipo %4 Emülsiyon 200 ml', { source: 'Gardrops', link: 'https://www.gardrops.com/x' }),
  r('Excipial Lipo %4 Emülsiyon 200 ml', { original: 'https://cdn.example/no-image4.jpg' }),
  r('Excipial Lipo %4 Emülsiyon 200 ml', { original_width: 368, original_height: 250 }),
  r('EXCIPIAL LIPO Emulsion %4 200 ml', { original: 'http://cdn.example/files/excipial-lipo.jpg' }),
 ]).map(c => [c.title, c.original]);
 assert.deepEqual(titles, [['EXCIPIAL LIPO Emulsion %4 200 ml', 'https://cdn.example/files/excipial-lipo.jpg']]);
});

test('unavailable original never falls back to a blurry Google thumbnail', async () => {
 const calls=[];
 const s=createWebProductImages({isEnabled:()=>true,query:async()=>[],env:{SERPAPI_KEY:'a'.repeat(64)},get:async u=>{
  calls.push(u);
  if(u.startsWith('https://serpapi.com/'))return {bytes:Buffer.from(JSON.stringify({images_results:[{title:'Isntree Hyaluronic Mask',link:'https://shop.example/p',original:'https://cdn.example/original.jpg',thumbnail:'https://cdn.example/tiny.jpg'}]}))};
  if(u.startsWith('https://world.openbeautyfacts.org/'))return {bytes:Buffer.from('{"products":[]}')};
  throw new Error('original unavailable');
 }});
 assert.equal(await s.find('Isntree','Hyaluronic Mask'),null);
 assert.ok(!calls.some(u=>u.endsWith('tiny.jpg')));
});
