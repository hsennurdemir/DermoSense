-- Kalıcı internet görselleri. Mevcut ürünleri, yorumları veya geçmişi değiştirmez.
CREATE TABLE IF NOT EXISTS product_image_assets (
  product_id BIGINT UNSIGNED NOT NULL,
  image_bytes MEDIUMBLOB NOT NULL,
  mime_type VARCHAR(20) CHARACTER SET ascii NOT NULL,
  source_page VARCHAR(1000) NOT NULL,
  source_image VARCHAR(2000) NOT NULL,
  sha256 CHAR(64) CHARACTER SET ascii NOT NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (product_id),
  CONSTRAINT fk_image_asset_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
  CONSTRAINT chk_image_asset_size CHECK (OCTET_LENGTH(image_bytes) BETWEEN 12 AND 1048576),
  CONSTRAINT chk_image_asset_mime CHECK (mime_type IN ('image/jpeg','image/png','image/webp'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
