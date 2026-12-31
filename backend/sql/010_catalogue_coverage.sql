-- Her cilt tipi ve kategori için 10 ürün hedefi: toplam 120 ilişki.
-- Aynı ürün, resmî kaynağı açıkça belirtiyorsa birden fazla cilt tipine bağlanabilir.
WITH skin_types AS (
    SELECT 'combination' AS skin_type, 'Karma' AS skin_label
    UNION ALL SELECT 'oily', 'Yağlı'
    UNION ALL SELECT 'dry', 'Kuru'
    UNION ALL SELECT 'normal', 'Normal'
), categories AS (
    SELECT 'cleanser' AS category, 'Yüz temizleyici' AS category_label
    UNION ALL SELECT 'moisturizer', 'Nemlendirici'
    UNION ALL SELECT 'sunscreen', 'Güneş koruyucu'
)
SELECT st.skin_label AS cilt_tipi, c.category_label AS kategori,
       COUNT(DISTINCT p.id) AS mevcut, 10 AS hedef,
       GREATEST(10 - COUNT(DISTINCT p.id), 0) AS eksik
FROM skin_types AS st CROSS JOIN categories AS c
LEFT JOIN product_skin_types AS pst ON pst.skin_type = st.skin_type
LEFT JOIN products AS p ON p.id = pst.product_id AND p.category = c.category
                      AND p.data_label = 'REAL' AND p.is_active = 1
GROUP BY st.skin_type, st.skin_label, c.category, c.category_label
ORDER BY st.skin_label, c.category_label;

-- Bu ürünler genel katalogdadır; henüz dört cilt tipinden birine atanmış değildir.
SELECT p.name AS cilt_tipi_henuz_dogrulanmamis_urun
FROM products AS p
WHERE p.data_label = 'REAL' AND p.is_active = 1
  AND NOT EXISTS (SELECT 1 FROM product_skin_types AS pst WHERE pst.product_id = p.id);
