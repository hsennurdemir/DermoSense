import test from 'node:test';
import assert from 'node:assert/strict';
import { IncomingMessage,ServerResponse } from 'node:http';
import { PassThrough } from 'node:stream';
import { createApp } from '../src/app.js';
import { createFavoritesService } from '../src/favorites.js';
import { usagePeriod,localToday } from '../src/usage-period.js';
import { AuthError } from '../src/auth.js';

test('usage validation handles leap days, inclusive duration, future dates and Istanbul day boundary',()=>{
  assert.equal(usagePeriod({usedFrom:'2024-02-28',usedUntil:'2024-03-01',isOngoing:false},'2026-12-06').days,3);
  assert.equal(usagePeriod({usedFrom:'2026-12-06',usedUntil:null,isOngoing:true},'2026-12-06').days,1);
  assert.equal(usagePeriod({},'2026-12-06'),null);
  assert.equal(usagePeriod({usedFrom:null,usedUntil:null,isOngoing:false},'2026-12-06').days,null);
  for(const body of [
    {usedFrom:'2026-12-07',isOngoing:true},
    {usedFrom:'2026-12-01',usedUntil:'2026-12-08',isOngoing:false},
    {usedFrom:'2026-12-01',usedUntil:'2026-12-02',isOngoing:true},
    {usedFrom:'2026-12-01',usedUntil:null,isOngoing:false},
    {usedFrom:'2025-02-29',isOngoing:true},
  ]) assert.throws(()=>usagePeriod(body,'2026-12-06'),e=>e.status===400);
  assert.equal(localToday(new Date('2026-12-06T22:00:00Z')),'2026-12-07');
});
function repository(){
  const rows=[];
  return { rows, async query(sql,v){
    if(sql.startsWith('SELECT id FROM products')) return v[0]==='10'?[{id:'10'}]:[];
    if(sql.startsWith('INSERT INTO user_favorites')) {
      if(!rows.some(r=>r.user_id===v[0]&&r.product_id===v[1]))rows.push({user_id:v[0],product_id:v[1]});
      return {};
    }
    if(sql.startsWith('SELECT product_id FROM user_favorites'))return rows.filter(r=>r.user_id===v[0]);
    if(sql.startsWith('DELETE FROM user_favorites')){
      assert.ok(sql.includes('WHERE user_id=? AND product_id=?'));
      const index=rows.findIndex(r=>r.user_id===v[0]&&r.product_id===v[1]);
      if(index>=0)rows.splice(index,1);return {};
    }
    assert.fail(sql);
  }};
}
test('favorites persist per owner, adding twice is idempotent and another account cannot remove them',async()=>{
  const repo=repository(),service=createFavoritesService(repo);
  await service.add('1','10');await service.add('1','10');
  assert.equal(repo.rows.length,1);
  assert.deepEqual((await service.list('1')).productIds,['10']);
  assert.deepEqual((await service.list('2')).productIds,[]);
  await service.remove('2','10');assert.equal(repo.rows.length,1);
  await assert.rejects(service.add('1','999'),e=>e.status===404);
  await service.remove('1','10');assert.equal(repo.rows.length,0);
});
function request(app,url,{method='GET',user,body}={}){
  return new Promise((resolve,reject)=>{
    const req=new IncomingMessage(new PassThrough());req.url=url;req.method=method;req.headers={};
    if(user)req.headers.authorization=`Bearer ${user}`;
    if(body){const bytes=Buffer.from(JSON.stringify(body));req.headers['content-type']='application/json';req.headers['content-length']=String(bytes.length);req.push(bytes);}
    req.push(null);const res=new ServerResponse(req);res.end=body=>resolve({status:res.statusCode,body:body?JSON.parse(body):null});app(req,res,reject);
  });
}
test('favorite HTTP endpoints authenticate and ignore forged user IDs',async()=>{
  const service=createFavoritesService(repository());
  const app=createApp({favoritesService:service,authService:{authenticate:async req=>{
    const token=req.get('Authorization');if(['Bearer 1','Bearer 2'].includes(token))return{id:token.slice(-1)};
    throw new AuthError(401,'Giriş yap.');
  }}});
  assert.equal((await request(app,'/me/favorites')).status,401);
  assert.equal((await request(app,'/me/favorites/10',{method:'PUT'})).status,401);
  assert.equal((await request(app,'/me/favorites/10',{method:'PUT',user:'1',body:{userId:'2'}})).status,200);
  assert.deepEqual((await request(app,'/me/favorites?userId=1',{user:'2'})).body.productIds,[]);
  await request(app,'/me/favorites/10?userId=1',{method:'DELETE',user:'2'});
  assert.deepEqual((await request(app,'/me/favorites',{user:'1'})).body.productIds,['10']);
});
