import test from 'node:test';
import assert from 'node:assert/strict';
import { IncomingMessage, ServerResponse } from 'node:http';
import { PassThrough } from 'node:stream';
import { createApp } from '../src/app.js';
import { AuthError } from '../src/auth.js';
import { createIngredientSignalsService } from '../src/ingredient-signals.js';
import { createProductScanService } from '../src/product-scan.js';
import { GroqError } from '../src/groq.js';
const personal=()=>createIngredientSignalsService({query:async(sql,v)=>{assert.match(sql,/WHERE r.user_id=\?/);return v[0]==='1'?[{ingredient_id:7,inci_name:'Parfum',reaction_type:'reported_allergy',note:'PRIVATE NOTE'}]:[];}});
const png={mimeType:'image/png',base64:'iVBORw0KGgo=',role:'ingredients'};
const body={confirmed:true,brand:'Example',name:'Shared Cream 50 ml',category:'moisturizer',ingredients:['Aqua','Parfum']};
test('draft matching stays private, normalizes case/spacing and never guesses partial matches',async()=>{
 const s=personal();const a=await s.scannedSignals('1',{ingredients:['Aqua',' PARFUM ']});assert.equal(a.status,'reported_match');assert.equal(a.reportedMatches[0].note,undefined);
 assert.deepEqual((await s.scannedSignals('2',{ingredients:['Parfum']})).reportedMatches,[]);
 assert.equal((await s.scannedSignals('1',{ingredients:['Parfum Extract']})).status,'no_reported_match');
 assert.equal((await s.scannedSignals('1',{ingredients:[]})).status,'missing_ingredients');
});
test('Groq failure preserves OCR-based warning and never transmits health reports to AI',async()=>{
 const s=createProductScanService({personalSignals:personal(),query:async()=>[],groq:{json:async args=>{assert.ok(!JSON.stringify(args).includes('reported_allergy'));throw new GroqError('GROQ_RATE_LIMITED',429);}}});
 const r=await s.scan({consent:true,images:[png],labelText:'Ingredients: Aqua, Parfum'},'1');
 assert.equal(r.identificationUnavailable,true);assert.deepEqual(r.draft.ingredients,['Aqua','Parfum']);assert.equal(r.personalAlerts.status,'reported_match');assert.equal(r.draft.brand,'');
});
test('changed label reuses shared page and leaves existing catalogue formula untouched',async()=>{
 const s=createProductScanService({personalSignals:personal(),transaction:async fn=>fn(async sql=>{if(sql.startsWith('SELECT p.id'))return[{id:12,brand:body.brand,name:body.name}];if(sql.startsWith('SELECT i.inci_name'))return[{inci_name:'Aqua'},{inci_name:'Glycerin'}];assert.fail('must not overwrite or split discussion');})});
 const r=await s.save(body,'1');assert.equal(r.productId,'12');assert.equal(r.existing,true);assert.equal(r.formulaDiffers,true);assert.equal(r.personalAlerts.status,'reported_match');
});
function request(app,token,payload){return new Promise((resolve,reject)=>{const req=new IncomingMessage(new PassThrough());req.url='/product-scans/check';req.method='POST';const bytes=Buffer.from(JSON.stringify(payload));req.headers={'content-type':'application/json','content-length':String(bytes.length),...(token?{authorization:token}:{})};req.push(bytes);req.push(null);const res=new ServerResponse(req);res.end=b=>{res.emit('finish');resolve({status:res.statusCode,body:JSON.parse(b)});};app(req,res,reject);});}
test('HTTP draft check ignores forged owner, requires login and performs no AI calls or writes',async()=>{
 const s=createProductScanService({personalSignals:personal(),groq:{json:()=>assert.fail('no AI')},transaction:()=>assert.fail('no writes')});
 const app=createApp({productScanService:s,authService:{authenticate:async req=>{if(!req.headers.authorization)throw new AuthError(401,'Giriş yap.');return{id:req.headers.authorization};}}});
 assert.equal((await request(app,null,{ingredients:['Parfum']})).status,401);
 assert.equal((await request(app,'1',{ingredients:['Parfum'],userId:'2'})).body.status,'reported_match');
 assert.deepEqual((await request(app,'2',{ingredients:['Parfum'],userId:'1'})).body.reportedMatches,[]);
});
