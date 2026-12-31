-- Yağlı cilt grubundaki tüm güneş koruyucuları; önceki kayıtlar da dahildir.
SELECT p.brand, p.name, COUNT(pi.ingredient_id) AS ingredient_count
FROM products p
JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='oily'
LEFT JOIN product_ingredients pi ON pi.product_id=p.id
WHERE p.category='sunscreen' AND p.data_label='REAL' AND p.is_active=1
GROUP BY p.id, p.brand, p.name ORDER BY p.brand, p.name;

SELECT COUNT(*) AS oily_sunscreen_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='oily'
WHERE p.category='sunscreen' AND p.data_label='REAL' AND p.is_active=1;

-- Yağlı cilt kategorilerinin her birindeki hedef 10'dur.
SELECT p.category, COUNT(*) AS oily_product_count
FROM products p JOIN product_skin_types s ON s.product_id=p.id AND s.skin_type='oily'
WHERE p.data_label='REAL' AND p.is_active=1
GROUP BY p.category ORDER BY p.category;
