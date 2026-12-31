-- Karma cilt grubunun tamamını gösterir; yeni üç ürünle sınırlı değildir.
SELECT p.brand, p.name, COUNT(pi.ingredient_id) AS ingredient_count
FROM products p
JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='combination'
LEFT JOIN product_ingredients pi ON pi.product_id=p.id
WHERE p.category='moisturizer' AND p.data_label='REAL' AND p.is_active=1
GROUP BY p.id, p.brand, p.name ORDER BY p.brand, p.name;

SELECT COUNT(*) AS combination_moisturizer_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='combination'
WHERE p.category='moisturizer' AND p.data_label='REAL' AND p.is_active=1;
