-- Yorum paylaşımı / özel geçmiş: mevcut satırları silmez. Tekrar çalıştırılabilir.
SET NAMES utf8mb4;

SET @ds_migration_sql = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='skin_profiles' AND column_name='sensitivity_level'), 'SELECT 1', 'ALTER TABLE skin_profiles ADD COLUMN sensitivity_level ENUM(''none'',''low'',''medium'',''high'') NULL DEFAULT NULL');
PREPARE ds_migration FROM @ds_migration_sql;
EXECUTE ds_migration;
DEALLOCATE PREPARE ds_migration;

SET @ds_migration_sql = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='reviews' AND column_name='sensitivity_level_at_review'), 'SELECT 1', 'ALTER TABLE reviews ADD COLUMN sensitivity_level_at_review ENUM(''none'',''low'',''medium'',''high'') NULL DEFAULT NULL');
PREPARE ds_migration FROM @ds_migration_sql;
EXECUTE ds_migration;
DEALLOCATE PREPARE ds_migration;

SET @ds_migration_sql = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='reviews' AND column_name='from_experience'), 'SELECT 1', 'ALTER TABLE reviews ADD COLUMN from_experience BOOLEAN NOT NULL DEFAULT FALSE');
PREPARE ds_migration FROM @ds_migration_sql;
EXECUTE ds_migration;
DEALLOCATE PREPARE ds_migration;

SET @ds_migration_sql = IF(EXISTS(SELECT 1 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='reviews' AND column_name='experience'), 'SELECT 1', 'ALTER TABLE reviews ADD COLUMN experience ENUM(''positive'',''negative'',''neutral'') NULL DEFAULT NULL');
PREPARE ds_migration FROM @ds_migration_sql;
EXECUTE ds_migration;
DEALLOCATE PREPARE ds_migration;
