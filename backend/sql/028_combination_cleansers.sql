-- 3 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: combination_cleansers_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('VITIS VINIFERA (GRAPE) FRUIT WATER', 'REAL'),
('DECYL GLUCOSIDE', 'REAL'),
('GLYCERIN', 'REAL'),
('SODIUM COCOYL GLUTAMATE', 'REAL'),
('SUCROSE COCOATE', 'REAL'),
('ACACIA SENEGAL GUM', 'REAL'),
('XANTHAN GUM', 'REAL'),
('PROPYLENE GLYCOL', 'REAL'),
('CITRIC ACID', 'REAL'),
('ALOE BARBADENSIS LEAF POWDER', 'REAL'),
('SALICYLIC ACID', 'REAL'),
('VITIS VINIFERA (GRAPE) JUICE', 'REAL'),
('SODIUM BENZOATE', 'REAL'),
('PELARGONIUM GRAVEOLENS FLOWER OIL', 'REAL'),
('MENTHA PIPERITA (PEPPERMINT) OIL', 'REAL'),
('CITRAL', 'REAL'),
('CYMBOPOGON CITRATUS LEAF OIL', 'REAL'),
('ROSMARINUS OFFICINALIS (ROSEMARY) LEAF OIL', 'REAL'),
('CITRONELLOL', 'REAL'),
('GERANIOL', 'REAL'),
('POTASSIUM SORBATE', 'REAL'),
('LINALOOL', 'REAL'),
('LAVANDULA HYBRIDA OIL', 'REAL'),
('MELISSA OFFICINALIS LEAF OIL', 'REAL'),
('DISODIUM COCOYL GLUTAMATE', 'REAL'),
('CAPRYLYL/CAPRYL GLUCOSIDE', 'REAL'),
('COCAMIDOPROPYL BETAINE', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('Parfum', 'REAL'),
('SODIUM PHYTATE', 'REAL'),
('CHAMOMILLA RECUTITA (MATRICARIA) FLOWER EXTRACT', 'REAL'),
('SALVIA OFFICINALIS (SAGE) LEAF EXTRACT', 'REAL'),
('Sodium Cocoamphoacetate', 'REAL'),
('Propylene Glycol', 'REAL'),
('Sodium Laureth Sulfate', 'REAL'),
('Sodium Chloride', 'REAL'),
('Citric Acid', 'REAL'),
('Salicylic Acid', 'REAL'),
('Maris Sal', 'REAL'),
('Niacinamide', 'REAL'),
('Sodium Benzoate', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-caudalie-vinopure-cleanser-75ml-20261206', 'Vinopure Arındırıcı Temizleme Jeli 75 mL', 'Caudalie', 'cleanser', 'complete', 'https://tr.caudalie.com/p/505R1C/salisilik-asit-arindirici-temizleme-jeli-vinopure-505r1c.html', '2026-12-06', 'AQUA/WATER/EAU, VITIS VINIFERA (GRAPE) FRUIT WATER*, DECYL GLUCOSIDE, GLYCERIN, SODIUM COCOYL GLUTAMATE, SUCROSE COCOATE, ACACIA SENEGAL GUM, XANTHAN GUM, PROPYLENE GLYCOL, CITRIC ACID, ALOE BARBADENSIS LEAF POWDER*, SALICYLIC ACID, VITIS VINIFERA (GRAPE) JUICE*, SODIUM BENZOATE, PELARGONIUM GRAVEOLENS FLOWER OIL*, MENTHA PIPERITA (PEPPERMINT) OIL*, CITRAL, CYMBOPOGON CITRATUS LEAF OIL*, ROSMARINUS OFFICINALIS (ROSEMARY) LEAF OIL*, CITRONELLOL, GERANIOL, POTASSIUM SORBATE, LINALOOL, LAVANDULA HYBRIDA OIL*, MELISSA OFFICINALIS LEAF OIL*.
Formula code: 303/002
Source note: Yıldızlar organik tarım dipnotudur; içerik adından çıkarıldı, ham listede korundu.', 'REAL'),
('real-caudalie-vinoclean-foam-150ml-20261206', 'Vinoclean Temizleme Köpüğü 150 mL', 'Caudalie', 'cleanser', 'complete', 'https://tr.caudalie.com/p/307C/vinoclean-temizleme-kopugu-307c.html', '2026-12-06', 'AQUA/WATER/EAU, DISODIUM COCOYL GLUTAMATE, GLYCERIN, VITIS VINIFERA (GRAPE) FRUIT WATER, CAPRYLYL/CAPRYL GLUCOSIDE, COCAMIDOPROPYL BETAINE, CAPRYLYL GLYCOL, PARFUM (FRAGRANCE), CITRIC ACID, POTASSIUM SORBATE, SODIUM PHYTATE, VITIS VINIFERA (GRAPE) JUICE, LINALOOL, CHAMOMILLA RECUTITA (MATRICARIA) FLOWER EXTRACT, SALVIA OFFICINALIS (SAGE) LEAF EXTRACT, SODIUM BENZOATE.
Formula code: 263/035
Source note: 307C sayfasındaki 263/035 formülü kullanıldı; eski koleksiyon 263/025 formülüyle karıştırılmadı.', 'REAL'),
('real-nivea-derma-clear-cleanser-150ml-20261206', 'Derma Skin Clear Yüz Temizleme Jeli 150 mL', 'Nivea', 'cleanser', 'complete', 'https://www.nivea.com.tr/urunler/nivea-derma-skin-clear-yuez-temizleme-jeli-40059009743960082.html', '2026-12-06', 'Aqua, Sodium Cocoamphoacetate, Propylene Glycol, Sodium Laureth Sulfate, Sodium Chloride, Citric Acid, Salicylic Acid, Maris Sal, Niacinamide, Sodium Benzoate
Source note: Üretici ürün numarası: 98755-08200-03. INCI ürün sayfasından, karma/yağlı cilt sınıflaması NIVEA Türkiye resmî videosundan alındı.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'VITIS VINIFERA (GRAPE) FRUIT WATER', 2
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'DECYL GLUCOSIDE', 3
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'GLYCERIN', 4
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'SODIUM COCOYL GLUTAMATE', 5
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'SUCROSE COCOATE', 6
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'ACACIA SENEGAL GUM', 7
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'XANTHAN GUM', 8
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'PROPYLENE GLYCOL', 9
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'CITRIC ACID', 10
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'ALOE BARBADENSIS LEAF POWDER', 11
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'SALICYLIC ACID', 12
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'VITIS VINIFERA (GRAPE) JUICE', 13
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'SODIUM BENZOATE', 14
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'PELARGONIUM GRAVEOLENS FLOWER OIL', 15
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'MENTHA PIPERITA (PEPPERMINT) OIL', 16
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'CITRAL', 17
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'CYMBOPOGON CITRATUS LEAF OIL', 18
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'ROSMARINUS OFFICINALIS (ROSEMARY) LEAF OIL', 19
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'CITRONELLOL', 20
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'GERANIOL', 21
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'POTASSIUM SORBATE', 22
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'LINALOOL', 23
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'LAVANDULA HYBRIDA OIL', 24
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'MELISSA OFFICINALIS LEAF OIL', 25
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'DISODIUM COCOYL GLUTAMATE', 2
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'GLYCERIN', 3
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'VITIS VINIFERA (GRAPE) FRUIT WATER', 4
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'CAPRYLYL/CAPRYL GLUCOSIDE', 5
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'COCAMIDOPROPYL BETAINE', 6
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'CAPRYLYL GLYCOL', 7
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'Parfum', 8
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'CITRIC ACID', 9
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'POTASSIUM SORBATE', 10
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'SODIUM PHYTATE', 11
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'VITIS VINIFERA (GRAPE) JUICE', 12
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'LINALOOL', 13
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'CHAMOMILLA RECUTITA (MATRICARIA) FLOWER EXTRACT', 14
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'SALVIA OFFICINALIS (SAGE) LEAF EXTRACT', 15
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'SODIUM BENZOATE', 16
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Sodium Cocoamphoacetate', 2
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Propylene Glycol', 3
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Sodium Laureth Sulfate', 4
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Sodium Chloride', 5
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Citric Acid', 6
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Salicylic Acid', 7
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Maris Sal', 8
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Niacinamide', 9
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'Sodium Benzoate', 10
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
    SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206' AS catalogue_key, 'combination' AS skin_type, 'Üretici: karma yağlı cilt.' AS statement
    UNION ALL SELECT 'real-caudalie-vinopure-cleanser-75ml-20261206', 'oily', 'Üretici: karma yağlı cilt.'
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'normal', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'dry', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'combination', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-caudalie-vinoclean-foam-150ml-20261206', 'oily', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'combination', 'NIVEA Türkiye resmî ürün videosu: yağlı ve karma ciltler için. https://www.youtube.com/watch?v=b4P21Qqo4o8'
    UNION ALL SELECT 'real-nivea-derma-clear-cleanser-150ml-20261206', 'oily', 'NIVEA Türkiye resmî ürün videosu: yağlı ve karma ciltler için. https://www.youtube.com/watch?v=b4P21Qqo4o8'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-caudalie-vinopure-cleanser-75ml-20261206', 'real-caudalie-vinoclean-foam-150ml-20261206', 'real-nivea-derma-clear-cleanser-150ml-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
