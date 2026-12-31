-- Tamamı SAMPLE: kurgusal ürünler ve kurgusal içerik listeleri.
-- INCI adlarının varlığı bu kombinasyonların gerçek bir ürün formülü olduğunu göstermez.
-- Tıbbi öneri, gerçek ürün değerlendirmesi veya güvenlik listesi değildir.
-- Önce 001_schema.sql çalıştırılmalıdır. Sayısal ID varsayılmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'SAMPLE'),
('Glycerin', 'SAMPLE'),
('Coco-Glucoside', 'SAMPLE'),
('Panthenol', 'SAMPLE'),
('Citric Acid', 'SAMPLE'),
('Niacinamide', 'SAMPLE'),
('Squalane', 'SAMPLE'),
('Dimethicone', 'SAMPLE'),
('Parfum', 'SAMPLE'),
('Phenoxyethanol', 'SAMPLE'),
('Salicylic Acid', 'SAMPLE'),
('Ceramide NP', 'SAMPLE'),
('Cholesterol', 'SAMPLE'),
('Poloxamer 184', 'SAMPLE'),
('Caprylic/Capric Triglyceride', 'SAMPLE'),
('Allantoin', 'SAMPLE'),
('Sodium Hyaluronate', 'SAMPLE'),
('Cetearyl Alcohol', 'SAMPLE'),
('Tocopherol', 'SAMPLE'),
('Lactic Acid', 'SAMPLE')
AS incoming ON DUPLICATE KEY UPDATE inci_name = incoming.inci_name;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status, ingredient_source, data_label)
VALUES
('sample-p01', 'SAMPLE Nazik Yüz Temizleyici', 'Luma Lab', 'cleanser', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p02', 'SAMPLE Günlük Nemlendirici', 'Nera Care', 'moisturizer', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p03', 'SAMPLE Hafif Güneş Koruyucu', 'Solis Studio', 'sunscreen', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p04', 'SAMPLE Arındırıcı Yıkama Jeli', 'Luma Lab', 'cleanser', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p05', 'SAMPLE Bariyer Bakım Kremi', 'Nera Care', 'moisturizer', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p06', 'SAMPLE Misel Temizleme Suyu', 'Mira Skin', 'cleanser', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p07', 'SAMPLE Nem Serumu', 'Mira Skin', 'serum', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p08', 'SAMPLE Bakım Toniği', 'Luma Lab', 'toner', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p09', 'SAMPLE Gece Bakım Kremi', 'Nera Care', 'moisturizer', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE'),
('sample-p10', 'SAMPLE Günlük Bakım Serumu', 'Solis Studio', 'serum', 'complete', 'SAMPLE: kurgusal test listesi', 'SAMPLE')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

-- Liste sırası korunur. Her SAMPLE üründe 5 içerik bulunur.
INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, s.pos, 'SAMPLE'
FROM (
    SELECT 'sample-p01' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'sample-p01', 'Glycerin', 2
    UNION ALL SELECT 'sample-p01', 'Coco-Glucoside', 3
    UNION ALL SELECT 'sample-p01', 'Panthenol', 4
    UNION ALL SELECT 'sample-p01', 'Citric Acid', 5
    UNION ALL SELECT 'sample-p02', 'Aqua', 1
    UNION ALL SELECT 'sample-p02', 'Glycerin', 2
    UNION ALL SELECT 'sample-p02', 'Niacinamide', 3
    UNION ALL SELECT 'sample-p02', 'Squalane', 4
    UNION ALL SELECT 'sample-p02', 'Panthenol', 5
    UNION ALL SELECT 'sample-p03', 'Aqua', 1
    UNION ALL SELECT 'sample-p03', 'Glycerin', 2
    UNION ALL SELECT 'sample-p03', 'Dimethicone', 3
    UNION ALL SELECT 'sample-p03', 'Parfum', 4
    UNION ALL SELECT 'sample-p03', 'Phenoxyethanol', 5
    UNION ALL SELECT 'sample-p04', 'Aqua', 1
    UNION ALL SELECT 'sample-p04', 'Salicylic Acid', 2
    UNION ALL SELECT 'sample-p04', 'Glycerin', 3
    UNION ALL SELECT 'sample-p04', 'Parfum', 4
    UNION ALL SELECT 'sample-p04', 'Citric Acid', 5
    UNION ALL SELECT 'sample-p05', 'Aqua', 1
    UNION ALL SELECT 'sample-p05', 'Glycerin', 2
    UNION ALL SELECT 'sample-p05', 'Ceramide NP', 3
    UNION ALL SELECT 'sample-p05', 'Squalane', 4
    UNION ALL SELECT 'sample-p05', 'Cholesterol', 5
    UNION ALL SELECT 'sample-p06', 'Aqua', 1
    UNION ALL SELECT 'sample-p06', 'Glycerin', 2
    UNION ALL SELECT 'sample-p06', 'Poloxamer 184', 3
    UNION ALL SELECT 'sample-p06', 'Parfum', 4
    UNION ALL SELECT 'sample-p06', 'Panthenol', 5
    UNION ALL SELECT 'sample-p07', 'Aqua', 1
    UNION ALL SELECT 'sample-p07', 'Glycerin', 2
    UNION ALL SELECT 'sample-p07', 'Sodium Hyaluronate', 3
    UNION ALL SELECT 'sample-p07', 'Panthenol', 4
    UNION ALL SELECT 'sample-p07', 'Phenoxyethanol', 5
    UNION ALL SELECT 'sample-p08', 'Aqua', 1
    UNION ALL SELECT 'sample-p08', 'Glycerin', 2
    UNION ALL SELECT 'sample-p08', 'Allantoin', 3
    UNION ALL SELECT 'sample-p08', 'Lactic Acid', 4
    UNION ALL SELECT 'sample-p08', 'Parfum', 5
    UNION ALL SELECT 'sample-p09', 'Aqua', 1
    UNION ALL SELECT 'sample-p09', 'Caprylic/Capric Triglyceride', 2
    UNION ALL SELECT 'sample-p09', 'Cetearyl Alcohol', 3
    UNION ALL SELECT 'sample-p09', 'Squalane', 4
    UNION ALL SELECT 'sample-p09', 'Tocopherol', 5
    UNION ALL SELECT 'sample-p10', 'Aqua', 1
    UNION ALL SELECT 'sample-p10', 'Niacinamide', 2
    UNION ALL SELECT 'sample-p10', 'Glycerin', 3
    UNION ALL SELECT 'sample-p10', 'Allantoin', 4
    UNION ALL SELECT 'sample-p10', 'Phenoxyethanol', 5
) AS s
JOIN products AS p ON p.catalogue_key = s.product_key AND p.data_label = 'SAMPLE'
JOIN ingredients AS i ON i.inci_name = s.inci
WHERE NOT EXISTS (
    SELECT 1 FROM product_ingredients AS existing
    WHERE existing.product_id = p.id AND existing.ingredient_id = i.id
);

COMMIT;
