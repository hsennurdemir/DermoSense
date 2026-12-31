-- Google ile giriş: mevcut kullanıcılar, yorumlar ve geçmiş korunur.
-- Seçili veritabanı dermosense olmalıdır. Yönetici hesabıyla çalıştırılır.
-- NULL, Google ile oluşturulan hesabın yerel bir parolası olmadığını ifade eder.
-- Mevcut parola özetleri değiştirilmez. Mevcut CHECK NULL değerini kabul eder.
ALTER TABLE users MODIFY COLUMN password_hash VARCHAR(255) NULL
  COMMENT 'Yerel parola özeti; yalnızca Google hesabı kullanılıyorsa NULL';

CREATE TABLE IF NOT EXISTS google_identities (
  user_id BIGINT UNSIGNED NOT NULL,
  google_subject VARCHAR(255) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (user_id),
  UNIQUE KEY uq_google_subject (google_subject),
  CONSTRAINT fk_google_identity_user FOREIGN KEY (user_id)
    REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
