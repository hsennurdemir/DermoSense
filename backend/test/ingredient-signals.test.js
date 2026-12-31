import test from 'node:test';
import assert from 'node:assert/strict';
import { IncomingMessage, ServerResponse } from 'node:http';
import { PassThrough } from 'node:stream';
import { createIngredientSignalsService } from '../src/ingredient-signals.js';
import { createApp } from '../src/app.js';
import { AuthError } from '../src/auth.js';

const report = { id:'1', ingredient_id:'7', inci_name:'Parfum', reaction_type:'reported_sensitivity', note:'PRIVATE' };
function repository() {
  const calls = []; const reports = [];
  return { calls, reports, async query(sql,v=[]) {
    calls.push({sql,v});
    if (sql.startsWith('SELECT i.id,i.inci_name')) return [{id:'7',inci_name:'Parfum'}];
    if (sql.startsWith('SELECT i.id FROM ingredients')) return v[0]==='7' ? [{id:'7'}] : [];
    if (sql.startsWith('INSERT INTO allergies_sensitivities')) {
      const old = reports.find(r => r.user_id===v[0] && r.ingredient_id===v[1] && r.reaction_type===v[2]);
      if (old) old.note=v[3]; else reports.push({...report, user_id:v[0], ingredient_id:v[1], reaction_type:v[2], note:v[3]});
      return {};
    }
    if (sql.startsWith('SELECT r.id,r.ingredient_id') || sql.startsWith('SELECT r.ingredient_id,r.reaction_type')) return reports.filter(r=>r.user_id===v[0]);
    if (sql.startsWith('DELETE FROM allergies_sensitivities')) {
      assert.match(sql,/WHERE id=\? AND user_id=\?/);
      const index=reports.findIndex(r=>r.id===v[0] && r.user_id===v[1]);
      if(index<0) return {affectedRows:0}; reports.splice(index,1); return {affectedRows:1};
    }
    if (sql.startsWith('SELECT id,ingredient_list_status')) return v[0]==='10' ? [{id:'10',ingredient_list_status:'incomplete'}] : [];
    if (sql.startsWith('SELECT h.product_id')) {
      assert.match(sql,/h.user_id=\? AND h.experience='negative' AND h.product_id<>\?/);
      assert.deepEqual(v,['10',v[1],'10']);
      return v[1]==='1' ? [{product_id:'11',product_name:'Previous product',ingredient_list_status:'complete',ingredient_id:'7',inci_name:'Parfum'},
        {product_id:'11',product_name:'Previous product',ingredient_list_status:'complete',ingredient_id:'8',inci_name:'Glycerin'}] : [];
    }
    assert.fail(`Unexpected SQL ${sql}`);
  }};
}

test('explicit sensitivity and historical overlaps stay distinct; comparison never writes diagnoses', async()=>{
  const repo=repository(), service=createIngredientSignalsService(repo);
  await service.saveReaction('1','7',{type:'reported_sensitivity',note:'PRIVATE'});
  const before=repo.calls.length;
  const result=await service.productSignals('1','10');
  assert.equal(result.reportedMatches[0].source,'user_report');
  assert.equal(result.reportedMatches[0].type,'reported_sensitivity');
  assert.equal(result.reportedMatches[0].note,undefined);
  assert.equal(result.experienceMatches[0].source,'negative_product_overlap');
  assert.deepEqual(result.experienceMatches[0].ingredients.map(i=>i.name),['Parfum','Glycerin']);
  assert.equal(repo.reports.length,1,'Glycerin must not be automatically reported as a sensitivity.');
  assert.ok(repo.calls.slice(before).every(c=>c.sql.startsWith('SELECT')));
  assert.equal(result.ingredientListStatus,'incomplete');
  assert.match(result.warning,/güvenlik garantisi değildir/);
});

test('reported records are private and deletable only by owner; history survives deletion',async()=>{
  const repo=repository(),service=createIngredientSignalsService(repo);
  await service.saveReaction('1','7',{type:'reported_allergy',note:'First'});
  await service.saveReaction('1','7',{type:'reported_allergy',note:' Updated '});
  assert.equal(repo.reports.length,1);
  assert.equal((await service.reportedReactions('1')).reactions[0].note,'Updated');
  assert.deepEqual((await service.reportedReactions('2')).reactions,[]);
  await assert.rejects(service.deleteReaction('2','1'),e=>e.status===404);
  await service.deleteReaction('1','1');
  const result=await service.productSignals('1','10');
  assert.deepEqual(result.reportedMatches,[]);
  assert.equal(result.experienceMatches.length,1);
});

test('invalid reaction types, IDs and nonexistent ingredients are rejected without a write',async()=>{
  const repo=repository(),service=createIngredientSignalsService(repo);
  await assert.rejects(service.saveReaction('1','7',{type:'ai_diagnosis',note:''}),e=>e.status===400);
  await assert.rejects(service.saveReaction('1','7',{type:'reported_sensitivity',note:'a'.repeat(1001)}),e=>e.status===400);
  await assert.rejects(service.saveReaction('1','999',{type:'reported_sensitivity',note:''}),e=>e.status===404);
  await assert.rejects(service.productSignals('1','10 OR 1=1'),e=>e.status===400);
  await assert.rejects(service.productSignals('1','999'),e=>e.status===404);
  assert.equal(repo.reports.length,0);
});

function request(app,url,{method='GET',body,user}={}) {
  return new Promise((resolve,reject)=>{
    const req=new IncomingMessage(new PassThrough());req.method=method;req.url=url;req.headers={};
    if(user) req.headers.authorization=`Bearer ${user}`;
    if(body!==undefined){const bytes=Buffer.from(JSON.stringify(body));req.headers['content-type']='application/json';req.headers['content-length']=String(bytes.length);req.push(bytes);}
    req.push(null);const res=new ServerResponse(req);
    res.end=body=>resolve({status:res.statusCode,body:body?JSON.parse(body):null});app(req,res,reject);
  });
}

test('HTTP routes require login and cannot select another user through client IDs',async()=>{
  const service=createIngredientSignalsService(repository());
  const app=createApp({ingredientSignalsService:service,authService:{authenticate:async req=>{
    const value=req.get('Authorization');if(['Bearer 1','Bearer 2'].includes(value))return{id:value.slice(-1)};
    throw new AuthError(401,'Giriş yap.');
  }}});
  assert.equal((await request(app,'/me/ingredient-reactions')).status,401);
  assert.equal((await request(app,'/products/10/ingredient-signals')).status,401);
  assert.equal((await request(app,'/me/ingredient-reactions/7',{method:'PUT',user:'1',body:{type:'reported_sensitivity',note:'PRIVATE',userId:'2'}})).status,200);
  assert.equal((await request(app,'/me/ingredient-reactions',{user:'1'})).body.reactions.length,1);
  assert.deepEqual((await request(app,'/me/ingredient-reactions?userId=1',{user:'2'})).body.reactions,[]);
  const other=await request(app,'/products/10/ingredient-signals?userId=1',{user:'2'});
  assert.deepEqual(other.body.reportedMatches,[]);assert.deepEqual(other.body.experienceMatches,[]);
  assert.equal((await request(app,'/me/ingredient-reactions/1',{method:'DELETE',user:'2'})).status,404);
  assert.equal((await request(app,'/me/ingredient-options?q=par',{user:'1'})).body.ingredients[0].name,'Parfum');
});
