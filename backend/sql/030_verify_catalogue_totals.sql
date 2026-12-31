-- Salt okunur kontrol: aktif REAL ürünler. SAMPLE kayıtlar sayılmaz.
-- Çoklu cilt etiketi olan ürün, ilgili her grupta bir kez sayılır.
SET NAMES utf8mb4;

SELECT
    skin.label AS cilt_tipi,
    COUNT(DISTINCT CASE WHEN p.category='moisturizer' THEN p.id END) AS nemlendirici,
    COUNT(DISTINCT CASE WHEN p.category='cleanser' THEN p.id END) AS temizleyici,
    COUNT(DISTINCT CASE WHEN p.category='sunscreen' THEN p.id END) AS gunes_koruyucu
FROM (
    SELECT 'dry' AS code, 'Kuru' AS label, 1 AS sort_order
    UNION ALL SELECT 'oily', 'Yağlı', 2
    UNION ALL SELECT 'combination', 'Karma', 3
) AS skin
LEFT JOIN product_skin_types s ON s.skin_type=skin.code
LEFT JOIN products p ON p.id=s.product_id AND p.data_label='REAL' AND p.is_active=1
GROUP BY skin.code, skin.label, skin.sort_order
ORDER BY skin.sort_order;

-- Üç gruptaki benzersiz ürün sayısı: ortak ürünleri tekrar saymaz.
SELECT COUNT(DISTINCT p.id) AS benzersiz_urun_sayisi
FROM products p
JOIN product_skin_types s ON s.product_id=p.id
WHERE p.data_label='REAL' AND p.is_active=1
  AND s.skin_type IN ('dry','oily','combination')
  AND p.category IN ('moisturizer','cleanser','sunscreen');
