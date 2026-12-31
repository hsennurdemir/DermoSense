-- Mevcut doğrulanmış katalog: 7 aktif REAL ürün. 120 eşleşme hedefinin tamamı değildir.
-- Çalıştırma: mysql> SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/009_load_current_catalogue.sql;
-- CREATE TABLE yetkisi olan hesapla, MySQL istemcisinden çalıştırılmalıdır.
USE dermosense;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/001_schema.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/004_catalogue_source_metadata.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/005_real_maruderm_product.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/006_real_catalogue_batch.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/007_archive_serum_products.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/008_product_skin_types.sql;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.data_label = 'REAL' AND p.is_active = 1
GROUP BY p.id, p.name, p.category, p.data_label
ORDER BY p.category, p.name;

SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/010_catalogue_coverage.sql;
