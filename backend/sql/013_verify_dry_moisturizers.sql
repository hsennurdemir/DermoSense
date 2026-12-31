-- Yüklemeden sonra kuru cilt nemlendiricilerini ve içerik sayılarını gösterir.
SELECT p.brand, p.name, COUNT(pi.ingredient_id) AS ingredient_count,
       p.ingredient_list_status, p.ingredient_source_checked_on
FROM products p
JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='dry'
LEFT JOIN product_ingredients pi ON pi.product_id=p.id
WHERE p.data_label='REAL' AND p.is_active=1 AND p.category='moisturizer'
GROUP BY p.id, p.brand, p.name, p.ingredient_list_status, p.ingredient_source_checked_on
ORDER BY p.brand, p.name;

SELECT COUNT(*) AS dry_moisturizer_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='dry'
WHERE p.data_label='REAL' AND p.is_active=1 AND p.category='moisturizer';
