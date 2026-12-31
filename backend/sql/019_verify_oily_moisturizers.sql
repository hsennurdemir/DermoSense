-- 018_oily_moisturizers.sql sonrasında çalıştırılır.
SELECT p.brand, p.name, COUNT(pi.ingredient_id) AS ingredient_count,
       p.ingredient_list_status, p.ingredient_source_checked_on
FROM products p
JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='oily'
LEFT JOIN product_ingredients pi ON pi.product_id=p.id
WHERE p.data_label='REAL' AND p.is_active=1 AND p.category='moisturizer'
GROUP BY p.id, p.brand, p.name, p.ingredient_list_status, p.ingredient_source_checked_on
ORDER BY p.brand, p.name;

SELECT COUNT(*) AS oily_moisturizer_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='oily'
WHERE p.data_label='REAL' AND p.is_active=1 AND p.category='moisturizer';

-- Tüm cilt tipli ürünler birden fazla grupta sayılabilir; ürün kaydı çoğaltılmaz.
SELECT s.skin_type, COUNT(*) AS moisturizer_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id
WHERE p.data_label='REAL' AND p.is_active=1 AND p.category='moisturizer'
GROUP BY s.skin_type ORDER BY s.skin_type;
