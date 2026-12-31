-- Yağlı cilt grubundaki tüm temizleyiciler; yeni eklenen beş ürünle sınırlı değildir.
SELECT p.brand, p.name, COUNT(pi.ingredient_id) AS ingredient_count
FROM products p
JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='oily'
LEFT JOIN product_ingredients pi ON pi.product_id=p.id
WHERE p.category='cleanser' AND p.data_label='REAL' AND p.is_active=1
GROUP BY p.id, p.brand, p.name ORDER BY p.brand, p.name;

SELECT COUNT(*) AS oily_cleanser_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='oily'
WHERE p.category='cleanser' AND p.data_label='REAL' AND p.is_active=1;

SELECT COUNT(*) AS total_cleanser_count
FROM products WHERE category='cleanser' AND data_label='REAL' AND is_active=1;
