-- 016_dry_sunscreens.sql sonrasında kuru cilt güneş koruyucularını kontrol eder.
SELECT p.brand, p.name, COUNT(pi.ingredient_id) AS ingredient_count,
       p.ingredient_list_status, p.ingredient_source_checked_on
FROM products p
JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='dry'
LEFT JOIN product_ingredients pi ON pi.product_id=p.id
WHERE p.data_label='REAL' AND p.is_active=1 AND p.category='sunscreen'
GROUP BY p.id, p.brand, p.name, p.ingredient_list_status, p.ingredient_source_checked_on
ORDER BY p.brand, p.name;

SELECT COUNT(*) AS dry_sunscreen_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='dry'
WHERE p.data_label='REAL' AND p.is_active=1 AND p.category='sunscreen';

SELECT COUNT(*) AS total_sunscreen_count
FROM products WHERE data_label='REAL' AND is_active=1 AND category='sunscreen';

-- Önceki nemlendirici ve temizleyici dosyaları da yüklenmişse her kategori 10 olur.
SELECT p.category, COUNT(*) AS dry_product_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='dry'
WHERE p.data_label='REAL' AND p.is_active=1
  AND p.category IN ('moisturizer','cleanser','sunscreen')
GROUP BY p.category ORDER BY p.category;
