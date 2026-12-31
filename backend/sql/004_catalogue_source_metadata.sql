-- 001 daha önce çalıştırılmışsa, kaynak tarihi ve orijinal INCI alanlarını ekler.
-- Seçili veritabanı dermosense olmalıdır. Yeniden çalıştırılabilir; veri silmez.
SET @ddl = IF(
    EXISTS(SELECT 1 FROM information_schema.columns
           WHERE table_schema = DATABASE() AND table_name = 'products'
             AND column_name = 'ingredient_source_checked_on'),
    'SELECT ''Kaynak tarihi alanı zaten var'' AS migration_status',
    'ALTER TABLE products ADD COLUMN ingredient_source_checked_on DATE NULL AFTER ingredient_source'
);
PREPARE migration FROM @ddl;
EXECUTE migration;
DEALLOCATE PREPARE migration;

SET @ddl = IF(
    EXISTS(SELECT 1 FROM information_schema.columns
           WHERE table_schema = DATABASE() AND table_name = 'products'
             AND column_name = 'ingredient_source_inci'),
    'SELECT ''Orijinal INCI alanı zaten var'' AS migration_status',
    'ALTER TABLE products ADD COLUMN ingredient_source_inci TEXT NULL AFTER ingredient_source_checked_on'
);
PREPARE migration FROM @ddl;
EXECUTE migration;
DEALLOCATE PREPARE migration;
