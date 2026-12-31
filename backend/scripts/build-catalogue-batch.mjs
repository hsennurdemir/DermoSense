import fs from 'node:fs/promises';
import assert from 'node:assert/strict';
import path from 'node:path';
import { pathToFileURL } from 'node:url';

const source = process.argv[2] ? pathToFileURL(path.resolve(process.argv[2]))
  : new URL('../catalogue/maruderm_batch_2026-11-30.json', import.meta.url);
const destination = process.argv[3] ? pathToFileURL(path.resolve(process.argv[3]))
  : new URL('../sql/006_real_catalogue_batch.sql', import.meta.url);
const records = JSON.parse(await fs.readFile(source, 'utf8'));
const quote = (value) => "'" + value.replaceAll("'", "''") + "'";
const allowedCategories = new Set(['cleanser', 'moisturizer', 'sunscreen']);
const allIngredients = new Set();
const mappings = [];
const skinMappings = [];
const sourceHosts = new Set(['www.maruderm.com', 'tr.caudalie.com', 'www.cerave.com.tr', 'www.nivea.com.tr', 'www.laroche-posay.com.tr', 'www.eau-thermale-avene.com.tr', 'www.bioderma.com.tr', 'creamco.com.tr', 'www.aveneusa.com', 'www.laroche-posay.fr', 'www.bioderma.sa']);
const normalize = (value) => {
  if (['aqua (water)', 'aqua/water', 'aqua / water', 'aqua / water / eau', 'water (aqua)', 'aqua/water/eau', 'aqua'].includes(value.toLowerCase())) return 'Aqua';
  if (['parfum (fragrance)', 'parfum / fragrance', 'parfum/fragrance', 'fragrance (parfum)', 'parfum'].includes(value.toLowerCase())) return 'Parfum';
  const aliases = {
    'butyrospermum parkii butter / shea butter': 'Butyrospermum Parkii (Shea) Butter',
    'butyrospermum parkii (shea) butter (butyrospermum parkii butter)': 'Butyrospermum Parkii (Shea) Butter',
    'mineral oil (paraffinum liquidum)': 'Paraffinum Liquidum',
    'paraffinum liquidum/mineral oil/huile minerale': 'Paraffinum Liquidum',
    '1,2 hexanediol': '1,2-Hexanediol',
    'bis-ethylhexyloxyphenolmethoxyphenyl triazine': 'Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine',
    'alcohol (alcohol denat)': 'Alcohol Denat.',
    'butyrospermum parkii butter/shea butter': 'Butyrospermum Parkii (Shea) Butter',
  };
  if (aliases[value.toLowerCase()]) return aliases[value.toLowerCase()];
  return value;
};

assert.ok(records.length > 0);
assert.equal(new Set(records.map((r) => r.catalogue_key)).size, records.length);
for (const record of records) {
  assert.ok(record.catalogue_key.length <= 64 && /^[a-z0-9-]+$/.test(record.catalogue_key));
  assert.ok(record.name.length <= 160);
  assert.ok(allowedCategories.has(record.category));
  assert.ok(sourceHosts.has(new URL(record.source_url).hostname));
  assert.equal(new URL(record.source_url).protocol, 'https:');
  assert.match(record.checked_on, /^\d{4}-\d{2}-\d{2}$/);
  assert.equal(new Date(record.checked_on).toISOString().slice(0, 10), record.checked_on);
  // Virgül sonrası boşlukla ayır: 1,2-Hexanediol gibi INCI adlarını bölme.
  // Açık su/parfüm eş anlamları normalize edilir; ham kaynak metni korunur.
  // Üreticinin nokta veya madde imiyle ayırdığı listelerde açık dizi kullanılır.
  const ingredients = (record.ingredient_names ?? record.raw_inci.replace(/\.$/, '').split(/,\s+/)).map((s) => normalize(s.trim()));
  assert.ok(ingredients.length > 0);
  assert.equal(new Set(ingredients.map(s => s.toLowerCase())).size, ingredients.length);
  for (const [index, ingredient] of ingredients.entries()) {
    assert.ok(ingredient.length > 0 && ingredient.length <= 150);
    allIngredients.add(ingredient);
    mappings.push({ key: record.catalogue_key, ingredient, position: index + 1 });
  }
  for (const skin of record.skin_types ?? []) {
    assert.ok(['normal', 'dry', 'combination', 'oily'].includes(skin));
    assert.ok(record.skin_type_statement);
    skinMappings.push({key:record.catalogue_key, skin, statement:record.skin_type_statement});
  }
}

const sql = `-- ${records.length} REAL ürün, ${[...new Set(records.map(r => r.checked_on))].join(', ')} tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql.${skinMappings.length ? ' Ayrıca 008_product_skin_types.sql.' : ''}
-- Kaynak veri: ${path.basename(source.pathname)}
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
${[...allIngredients].map((name) => `(${quote(name)}, 'REAL')`).join(',\n')}
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
${records.map((r) => '(' + [r.catalogue_key, r.name, r.brand, r.category, 'complete', r.source_url, r.checked_on, r.raw_inci + (r.formula_code ? '\nFormula code: ' + r.formula_code : '') + (r.source_note ? '\nSource note: ' + r.source_note : ''), 'REAL'].map(quote).join(', ') + ')').join(',\n')}
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
${mappings.map((m, n) => (n === 0 ? '    SELECT ' : '    UNION ALL SELECT ') + [quote(m.key) + (n === 0 ? ' AS product_key' : ''), quote(m.ingredient) + (n === 0 ? ' AS inci' : ''), m.position + (n === 0 ? ' AS pos' : '')].join(', ')).join('\n')}
) AS source_list
JOIN products AS p ON p.catalogue_key = source_list.product_key AND p.data_label = 'REAL'
JOIN ingredients AS i ON i.inci_name = source_list.inci
WHERE NOT EXISTS (
    SELECT 1 FROM product_ingredients AS existing
    WHERE existing.product_id = p.id AND existing.ingredient_id = i.id
);

${skinMappings.length ? `INSERT INTO product_skin_types (product_id, skin_type, source_url, source_statement, checked_on)
SELECT p.id, s.skin_type, p.ingredient_source, s.statement, p.ingredient_source_checked_on
FROM (
${skinMappings.map((m,n)=>(n===0?'    SELECT ':'    UNION ALL SELECT ')+[quote(m.key)+(n===0?' AS catalogue_key':''),quote(m.skin)+(n===0?' AS skin_type':''),quote(m.statement)+(n===0?' AS statement':'')].join(', ')).join('\n')}
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);
` : ''}
COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN (${records.map((r) => quote(r.catalogue_key)).join(', ')})
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
`;

await fs.writeFile(destination, sql);
console.log(`Hazır: ${records.length} ürün, ${allIngredients.size} sözlük maddesi, ${mappings.length} içerik eşleşmesi.`);
