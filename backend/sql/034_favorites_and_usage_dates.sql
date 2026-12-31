-- Favoriler ve isteğe bağlı kullanım tarihleri; mevcut kayıtları silmez.
SET NAMES utf8mb4;

SET @ds_migration_sql = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='user_product_history' AND column_name='is_ongoing'), 'SELECT 1', 'ALTER TABLE user_product_history ADD COLUMN is_ongoing BOOLEAN NULL DEFAULT NULL');
PREPARE ds_migration FROM @ds_migration_sql;
EXECUTE ds_migration;
DEALLOCATE PREPARE ds_migration;

SET @ds_migration_sql = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='reviews' AND column_name='usage_days'), 'SELECT 1', 'ALTER TABLE reviews ADD COLUMN usage_days INT UNSIGNED NULL DEFAULT NULL');
PREPARE ds_migration FROM @ds_migration_sql;
EXECUTE ds_migration;
DEALLOCATE PREPARE ds_migration;

SET @ds_migration_sql = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='reviews' AND column_name='usage_ongoing'), 'SELECT 1', 'ALTER TABLE reviews ADD COLUMN usage_ongoing BOOLEAN NULL DEFAULT NULL');
PREPARE ds_migration FROM @ds_migration_sql;
EXECUTE ds_migration;
DEALLOCATE PREPARE ds_migration;

CREATE TABLE IF NOT EXISTS user_favorites (
    user_id BIGINT UNSIGNED NOT NULL,
    product_id BIGINT UNSIGNED NOT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    PRIMARY KEY (user_id,product_id),
    KEY idx_favorites_user_recent (user_id,created_at,product_id),
    KEY idx_favorites_product (product_id),
    CONSTRAINT fk_favorites_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_favorites_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
