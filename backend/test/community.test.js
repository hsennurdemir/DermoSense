import test from 'node:test';
import assert from 'node:assert/strict';
import { IncomingMessage, ServerResponse } from 'node:http';
import { PassThrough } from 'node:stream';
import { createCommunityService } from '../src/community.js';
import { createApp } from '../src/app.js';
import { AuthError } from '../src/auth.js';

function repository() {
  let profiles = [], reviews = [], history = [], nextId = 1;
  const users = [{ id: '1', display_name: 'Birinci', email: 'private@example.com' }, { id: '2', display_name: 'İkinci' }];
  const repo = {
    failReview: false,
    get reviews() { return reviews; }, get history() { return history; },
    async query(sql, v = []) {
      if (sql.startsWith('SELECT id FROM products')) return v[0] === '10' ? [{ id: '10' }] : [];
      if (sql.startsWith('UPDATE users')) { users.find(u => u.id === v[1]).display_name = v[0]; return {}; }
      if (sql.startsWith('INSERT INTO skin_profiles')) {
        profiles = profiles.filter(p => p.user_id !== v[0]);
        profiles.push({ user_id: v[0], skin_type: v[1], is_sensitive: v[2], sensitivity_level: v[3] }); return {};
      }
      if (sql.startsWith('SELECT u.display_name')) {
        const u = users.find(u => u.id === v[0]); return u ? [{...u, ...profiles.find(p => p.user_id === u.id)}] : [];
      }
      if (sql.startsWith('SELECT skin_type')) return profiles.filter(p => p.user_id === v[0]);
      if (sql.startsWith('INSERT INTO reviews')) {
        if (repo.failReview) throw new Error('Write failed');
        const old = reviews.find(r => r.user_id === v[0] && r.product_id === v[1]);
        if (old) reviews = reviews.filter(r => r !== old);
        reviews.push({ id: old?.id ?? String(nextId++), user_id: v[0], product_id: v[1], rating: v[2], comment: v[3], skin_type_at_review: v[4], is_sensitive_at_review: v[5], sensitivity_level_at_review: v[6], from_experience: v[7], experience: v[8], usage_days: v[9], usage_ongoing: v[10] }); return {};
      }
      if (sql.startsWith('SELECT r.id')) {
        let rows = reviews.filter(r => sql.includes('WHERE r.user_id=?') ? r.user_id === v[0] : r.product_id === v[0]);
        let i = 1;
        if (sql.includes('AND r.skin_type_at_review=?')) { const value = v[i++]; rows = rows.filter(r => r.skin_type_at_review === value); }
        if (sql.includes('AND r.sensitivity_level_at_review=?')) { const value = v[i++]; rows = rows.filter(r => r.sensitivity_level_at_review === value); }
        return rows.map(r => ({ ...r, author_name: users.find(u => u.id === r.user_id).display_name }));
      }
      if (sql.startsWith('UPDATE reviews')) {
        const row = reviews.find(r => r.id === v[2] && r.user_id === v[3]);
        if (row) { row.rating = v[0]; row.comment = v[1]; }
        return { affectedRows: row ? 1 : 0 };
      }
      if (sql.startsWith('DELETE FROM reviews')) {
        const before = reviews.length;
        reviews = reviews.filter(r => sql.includes('from_experience=1') ? !(r.user_id === v[0] && r.product_id === v[1] && r.from_experience) : !(r.id === v[0] && r.user_id === v[1]));
        return { affectedRows: before - reviews.length };
      }
      if (sql.startsWith('INSERT INTO user_product_history')) {
        const old = history.find(r => r.user_id === v[0] && r.product_id === v[1]);
        history = history.filter(r => !(r.user_id === v[0] && r.product_id === v[1]));
        history.push({ ...old, user_id: v[0], product_id: v[1], experience: v[2], private_note: v[3], ...(v.length > 4 ? {used_from:v[4],used_until:v[5],is_ongoing:v[6]} : {}) }); return {};
      }
      if (sql.startsWith('SELECT product_id,experience')) return history.filter(r => r.user_id === v[0]);
      if (sql.startsWith('DELETE FROM user_product_history')) {
        history = history.filter(r => !(r.user_id === v[0] && r.product_id === v[1])); return {};
      }
      assert.fail(`Unexpected SQL: ${sql}`);
    },
    async transaction(work) {
      const before = structuredClone({ profiles, reviews, history, users });
      try { return await work(repo.query); }
      catch (e) { profiles = before.profiles; reviews = before.reviews; history = before.history; users.splice(0, users.length, ...before.users); throw e; }
    },
  };
  return repo;
}
const profile = { displayName: 'Birinci', skinType: 'dry', sensitivityLevel: 'high' };
const shared = { experience: 'negative', privateNote: 'SECRET PRIVATE NOTE', shareReview: true, rating: 2, comment: 'Bende kuruluk oldu.' };
async function setup() {
  const repo = repository(), service = createCommunityService(repo);
  await service.saveProfile('1', profile);
  await service.saveProfile('2', { ...profile, displayName: 'İkinci', skinType: 'oily', sensitivityLevel: 'none' });
  return { repo, service };
}

test('public review survives logout while history and private note remain owner scoped', async () => {
  const { service } = await setup();
  await service.saveHistory('1', '10', shared);
  assert.equal((await service.history('1')).history[0].privateNote, shared.privateNote);
  assert.deepEqual((await service.history('2')).history, []);
  const guest = (await service.reviews('10', null)).reviews[0];
  assert.equal(guest.comment, shared.comment); assert.equal(guest.rating, 2); assert.equal(guest.mine, false);
  assert.equal(guest.authorName, profile.displayName); assert.equal(guest.sensitivityLevel, 'high');
  assert.equal(JSON.stringify(guest).includes('SECRET'), false);
  for (const key of ['email', 'privateNote', 'user_id', 'password_hash']) assert.equal(guest[key], undefined);
  assert.equal((await service.ownReviews('1')).reviews[0].mine, true);
});

test('skin and sensitivity filters use saved review snapshots', async () => {
  const { service } = await setup();
  await service.saveHistory('1', '10', shared);
  await service.writeReview('2', '10', { rating: 4, comment: 'İyi geldi.' });
  assert.equal((await service.reviews('10', null, { skinType: 'dry', sensitivityLevel: 'high' })).reviews.length, 1);
  assert.equal((await service.reviews('10', null, { skinType: 'dry', sensitivityLevel: 'none' })).reviews.length, 0);
  await service.saveProfile('1', { ...profile, skinType: 'oily' });
  assert.equal((await service.reviews('10', null, { skinType: 'dry' })).reviews.length, 1);
  await assert.rejects(service.reviews('10', null, { skinType: 'invalid' }), e => e.status === 400);
});

test('only owner edits or deletes a review; deleting it preserves private history', async () => {
  const { service } = await setup();
  await service.saveHistory('1', '10', shared);
  const id = (await service.ownReviews('1')).reviews[0].id;
  await assert.rejects(service.editReview('2', id, { rating: 5, comment: 'Forged' }), e => e.status === 404);
  await assert.rejects(service.deleteReview('2', id), e => e.status === 404);
  await service.editReview('1', id, { rating: 3, comment: 'Güncellendi.' });
  assert.equal((await service.reviews('10', null)).reviews[0].rating, 3);
  await service.deleteReview('1', id);
  assert.equal((await service.reviews('10', null)).reviews.length, 0);
  assert.equal((await service.history('1')).history.length, 1);
});

test('failed sharing rolls back history and review together; invalid data is rejected', async () => {
  const { service, repo } = await setup();
  await assert.rejects(service.saveHistory('1', '10', { ...shared, rating: 0 }), e => e.status === 400);
  assert.equal(repo.history.length, 0);
  repo.failReview = true;
  await assert.rejects(service.saveHistory('1', '10', shared));
  assert.equal(repo.history.length, 0); assert.equal(repo.reviews.length, 0);
  await assert.rejects(service.writeReview('1', '999', { rating: 5, comment: 'missing' }), e => e.status === 404);
});

test('unshare removes experience review; removing history preserves an independent review', async () => {
  const { service } = await setup();
  await service.saveHistory('1', '10', shared);
  await service.saveHistory('1', '10', { ...shared, shareReview: false });
  assert.equal((await service.reviews('10', null)).reviews.length, 0);
  assert.equal((await service.history('1')).history.length, 1);
  await service.writeReview('1', '10', { rating: 4, comment: 'Independent review' });
  await service.saveHistory('1', '10', { ...shared, shareReview: false });
  assert.equal((await service.reviews('10', null)).reviews.length, 1);
  await service.deleteHistory('1', '10');
  assert.equal((await service.history('1')).history.length, 0);
  assert.equal((await service.reviews('10', null)).reviews.length, 1);
});

function request(app, url, { method = 'GET', body, user } = {}) {
  return new Promise((resolve, reject) => {
    const req = new IncomingMessage(new PassThrough());
    req.method = method; req.url = url; req.headers = {};
    if (user) req.headers.authorization = `Bearer ${user}`;
    if (body !== undefined) {
      const bytes = Buffer.from(JSON.stringify(body)); req.headers['content-type'] = 'application/json';
      req.headers['content-length'] = String(bytes.length); req.push(bytes);
    }
    req.push(null);
    const res = new ServerResponse(req);
    res.end = body => resolve({ status: res.statusCode, body: body ? JSON.parse(body) : null });
    app(req, res, reject);
  });
}

test('HTTP ownership comes from authentication, never client supplied userId', async () => {
  const { service } = await setup();
  const auth = { authenticate: async req => {
    const value = req.get('Authorization');
    if (value === 'Bearer 1' || value === 'Bearer 2') return { id: value.slice(-1) };
    throw new AuthError(401, 'Giriş yap.');
  }};
  const app = createApp({ authService: auth, communityService: service });
  assert.equal((await request(app, '/me/history')).status, 401);
  assert.equal((await request(app, '/products/10/review', { method: 'PUT', body: { rating: 5, comment: 'Anonymous' } })).status, 401);
  assert.equal((await request(app, '/me/history/10', { method: 'PUT', user: '1', body: shared })).status, 200);
  const guest = await request(app, '/products/10/reviews');
  assert.equal(guest.status, 200); assert.equal(guest.body.reviews[0].mine, false);
  assert.deepEqual((await request(app, '/me/history?userId=1', { user: '2' })).body.history, []);
  const id = guest.body.reviews[0].id;
  assert.equal((await request(app, `/reviews/${id}`, { method: 'PUT', user: '2', body: { userId: '1', rating: 5, comment: 'Forged' } })).status, 404);
  assert.equal((await request(app, `/reviews/${id}`, { method: 'DELETE', user: '2' })).status, 404);
  await request(app, '/me/history/10', { method: 'DELETE', user: '2' });
  assert.equal((await request(app, '/me/history', { user: '1' })).body.history.length, 1);
  assert.equal((await request(app, '/me/profile', { user: '1' })).body.skinType, 'dry');
});

test('same saved skin types match for all four types through HTTP', async () => {
  for (const skinType of ['dry', 'oily', 'combination', 'normal']) {
    const { service } = await setup();
    await service.saveProfile('1', { ...profile, skinType });
    await service.saveProfile('2', { ...profile, displayName: 'İkinci', skinType });
    await service.writeReview('1', '10', { rating: 4, comment: 'Aynı cilt tipi testi' });
    const app = createApp({ authService: { authenticate: async () => ({ id: '2' }) }, communityService: service });
    const filtered = await request(app, `/products/10/reviews?skinType=${skinType}`, { user: '2' });
    assert.equal(filtered.status, 200);
    assert.equal(filtered.body.reviews.length, 1, `missing review for ${skinType}`);
    assert.equal(filtered.body.reviews[0].skinType, skinType);
    assert.equal(filtered.body.reviews[0].mine, false);
    assert.equal((await request(app, '/products/10/reviews')).body.reviews.length, 1);
  }
});


test('private dates are preserved, public duration requires opt-in and dates never leak', async () => {
  const repo = repository(), service = createCommunityService({...repo, today: () => '2026-12-06'});
  await service.saveProfile('1',profile);
  const dated = {...shared,usedFrom:'2026-12-01',usedUntil:null,isOngoing:true,shareUsage:false};
  await service.saveHistory('1','10',dated);
  let guest = (await service.reviews('10',null)).reviews[0];
  assert.equal(guest.usageDays,null);
  assert.equal((await service.history('1')).history[0].usedFrom,'2026-12-01');
  assert.deepEqual((await service.history('2')).history,[]);
  await service.saveHistory('1','10',{...dated,shareUsage:true});
  guest = (await service.reviews('10',null)).reviews[0];
  assert.equal(guest.usageDays,6); assert.equal(guest.usageOngoing,true);
  assert.equal(guest.usedFrom,undefined);assert.equal(guest.usedUntil,undefined);
  await service.editReview('1',guest.id,{rating:3,comment:'Edited'});
  assert.equal((await service.reviews('10',null)).reviews[0].usageDays,6);
  await service.saveHistory('1','10',{...shared,shareReview:false});
  assert.equal((await service.history('1')).history[0].usedFrom,'2026-12-01','Older client must not erase dates.');
});

test('invalid dates fail before history is saved and duration cannot be silently published', async () => {
  const {repo,service}=await setup();
  for(const dates of [
    {usedFrom:'2026-02-30',usedUntil:null,isOngoing:true},
    {usedFrom:'2026-12-04',usedUntil:'2026-12-01',isOngoing:false},
    {usedFrom:null,usedUntil:null,isOngoing:true},
  ]) await assert.rejects(service.saveHistory('1','10',{...shared,...dates}),e=>e.status===400);
  await assert.rejects(service.saveHistory('1','10',{...shared,shareReview:false,shareUsage:true}),e=>e.status===400);
  assert.equal(repo.history.length,0);
});
