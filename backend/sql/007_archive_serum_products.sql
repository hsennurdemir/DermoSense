-- Önceki 006 paketini yükleyenler için: yalnızca o paketteki 3 serum arşivlenir.
-- Yeni paket serum içermez. Ürün/yorum/geçmiş/içerik kayıtları silinmez.
-- Katalog endpoint'i aktif ürünler için WHERE is_active = 1 kullanmalıdır.
UPDATE products
SET is_active = 0
WHERE data_label = 'REAL' AND category = 'serum'
  AND catalogue_key IN (
      'real-maruderm-retinol-serum-30ml-20261130',
      'real-maruderm-hyal-collagen-serum-30ml-20261130',
      'real-maruderm-arbutin-serum-30ml-20261130'
  );

SELECT COUNT(*) AS aktif_gercek_urun_sayisi
FROM products WHERE data_label = 'REAL' AND is_active = 1;
