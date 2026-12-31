-- 5 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: oily_cleansers_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('SODIUM COCOAMPHOACETATE', 'REAL'),
('SODIUM LAURETH SULFATE', 'REAL'),
('METHYLPROPANEDIOL', 'REAL'),
('DISODIUM EDTA', 'REAL'),
('SODIUM CHLORIDE', 'REAL'),
('LACTIC ACID', 'REAL'),
('ZINC SULFATE', 'REAL'),
('COPPER SULFATE', 'REAL'),
('POTASSIUM SORBATE', 'REAL'),
('XYLITOL', 'REAL'),
('FRUCTOOLIGOSACCHARIDES', 'REAL'),
('MANNITOL', 'REAL'),
('RHAMNOSE', 'REAL'),
('PROPYLENE GLYCOL', 'REAL'),
('SODIUM HYDROXIDE', 'REAL'),
('GINKGO BILOBA LEAF EXTRACT', 'REAL'),
('Parfum', 'REAL'),
('CAPRYLYL/CAPRYL GLUCOSIDE', 'REAL'),
('PROPANEDIOL', 'REAL'),
('GLYCERIN', 'REAL'),
('ZINC GLUCONATE', 'REAL'),
('SALICYLIC ACID', 'REAL'),
('GLYCOLIC ACID', 'REAL'),
('COCO-GLUCOSIDE', 'REAL'),
('GLYCERYL OLEATE', 'REAL'),
('CELLULOSE GUM', 'REAL'),
('XANTHAN GUM', 'REAL'),
('CITRIC ACID', 'REAL'),
('SODIUM CITRATE', 'REAL'),
('INULIN', 'REAL'),
('SODIUM METABISULFITE', 'REAL'),
('CELLULOSE', 'REAL'),
('FRUCTOSE', 'REAL'),
('GLUCOSE', 'REAL'),
('TOCOPHEROL', 'REAL'),
('HYDROGENATED PALM GLYCERIDES CITRATE', 'REAL'),
('COCAMIDOPROPYL HYDROXYSULTAINE', 'REAL'),
('SODIUM LAUROYL SARCOSINATE', 'REAL'),
('PEG-150 PENTAERYTHRITYL TETRASTEARATE', 'REAL'),
('NIACINAMIDE', 'REAL'),
('PEG-6 CAPRYLIC/CAPRIC GLYCERIDES', 'REAL'),
('CERAMIDE NP', 'REAL'),
('CERAMIDE AP', 'REAL'),
('CERAMIDE EOP', 'REAL'),
('CARBOMER', 'REAL'),
('SODIUM METHYL COCOYL TAURATE', 'REAL'),
('SODIUM BENZOATE', 'REAL'),
('SODIUM LAUROYL LACTYLATE', 'REAL'),
('SODIUM HYALURONATE', 'REAL'),
('CHOLESTEROL', 'REAL'),
('PHENOXYETHANOL', 'REAL'),
('TETRASODIUM EDTA', 'REAL'),
('PHYTOSPHINGOSINE', 'REAL'),
('ETHYLHEXYLGLYCERIN', 'REAL'),
('AVENE THERMAL SPRING WATER (AVENE AQUA)', 'REAL'),
('ZINC COCETH SULFATE', 'REAL'),
('LAURYL BETAINE', 'REAL'),
('DECYL GLUCOSIDE', 'REAL'),
('CETEARETH-60 MYRISTYL GLYCOL', 'REAL'),
('PEG-7 GLYCERYL COCOATE', 'REAL'),
('POLYSORBATE 20', 'REAL'),
('GREEN 5 (CI 61570)', 'REAL'),
('ISOPROPYL ALCOHOL', 'REAL'),
('PEG-40 HYDROGENATED CASTOR OIL', 'REAL'),
('PEG-6', 'REAL'),
('PPG-26-BUTETH-26', 'REAL'),
('SILYBUM MARIANUM FRUIT EXTRACT', 'REAL'),
('TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 'REAL'),
('YELLOW 5 (CI 19140)', 'REAL'),
('PEG-8', 'REAL'),
('COCO-BETAINE', 'REAL'),
('HEXYLENE GLYCOL', 'REAL'),
('PEG-120 METHYL GLUCOSE DIOLEATE', 'REAL'),
('ZINC PCA', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-bioderma-sebium-foaming-gel-20261206', 'Sébium Foaming Gel — Yüz ve Vücut', 'Bioderma', 'cleanser', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/sebium/foaming-gel', '2026-12-06', 'AQUA/WATER/EAU, SODIUM COCOAMPHOACETATE, SODIUM LAURETH SULFATE, METHYLPROPANEDIOL, DISODIUM EDTA, SODIUM CHLORIDE, LACTIC ACID, ZINC SULFATE, COPPER SULFATE, POTASSIUM SORBATE, XYLITOL, FRUCTOOLIGOSACCHARIDES, MANNITOL, RHAMNOSE, PROPYLENE GLYCOL, SODIUM HYDROXIDE, GINKGO BILOBA LEAF EXTRACT, FRAGRANCE (PARFUM).
Formula code: BI 419', 'REAL'),
('real-bioderma-sebium-foaming-active-20261206', 'Sébium Foaming Gel Active', 'Bioderma', 'cleanser', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/sebium/foaming-gel-active', '2026-12-06', 'AQUA/WATER/EAU, CAPRYLYL/CAPRYL GLUCOSIDE, PROPANEDIOL, GLYCERIN, ZINC GLUCONATE, SALICYLIC ACID, GLYCOLIC ACID, COCO-GLUCOSIDE, GLYCERYL OLEATE, SODIUM HYDROXIDE, CELLULOSE GUM, XANTHAN GUM, CITRIC ACID, FRAGRANCE (PARFUM), MANNITOL, SODIUM CITRATE, XYLITOL, INULIN, SODIUM METABISULFITE, RHAMNOSE, CELLULOSE, FRUCTOSE, GLUCOSE, FRUCTOOLIGOSACCHARIDES, TOCOPHEROL, HYDROGENATED PALM GLYCERIDES CITRATE.
Formula code: BI2005
Source note: Salisilik asit ve glikolik asit içeren Active sürümüdür; standart Sébium Foaming Gel ile ayrı ürün olarak tutulur.', 'REAL'),
('real-cerave-foaming-cleanser-20261206', 'Köpüren Temizleyici — Yüz ve Vücut', 'CeraVe', 'cleanser', 'complete', 'https://www.cerave.com.tr/cilt-bakimi/kopuren-temizleyici', '2026-12-06', 'AQUA/WATER, COCAMIDOPROPYL HYDROXYSULTAINE, GLYCERIN, SODIUM LAUROYL SARCOSINATE, PROPANEDIOL, PEG-150 PENTAERYTHRITYL TETRASTEARATE, NIACINAMIDE, PEG-6 CAPRYLIC/CAPRIC GLYCERIDES, CERAMIDE NP, CERAMIDE AP, CERAMIDE EOP, CARBOMER, SODIUM METHYL COCOYL TAURATE, SODIUM BENZOATE, SODIUM CHLORIDE, SODIUM LAUROYL LACTYLATE, SODIUM HYALURONATE, CHOLESTEROL, PHENOXYETHANOL, DISODIUM EDTA, CITRIC ACID, TETRASODIUM EDTA, PHYTOSPHINGOSINE, XANTHAN GUM, ETHYLHEXYLGLYCERIN.', 'REAL'),
('real-avene-cleanance-cleansing-gel-20261206', 'Cleanance Temizleme Jeli', 'Avène', 'cleanser', 'complete', 'https://www.eau-thermale-avene.com.tr/p/cleanance-cleansing-gel-3282770139204-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). WATER (AQUA). ZINC COCETH SULFATE. LAURYL BETAINE. DECYL GLUCOSIDE. CETEARETH-60 MYRISTYL GLYCOL. PEG-7 GLYCERYL COCOATE. POLYSORBATE 20. CITRIC ACID. FRAGRANCE (PARFUM). GREEN 5 (CI 61570). ISOPROPYL ALCOHOL. PEG-40 HYDROGENATED CASTOR OIL. PEG-6. PPG-26-BUTETH-26. SILYBUM MARIANUM FRUIT EXTRACT. SODIUM BENZOATE. SODIUM CHLORIDE. SODIUM HYDROXIDE. TRISODIUM ETHYLENEDIAMINE DISUCCINATE. YELLOW 5 (CI 19140). ZINC GLUCONATE', 'REAL'),
('real-lrp-effaclar-cleansing-200ml-20261206', 'Effaclar Temizleme Jeli 200 mL', 'La Roche-Posay', 'cleanser', 'complete', 'https://www.laroche-posay.com.tr/effaclar-temizleme-jeli', '2026-12-06', 'AQUA / WATER • SODIUM LAURETH SULFATE • PEG-8 • COCO-BETAINE • HEXYLENE GLYCOL • SODIUM CHLORIDE • PEG-120 METHYL GLUCOSE DIOLEATE • ZINC PCA • SODIUM HYDROXIDE • CAPRYLYL GLYCOL • CITRIC ACID • SODIUM BENZOATE • PHENOXYETHANOL • PARFUM / FRAGRANCE
Formula code: B193153/1
Source note: Kaynak sayfasındaki seçili ürün hacmi 200 mL ve EAN 3337872411083. Micro-Peeling sürümüyle birleştirilmez.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-bioderma-sebium-foaming-gel-20261206' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'SODIUM COCOAMPHOACETATE', 2
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'SODIUM LAURETH SULFATE', 3
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'METHYLPROPANEDIOL', 4
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'DISODIUM EDTA', 5
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'SODIUM CHLORIDE', 6
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'LACTIC ACID', 7
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'ZINC SULFATE', 8
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'COPPER SULFATE', 9
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'POTASSIUM SORBATE', 10
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'XYLITOL', 11
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'FRUCTOOLIGOSACCHARIDES', 12
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'MANNITOL', 13
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'RHAMNOSE', 14
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'PROPYLENE GLYCOL', 15
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'SODIUM HYDROXIDE', 16
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'GINKGO BILOBA LEAF EXTRACT', 17
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'Parfum', 18
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'CAPRYLYL/CAPRYL GLUCOSIDE', 2
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'PROPANEDIOL', 3
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'GLYCERIN', 4
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'ZINC GLUCONATE', 5
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'SALICYLIC ACID', 6
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'GLYCOLIC ACID', 7
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'COCO-GLUCOSIDE', 8
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'GLYCERYL OLEATE', 9
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'SODIUM HYDROXIDE', 10
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'CELLULOSE GUM', 11
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'XANTHAN GUM', 12
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'CITRIC ACID', 13
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'Parfum', 14
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'MANNITOL', 15
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'SODIUM CITRATE', 16
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'XYLITOL', 17
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'INULIN', 18
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'SODIUM METABISULFITE', 19
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'RHAMNOSE', 20
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'CELLULOSE', 21
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'FRUCTOSE', 22
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'GLUCOSE', 23
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'FRUCTOOLIGOSACCHARIDES', 24
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'TOCOPHEROL', 25
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'HYDROGENATED PALM GLYCERIDES CITRATE', 26
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'COCAMIDOPROPYL HYDROXYSULTAINE', 2
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'GLYCERIN', 3
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'SODIUM LAUROYL SARCOSINATE', 4
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'PROPANEDIOL', 5
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'PEG-150 PENTAERYTHRITYL TETRASTEARATE', 6
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'NIACINAMIDE', 7
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'PEG-6 CAPRYLIC/CAPRIC GLYCERIDES', 8
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'CERAMIDE NP', 9
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'CERAMIDE AP', 10
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'CERAMIDE EOP', 11
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'CARBOMER', 12
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'SODIUM METHYL COCOYL TAURATE', 13
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'SODIUM BENZOATE', 14
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'SODIUM CHLORIDE', 15
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'SODIUM LAUROYL LACTYLATE', 16
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'SODIUM HYALURONATE', 17
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'CHOLESTEROL', 18
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'PHENOXYETHANOL', 19
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'DISODIUM EDTA', 20
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'CITRIC ACID', 21
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'TETRASODIUM EDTA', 22
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'PHYTOSPHINGOSINE', 23
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'XANTHAN GUM', 24
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'ETHYLHEXYLGLYCERIN', 25
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'Aqua', 2
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'ZINC COCETH SULFATE', 3
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'LAURYL BETAINE', 4
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'DECYL GLUCOSIDE', 5
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'CETEARETH-60 MYRISTYL GLYCOL', 6
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'PEG-7 GLYCERYL COCOATE', 7
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'POLYSORBATE 20', 8
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'CITRIC ACID', 9
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'Parfum', 10
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'GREEN 5 (CI 61570)', 11
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'ISOPROPYL ALCOHOL', 12
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'PEG-40 HYDROGENATED CASTOR OIL', 13
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'PEG-6', 14
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'PPG-26-BUTETH-26', 15
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'SILYBUM MARIANUM FRUIT EXTRACT', 16
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'SODIUM BENZOATE', 17
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'SODIUM CHLORIDE', 18
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'SODIUM HYDROXIDE', 19
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 20
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'YELLOW 5 (CI 19140)', 21
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'ZINC GLUCONATE', 22
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'SODIUM LAURETH SULFATE', 2
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'PEG-8', 3
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'COCO-BETAINE', 4
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'HEXYLENE GLYCOL', 5
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'SODIUM CHLORIDE', 6
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'PEG-120 METHYL GLUCOSE DIOLEATE', 7
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'ZINC PCA', 8
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'SODIUM HYDROXIDE', 9
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'CAPRYLYL GLYCOL', 10
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'CITRIC ACID', 11
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'SODIUM BENZOATE', 12
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'PHENOXYETHANOL', 13
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'Parfum', 14
) AS source_list
JOIN products AS p ON p.catalogue_key = source_list.product_key AND p.data_label = 'REAL'
JOIN ingredients AS i ON i.inci_name = source_list.inci
WHERE NOT EXISTS (
    SELECT 1 FROM product_ingredients AS existing
    WHERE existing.product_id = p.id AND existing.ingredient_id = i.id
);

INSERT INTO product_skin_types (product_id, skin_type, source_url, source_statement, checked_on)
SELECT p.id, s.skin_type, p.ingredient_source, s.statement, p.ingredient_source_checked_on
FROM (
    SELECT 'real-bioderma-sebium-foaming-gel-20261206' AS catalogue_key, 'combination' AS skin_type, 'Üretici: karma, yağlı ve akne eğilimli ciltler; günlük yüz ve vücut temizliği.' AS statement
    UNION ALL SELECT 'real-bioderma-sebium-foaming-gel-20261206', 'oily', 'Üretici: karma, yağlı ve akne eğilimli ciltler; günlük yüz ve vücut temizliği.'
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'combination', 'Üretici: karma, yağlı ve akne eğilimli ciltler; yoğun arındırıcı temizleyici.'
    UNION ALL SELECT 'real-bioderma-sebium-foaming-active-20261206', 'oily', 'Üretici: karma, yağlı ve akne eğilimli ciltler; yoğun arındırıcı temizleyici.'
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'normal', 'Üretici: normal ve yağlıya dönük ciltler; yüz ve vücut temizliği.'
    UNION ALL SELECT 'real-cerave-foaming-cleanser-20261206', 'oily', 'Üretici: normal ve yağlıya dönük ciltler; yüz ve vücut temizliği.'
    UNION ALL SELECT 'real-avene-cleanance-cleansing-gel-20261206', 'oily', 'Üretici: yağlı ve/veya akneye eğilimli ciltler.'
    UNION ALL SELECT 'real-lrp-effaclar-cleansing-200ml-20261206', 'oily', 'Üretici: yağlı ve akneye eğilimli ciltler.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-bioderma-sebium-foaming-gel-20261206', 'real-bioderma-sebium-foaming-active-20261206', 'real-cerave-foaming-cleanser-20261206', 'real-avene-cleanance-cleansing-gel-20261206', 'real-lrp-effaclar-cleansing-200ml-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
