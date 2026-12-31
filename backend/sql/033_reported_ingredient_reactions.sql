-- Kullanıcı beyanını olumsuz ürün geçmişinden ayrı tutar.
-- Mevcut tablo varsa korunur; otomatik alerji/hassasiyet kaydı oluşturmaz.
-- Kullanıcı/ürün/içerik kayıtlarını silmez veya değiştirmez.
-- Önce USE dermosense; ile veritabanını seç.
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS allergies_sensitivities (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    ingredient_id BIGINT UNSIGNED NOT NULL,
    reaction_type ENUM('reported_allergy', 'reported_sensitivity') NOT NULL,
    note VARCHAR(1000) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    UNIQUE KEY uq_reactions_user_ingredient_type (user_id, ingredient_id, reaction_type),
    KEY idx_reactions_ingredient (ingredient_id),
    CONSTRAINT fk_reactions_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_reactions_ingredient FOREIGN KEY (ingredient_id) REFERENCES ingredients(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ortak içerikler, user_product_history ve product_ingredients üzerinden
-- sunucu tarafından hesaplanır. Bu tabloya kopyalanmaz.
SELECT COLUMN_NAME, COLUMN_TYPE FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='allergies_sensitivities'
ORDER BY ORDINAL_POSITION;
