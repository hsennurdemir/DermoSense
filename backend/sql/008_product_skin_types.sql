-- Ürünün üretici tarafından belirtilen hedef cilt tipleri.
-- Bu ilişki kişisel uygunluk, hassasiyet seviyesi veya güvenlik garantisi değildir.
CREATE TABLE IF NOT EXISTS product_skin_types (
    product_id BIGINT UNSIGNED NOT NULL,
    skin_type ENUM('combination', 'oily', 'dry', 'normal') NOT NULL,
    source_url VARCHAR(500) NOT NULL,
    source_statement VARCHAR(500) NOT NULL,
    checked_on DATE NOT NULL,
    PRIMARY KEY (product_id, skin_type),
    KEY idx_product_skin_types_reverse (skin_type, product_id),
    CONSTRAINT fk_product_skin_types_product FOREIGN KEY (product_id)
        REFERENCES products(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Yalnızca açıkça belirtilen cilt tipleri. Hassasiyet bir cilt tipi olarak kullanılmaz.
INSERT INTO product_skin_types
(product_id, skin_type, source_url, source_statement, checked_on)
SELECT p.id, claims.skin_type, p.ingredient_source, claims.source_statement,
       p.ingredient_source_checked_on
FROM (
    SELECT 'real-maruderm-salicylic-cleanser-400ml-20261130' AS catalogue_key,
           'combination' AS skin_type, 'Üretici: karma ve yağlı cilt tipleri.' AS source_statement
    UNION ALL SELECT 'real-maruderm-salicylic-cleanser-400ml-20261130', 'oily', 'Üretici: karma ve yağlı cilt tipleri.'
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'combination', 'Üretici: günlük nazik temizleyici arayan tüm cilt tipleri.'
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'oily', 'Üretici: günlük nazik temizleyici arayan tüm cilt tipleri.'
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'dry', 'Üretici: günlük nazik temizleyici arayan tüm cilt tipleri.'
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'normal', 'Üretici: günlük nazik temizleyici arayan tüm cilt tipleri.'
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'dry', 'Üretici: kuru ve normal ciltler.'
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'normal', 'Üretici: kuru ve normal ciltler.'
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'combination', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'oily', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'dry', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'normal', 'Üretici: tüm cilt tipleri.'
) AS claims
JOIN products AS p ON p.catalogue_key = claims.catalogue_key
WHERE p.data_label = 'REAL' AND p.is_active = 1
  AND NOT EXISTS (
      SELECT 1 FROM product_skin_types AS existing
      WHERE existing.product_id = p.id AND existing.skin_type = claims.skin_type
  );
