import express from 'express';
import { AuthError } from './auth.js';
import { queryDatabase } from './db.js';
function id(value) {
  if (typeof value !== 'string' || !/^[1-9][0-9]{0,19}$/.test(value) || BigInt(value)>18446744073709551615n) throw new AuthError(400,'Ürün kimliği geçersiz.');
  return value;
}
export function createFavoritesService({query=queryDatabase}={}) {
  return {
    async list(userId) {
      const rows=await query('SELECT product_id FROM user_favorites WHERE user_id=? ORDER BY created_at DESC,product_id DESC',[userId]);
      return {productIds:rows.map(r=>String(r.product_id))};
    },
    async add(userId, productId) {
      id(productId);
      const rows=await query("SELECT id FROM products WHERE id=? AND is_active=1 AND data_label='REAL'",[productId]);
      if(!rows.length) throw new AuthError(404,'Ürün bulunamadı.');
      await query('INSERT INTO user_favorites (user_id,product_id) VALUES (?,?) AS incoming ON DUPLICATE KEY UPDATE product_id=incoming.product_id',[userId,productId]);
      return {message:'Favorilerine eklendi.'};
    },
    async remove(userId,productId) {
      await query('DELETE FROM user_favorites WHERE user_id=? AND product_id=?',[userId,id(productId)]);
      return {message:'Favorilerinden kaldırıldı.'};
    },
  };
}
export function createFavoritesRouter({auth,service=createFavoritesService()}) {
  const router=express.Router();
  const run=fn=>async(req,res)=>{
    res.set('Cache-Control','no-store');
    try { const user=await auth.authenticate(req); res.json(await fn(req,user.id)); }
    catch(e) {
      if(e instanceof AuthError) return res.status(e.status).json({message:e.message});
      console.error('Favoriler:',e.code??'FAVORITES_FAILED');
      res.status(503).json({message:'Favoriler işlenemedi. Tekrar dene.'});
    }
  };
  router.get('/me/favorites',run((req,user)=>service.list(user)));
  router.put('/me/favorites/:id',run((req,user)=>service.add(user,req.params.id)));
  router.delete('/me/favorites/:id',run((req,user)=>service.remove(user,req.params.id)));
  return router;
}
