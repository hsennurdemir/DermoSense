-- REAL katalog kaydı: üreticinin resmî sayfasında 2026-11-30 tarihinde görülen liste.
-- Kaynak: https://www.maruderm.com/urunler/karma-yagli-ciltlere-ozel-salisilik-asit-yuz-temizleme-jeli
-- Ambalaj/formül sürümü doğrulaması değildir; tıbbi uygunluk veya güvenlik değerlendirmesi yapmaz.
-- Önce 001_schema.sql ve gerekiyorsa 004_catalogue_source_metadata.sql çalıştırılmalıdır.
-- Tekrar çalıştırıldığında ürün veya eşleştirmeler çoğaltılmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('Glycerin', 'REAL'),
('Cocamidopropyl Betaine', 'REAL'),
('Lauryl Glucoside', 'REAL'),
('Sodium Lauryl Glucose Carboxylate', 'REAL'),
('Cocamide MIPA', 'REAL'),
('Salicylic Acid', 'REAL'),
('Panthenol', 'REAL'),
('Coco-Glucoside', 'REAL'),
('Chamomilla Recutita (Matricaria) Flower Extract', 'REAL'),
('Aloe Barbadensis (Aloe Vera) Leaf Extract', 'REAL'),
('Sodium PCA', 'REAL'),
('C12-15 Alkyl Benzoate', 'REAL'),
('Hydrolyzed Wheat Protein', 'REAL'),
('Hydrolyzed Soy Protein', 'REAL'),
('Hydrolyzed Corn Protein', 'REAL'),
('Tetrasodium EDTA', 'REAL'),
('Sodium Benzoate', 'REAL'),
('Potassium Sorbate', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

-- Aqua (Water), sözlükteki Aqua ile eşlenir; ham kaynak listesi ayrıca korunur.
INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES (
    'real-maruderm-salicylic-cleanser-400ml-20261130',
    'Karma ve Yağlı Ciltlere Özel Salisilik Asit Yüz Temizleme Jeli 400 ML',
    'Maruderm', 'cleanser', 'complete',
    'https://www.maruderm.com/urunler/karma-yagli-ciltlere-ozel-salisilik-asit-yuz-temizleme-jeli',
    '2026-11-30',
    'Aqua (Water), Glycerin, Cocamidopropyl Betaine, Lauryl Glucoside, Sodium Lauryl Glucose Carboxylate, Cocamide MIPA, Salicylic Acid, Panthenol, Coco-Glucoside, Chamomilla Recutita (Matricaria) Flower Extract, Aloe Barbadensis (Aloe Vera) Leaf Extract, Sodium PCA, C12-15 Alkyl Benzoate, Hydrolyzed Wheat Protein, Hydrolyzed Soy Protein, Hydrolyzed Corn Protein, Tetrasodium EDTA, Sodium Benzoate, Potassium Sorbate.',
    'REAL'
)
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'Glycerin', 2
    UNION ALL SELECT 'Cocamidopropyl Betaine', 3
    UNION ALL SELECT 'Lauryl Glucoside', 4
    UNION ALL SELECT 'Sodium Lauryl Glucose Carboxylate', 5
    UNION ALL SELECT 'Cocamide MIPA', 6
    UNION ALL SELECT 'Salicylic Acid', 7
    UNION ALL SELECT 'Panthenol', 8
    UNION ALL SELECT 'Coco-Glucoside', 9
    UNION ALL SELECT 'Chamomilla Recutita (Matricaria) Flower Extract', 10
    UNION ALL SELECT 'Aloe Barbadensis (Aloe Vera) Leaf Extract', 11
    UNION ALL SELECT 'Sodium PCA', 12
    UNION ALL SELECT 'C12-15 Alkyl Benzoate', 13
    UNION ALL SELECT 'Hydrolyzed Wheat Protein', 14
    UNION ALL SELECT 'Hydrolyzed Soy Protein', 15
    UNION ALL SELECT 'Hydrolyzed Corn Protein', 16
    UNION ALL SELECT 'Tetrasodium EDTA', 17
    UNION ALL SELECT 'Sodium Benzoate', 18
    UNION ALL SELECT 'Potassium Sorbate', 19
) AS source_list
JOIN ingredients AS i ON i.inci_name = source_list.inci
JOIN products AS p
  ON p.catalogue_key = 'real-maruderm-salicylic-cleanser-400ml-20261130'
 AND p.data_label = 'REAL'
WHERE NOT EXISTS (
    SELECT 1 FROM product_ingredients AS existing
    WHERE existing.product_id = p.id AND existing.ingredient_id = i.id
);

COMMIT;

-- Beklenen: tek REAL ürün, 19 içerik, kontrol tarihi 2026-11-30.
SELECT p.name, p.brand, p.data_label, p.ingredient_source_checked_on,
       COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p
JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key = 'real-maruderm-salicylic-cleanser-400ml-20261130'
GROUP BY p.id, p.name, p.brand, p.data_label, p.ingredient_source_checked_on;
