import test from 'node:test';
import assert from 'node:assert/strict';
import { ingredientsFromLabel } from '../src/label-ingredients.js';
import { createProductScanService } from '../src/product-scan.js';
test('label parsing preserves printed INCI terms and stops at usage/warnings', () => {
 assert.deepEqual(ingredientsFromLabel('CREAM\nINGREDIENTS: Aqua, Glycerin,\nSodium Hyaluronate.\nWarnings: avoid eyes'), ['Aqua','Glycerin','Sodium Hyaluronate']);
 assert.deepEqual(ingredientsFromLabel('İçindekiler: Aqua; Panthenol\nKullanım: günlük'), ['Aqua','Panthenol']);
});
test('missing header, uncertain structure and oversize lists stay empty', () => {
 for(const value of ['Aqua, Glycerin','Ingredients: Aqua Glycerin','Ingredients: Aqua,,Glycerin','Ingredients: '+ 'a'.repeat(151)]) assert.deepEqual(ingredientsFromLabel(value), []);
});
test('AI invented ingredients are never accepted, with or without a label photo', async () => {
 const image={mimeType:'image/png',base64:'iVBORw0KGgo='};
 const service=createProductScanService({groq:{json:async()=>({readable:true,brand:'Example',name:'Cream',category:'moisturizer',ingredients:['Invented Acid']})},query:async()=>[]});
 const noLabel=await service.scan({consent:true,images:[image],labelText:'Ingredients: Aqua, Glycerin'});
 assert.deepEqual(noLabel.draft.ingredients, []);
 const withLabel=await service.scan({consent:true,images:[{...image,role:'ingredients'}],labelText:'Ingredients: Aqua, Glycerin'});
 assert.deepEqual(withLabel.draft.ingredients, ['Aqua','Glycerin']);
 assert.ok(!JSON.stringify(withLabel).includes('Invented Acid'));
});
test('real-world label headings, INCI annotation and trailing punctuation are accepted', () => {
 assert.deepEqual(ingredientsFromLabel('INGREDIENTS (INCI): Aqua, Glycerin, Panthenol,'), ['Aqua','Glycerin','Panthenol']);
 assert.deepEqual(ingredientsFromLabel('INGRÉDIENTS: Aqua, Glycerin, Panthenol;'), ['Aqua','Glycerin','Panthenol']);
 assert.deepEqual(ingredientsFromLabel('İÇİNDEKİLER: Aqua, Glycerin, Panthenol'), ['Aqua','Glycerin','Panthenol']);
});
test('a cropped header is accepted only for explicit label text and never for prose', () => {
 assert.deepEqual(ingredientsFromLabel('Aqua, Glycerin, Panthenol', {allowUnheaded:true}), ['Aqua','Glycerin','Panthenol']);
 assert.deepEqual(ingredientsFromLabel('Aqua, Glycerin, Panthenol'), []);
 assert.deepEqual(ingredientsFromLabel('Cream for dry skin, apply daily, avoid eyes', {allowUnheaded:true}), []);
 assert.deepEqual(ingredientsFromLabel('Aqua, Glycerin', {allowUnheaded:true}), []);
});
