-- DermoSense / Adım 1: MySQL 8.4+ ve InnoDB.
-- Önce seçili veritabanını kontrol et: SELECT DATABASE();
-- Kullanıcı verilerini silmez. Mevcut farklı bir şemayı dönüştüren migration değildir.
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    email VARCHAR(254) NOT NULL,
    password_hash VARCHAR(255) NOT NULL COMMENT 'Sadece backend tarafından üretilen parola özeti',
    display_name VARCHAR(80) NOT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    UNIQUE KEY uq_users_email (email),
    CONSTRAINT chk_users_display_name CHECK (CHAR_LENGTH(TRIM(display_name)) BETWEEN 1 AND 80),
    CONSTRAINT chk_users_password_hash CHECK (CHAR_LENGTH(password_hash) > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS skin_profiles (
    user_id BIGINT UNSIGNED NOT NULL,
    skin_type ENUM('combination', 'oily', 'dry', 'normal') NOT NULL,
    is_sensitive BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (user_id),
    KEY idx_profiles_skin_sensitivity (skin_type, is_sensitive),
    CONSTRAINT fk_profiles_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT chk_profiles_sensitive CHECK (is_sensitive IN (0, 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS ingredients (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    inci_name VARCHAR(150) NOT NULL,
    data_label ENUM('SAMPLE', 'REAL') NOT NULL DEFAULT 'SAMPLE',
    PRIMARY KEY (id),
    UNIQUE KEY uq_ingredients_inci_name (inci_name),
    CONSTRAINT chk_ingredients_name CHECK (CHAR_LENGTH(TRIM(inci_name)) > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Alerji ve hassasiyet aynı ilişki tablosunda, ayrı türlerle tutulur.
-- Bu kayıtlar kullanıcı beyanıdır; uygulama tarafından konulmuş teşhis değildir.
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

CREATE TABLE IF NOT EXISTS products (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    catalogue_key VARCHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    name VARCHAR(160) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    category ENUM('cleanser', 'moisturizer', 'sunscreen', 'serum', 'toner') NOT NULL,
    ingredient_list_status ENUM('complete', 'incomplete', 'unknown') NOT NULL DEFAULT 'unknown',
    ingredient_source VARCHAR(500) NULL,
    ingredient_source_checked_on DATE NULL,
    ingredient_source_inci TEXT NULL COMMENT 'Kaynakta görülen orijinal içerik listesi',
    data_label ENUM('SAMPLE', 'REAL') NOT NULL DEFAULT 'SAMPLE',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    UNIQUE KEY uq_products_catalogue_key (catalogue_key),
    KEY idx_products_name (name),
    KEY idx_products_brand_name (brand, name),
    KEY idx_products_category_active (category, is_active),
    CONSTRAINT chk_products_name CHECK (CHAR_LENGTH(TRIM(name)) > 0),
    CONSTRAINT chk_products_brand CHECK (CHAR_LENGTH(TRIM(brand)) > 0),
    CONSTRAINT chk_products_active CHECK (is_active IN (0, 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS product_ingredients (
    product_id BIGINT UNSIGNED NOT NULL,
    ingredient_id BIGINT UNSIGNED NOT NULL,
    ingredient_position SMALLINT UNSIGNED NOT NULL,
    data_label ENUM('SAMPLE', 'REAL') NOT NULL DEFAULT 'SAMPLE',
    PRIMARY KEY (product_id, ingredient_id),
    UNIQUE KEY uq_product_ingredient_position (product_id, ingredient_position),
    KEY idx_product_ingredients_reverse (ingredient_id, product_id),
    CONSTRAINT fk_product_ingredients_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    CONSTRAINT fk_product_ingredients_ingredient FOREIGN KEY (ingredient_id) REFERENCES ingredients(id) ON DELETE RESTRICT,
    CONSTRAINT chk_ingredient_position CHECK (ingredient_position > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS reviews (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    product_id BIGINT UNSIGNED NOT NULL,
    rating TINYINT UNSIGNED NOT NULL,
    comment TEXT NOT NULL,
    skin_type_at_review ENUM('combination', 'oily', 'dry', 'normal') NOT NULL,
    is_sensitive_at_review BOOLEAN NOT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    UNIQUE KEY uq_reviews_user_product (user_id, product_id),
    KEY idx_reviews_product_recent (product_id, created_at, id),
    KEY idx_reviews_product_skin_recent (product_id, skin_type_at_review, created_at, id),
    CONSTRAINT fk_reviews_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT,
    CONSTRAINT chk_reviews_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT chk_reviews_comment CHECK (CHAR_LENGTH(TRIM(comment)) BETWEEN 1 AND 4000),
    CONSTRAINT chk_reviews_sensitive CHECK (is_sensitive_at_review IN (0, 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Özel geçmiş: bir ürünün mevcut kişisel deneyim kaydı. Kullanıcı/ürün başına tek kayıt.
-- Yorumlar bağımsızdır; özel notlar otomatik olarak reviews tablosuna kopyalanmaz.
CREATE TABLE IF NOT EXISTS user_product_history (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    product_id BIGINT UNSIGNED NOT NULL,
    experience ENUM('positive', 'negative', 'neutral') NOT NULL,
    private_note TEXT NULL,
    used_from DATE NULL,
    used_until DATE NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    UNIQUE KEY uq_history_user_product (user_id, product_id),
    KEY idx_history_user_experience (user_id, experience, product_id),
    KEY idx_history_user_recent (user_id, updated_at, id),
    KEY idx_history_product (product_id),
    CONSTRAINT fk_history_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_history_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT,
    CONSTRAINT chk_history_note CHECK (private_note IS NULL OR CHAR_LENGTH(private_note) <= 4000),
    CONSTRAINT chk_history_dates CHECK (used_from IS NULL OR used_until IS NULL OR used_until >= used_from)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
