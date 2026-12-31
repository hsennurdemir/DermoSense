-- Salt okunur kontroller. SAMPLE seed için beklenen sonuçlar: 10 / 20 / 50.
SELECT COUNT(*) AS sample_product_count FROM products
WHERE data_label = 'SAMPLE' AND catalogue_key LIKE 'sample-p%';
-- Sözlükteki aynı içerik REAL ve SAMPLE ürünlerde ortak kullanılabilir.
SELECT COUNT(DISTINCT pi.ingredient_id) AS sample_ingredient_count
FROM product_ingredients AS pi JOIN products AS p ON p.id = pi.product_id
WHERE p.data_label = 'SAMPLE' AND p.catalogue_key LIKE 'sample-p%';
SELECT COUNT(*) AS sample_product_ingredient_count
FROM product_ingredients AS pi JOIN products AS p ON p.id = pi.product_id
WHERE p.data_label = 'SAMPLE' AND p.catalogue_key LIKE 'sample-p%';

SELECT p.catalogue_key, p.name, p.data_label,
       GROUP_CONCAT(i.inci_name ORDER BY pi.ingredient_position SEPARATOR ', ') AS ingredients
FROM products AS p
JOIN product_ingredients AS pi ON pi.product_id = p.id
JOIN ingredients AS i ON i.id = pi.ingredient_id
WHERE p.data_label = 'SAMPLE' AND p.catalogue_key LIKE 'sample-p%'
GROUP BY p.id, p.catalogue_key, p.name, p.data_label
ORDER BY p.catalogue_key;
