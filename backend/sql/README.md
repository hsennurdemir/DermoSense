# DermoSense MySQL şeması — Adım 1

## Çalıştırma

MySQL'e tablo oluşturma yetkisi olan hesapla giriş yap. Uygulama hesabı DDL yetkisine sahip değildir.
Mevcut veritabanında `USE dermosense;` çalıştır, ardından:

```sql
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/001_schema.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/002_sample_products.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/003_check_sample_data.sql;
```

CREATE dosyası veri silmez. Var olan, farklı yapıdaki tabloları otomatik güncellemez;
ilerideki yapısal değişiklikler ayrı migration dosyalarıyla yapılmalıdır.
Seed aynı şemada tekrar çalıştırılabilir; kullanıcıları, yorumları veya kişisel geçmişi doldurmaz.
SAMPLE adları ve listeleri gerçek ürün formüllerini temsil etmez.

## İlişkiler ve anahtarlar

| Tablo | Birincil anahtar | Yabancı anahtarlar ve ilişki |
|---|---|---|
| users | id | Kullanıcı ve parola özeti. email benzersiz. |
| skin_profiles | user_id | users.id: kullanıcı başına en fazla bir profil. |
| ingredients | id | inci_name benzersiz; içerik sözlüğü. |
| allergies_sensitivities | id | users.id ve ingredients.id: kullanıcı–içerik çoktan çoğa. |
| products | id | catalogue_key benzersiz, otomatik ID'ye bağımlı olmayan katalog kodu. |
| product_ingredients | (product_id, ingredient_id) | products.id ve ingredients.id: ürün–içerik çoktan çoğa. |
| reviews | id | users.id ve products.id: kullanıcı ve ürün başına bir yorum/puan. |
| user_product_history | id | users.id ve products.id: kullanıcı ve ürün başına bir özel deneyim kaydı. |

```mermaid
erDiagram
    users ||--o| skin_profiles : has
    users ||--o{ allergies_sensitivities : reports
    ingredients ||--o{ allergies_sensitivities : referenced_by
    products ||--o{ product_ingredients : contains
    ingredients ||--o{ product_ingredients : appears_in
    users ||--o{ reviews : writes
    products ||--o{ reviews : receives
    users ||--o{ user_product_history : privately_records
    products ||--o{ user_product_history : recorded_in
```

## Önemli tasarım kararları

- Alerji ve hassasiyet `allergies_sensitivities` içinde `reported_allergy` ve
  `reported_sensitivity` türleriyle ayrılır. Bunlar kullanıcı beyanıdır; teşhis değildir.
  Bu adımda yalnızca içerik sözlüğündeki maddelerle ilişki kurulabilir.
- Kullanıcı başına aynı ürüne tek yorum verilir; sonraki değişiklikte mevcut yorum güncellenir.
  Puan 1–5 arasında tam sayıdır; yorum metni 1–4000 karakterdir.
- Yorum anındaki cilt tipi ve hassasiyet bilgisi yorumda anlık kopya olarak saklanır.
  Sonraki profil değişikliği eski deneyimin bağlamını değiştirmez.
  Bu değerleri backend, oturumdaki kullanıcının profilinden almalıdır.
- Kişisel geçmişte olumlu, olumsuz veya nötr deneyim ve isteğe bağlı kullanım tarihleri vardır.
  Bu tablo bir olay günlüğü değildir; ürün başına mevcut deneyimi tutar.
- Özel not ile herkese açık yorum ayrı kayıtlardır. Not kaydetmek otomatik paylaşım yapmaz.
- İçerik sırası `ingredient_position` ile tutulur. Oran veya alerji olasılığı hesaplanmaz.
- `ingredient_list_status` eksik/bilinmeyen listeleri ayırır. İleride karşılaştırma endpoint'i
  eksik listeyle değerlendirme üretmemelidir. SAMPLE complete yalnızca kurgusal test listesinin
  kendi içinde tamamlandığını belirtir.
- Ürün katalog kaydı güncel formülü temsil eder. Gerçek ürünlerde formül sürümleri izlenecekse
  sonraki aşamada sürüm tablosu gerekir; şema geçmiş formülleri dondurmaz.
- Kullanıcı silindiğinde bağlı kişisel kayıtlar CASCADE ile silinir. Yorum/geçmişte kullanılan
  ürünün silinmesi RESTRICT ile engellenir; katalogdan kaldırmak için is_active=0 kullanılabilir.

## İndeksler

- `users(email)` ve `ingredients(inci_name)`: benzersiz arama.
- `skin_profiles(skin_type, is_sensitive)`: benzer profil seçimi.
- `allergies_sensitivities(user_id, ingredient_id, reaction_type)`: yinelenen beyanları önler;
  ingredient_id indeksi ters ilişkiyi destekler.
- `products(name)`, `(brand, name)`, `(category, is_active)`: isim/marka ve kategori sorguları.
  Baştan eşleşen `LIKE 'ad%'` sorguları indeks kullanabilir; `LIKE '%ad%'` için aynı hız beklenmemelidir.
- `product_ingredients(product_id, ingredient_id)` ve ters `(ingredient_id, product_id)`:
  bir ürünün içerikleri ve ortak içerik sorguları. `(product_id, ingredient_position)` benzersizdir.
- `reviews(user_id, product_id)` benzersizdir; `(product_id, created_at, id)` ve
  `(product_id, skin_type_at_review, created_at, id)` ürün yorumları ve cilt tipi filtresini destekler.
- `user_product_history(user_id, product_id)` benzersizdir;
  `(user_id, experience, product_id)` olumsuz geçmiş karşılaştırmasını,
  `(user_id, updated_at, id)` kişisel listeyi destekler.

## Güvenlik kuralları nerede uygulanacak?

FK ve CHECK kısıtları veri tutarlılığını korur. Ortak uygulama hesabıyla bağlanan MySQL,
hangi mobil kullanıcının işlem yaptığını kendiliğinden bilmez. Bu nedenle sonraki backend adımında:

- user_id istemciden güvenilir kabul edilmeyecek; doğrulanmış oturumdan alınacak.
- Yorum güncelleme/silme sorgusu `WHERE id = ? AND user_id = ?` koşulunu kullanacak.
- Özel geçmiş ve alerji/hassasiyet sorguları her zaman oturumdaki user_id ile sınırlanacak.
- Parola açık metin saklanmayacak; password_hash alanına güvenli parola özeti yazılacak.

Bu SQL dosyaları tek başına kimlik doğrulama veya kullanıcı yetkilendirmesi sağlamaz.

## Test beklentileri

Boş bir şemada seed sonrası: 8 tablo, 10 SAMPLE ürün, 20 SAMPLE içerik, 50 eşleştirme.
Her örnek ürünün 5 içeriği vardır. İkinci seed çalıştırması bu sayıları artırmamalıdır.
003 dosyası sayıları ve her ürünün sıralı içerik listesini gösterir.

Yerel geçici MySQL test veritabanında CREATE/INSERT dosyaları ve şu kısıtlar doğrulandı:
benzersiz e-posta ve profil, kullanıcı/ürün başına tek yorum, 1–5 puan sınırı,
olmayan kullanıcıya yorum eklenememesi, ters kullanım tarihlerinin engellenmesi,
olumsuz geçmişle ortak içerik sorgusu ve kullanıcı silme zinciri.
Bu test sırasında dermosense veritabanının mevcut verileri değiştirilmedi.

Kaynak: [MySQL foreign key kuralları](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html),
[MySQL CHECK kuralları](https://dev.mysql.com/doc/refman/8.4/en/create-table-check-constraints.html).

## İlk REAL ürün kaydı

`004_catalogue_source_metadata.sql`, daha önce oluşturulmuş products tablosuna
`ingredient_source_checked_on` (kontrol tarihi) ve `ingredient_source_inci` (ham liste) alanlarını ekler.
Yeni 001 dosyası bu alanları zaten içerir; 004 bu durumda değişiklik yapmaz.

`005_real_maruderm_product.sql` tek bir gerçek ürünün, üreticinin resmî sitesindeki
2026-11-30 tarihli INCI listesini kaydeder. Yorum, puan veya kullanıcı deneyimi eklemez.
Mevcut SAMPLE ürünler korunur. REAL bir ürün için kullanılan sözlük maddeleri REAL olarak işaretlenir;
bu, aynı maddeyi kullanan SAMPLE ürünü gerçek ürüne dönüştürmez.
003 kontrolü, SAMPLE ürünlerde kullanılan benzersiz içerikleri saymaya devam eder (20).

```sql
USE dermosense;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/004_catalogue_source_metadata.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/005_real_maruderm_product.sql;
```

İçerik sırası resmî sayfadaki listeye göre tutulur. Yalnızca `Aqua (Water)` ifadesi
mevcut `Aqua` sözlük kaydına eşlenir; orijinal ifade ham listede saklanır.
Bazı satıcı sayfaları farklı sıralama ve `C12-25 Alkyl Benzoate` ifadesi gösterdiği için
listeler birleştirilmedi; üretici sayfasının tek bir tarihli kaydı esas alındı.
Bu web kaydı, kullanıcının elindeki her ambalajın aynı formüle sahip olduğunu doğrulamaz.

Kaynak: [Maruderm resmî ürün sayfası](https://www.maruderm.com/urunler/karma-yagli-ciltlere-ozel-salisilik-asit-yuz-temizleme-jeli).

## Gerçek katalog ek paketi — 6 ürün, serum hariç

`006_real_catalogue_batch.sql`, ilk gerçek ürüne ek olarak 6 Maruderm ürünü içerir.
Yeni kayıtlar 1 temizleyici, 3 nemlendirici ve 2 güneş koruyucudur. Serum içermez.
Bu ilk paket tek markayla sınırlıdır; marka çeşitliliği iddiası taşımaz.

```sql
USE dermosense;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/006_real_catalogue_batch.sql;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/007_archive_serum_products.sql;
SELECT COUNT(*) AS active_real_product_count FROM products WHERE data_label = 'REAL' AND is_active = 1;
```

İlk ürünün eklendiği katalogda beklenen toplam 7 aktif REAL üründür.
Önceden yüklenen SAMPLE ürünler bu sayıya dahil değildir ve silinmez.
Yeni pakette 183, ilk ürünle birlikte 202 aktif REAL ürün–içerik eşleşmesi vardır.
Liste sırası, kaynak bağlantısı, orijinal INCI metni ve 2026-11-30 kontrol tarihi saklanır.
Tekrar yükleme, kullanıcı tablolarını değiştirmeme ve SAMPLE kayıtlarını koruma kontrolleri
geçici MySQL veritabanında doğrulanmıştır.

Kaynak veri `backend/catalogue/maruderm_batch_2026-11-30.json` içindedir.
Bu dosyadan SQL üretmek için proje kökünde:

```sh
node backend/scripts/build-catalogue-batch.mjs
```

### Ürün kaynakları

1. [Hassas ve Atopik Ciltler İçin Yüz Temizleme Jeli 400 ML](https://www.maruderm.com/urunler/hassas-atopik-ciltler-icin-yuz-temizleme-jeli)
2. [Hyalüronik Asit Nemlendirici Cilt Bakım Kremi 200 ML](https://www.maruderm.com/urunler/hyaluronik-asit-nemlendirici-yuz-ve-vucut-cilt-bakim-kremi)
3. [Pirinç Özlü Aydınlatıcı Nemlendirici Krem 50 ML](https://www.maruderm.com/urunler/pirinc-ozlu-aydinlatici-nemlendirici-krem)
4. [%6 Panthenol Bariyer Onarıcı Ceramide Cilt Bakım Kremi 200 ML](https://www.maruderm.com/urunler/bariyer-onarici-guclendirici-ceramide-cilt-bakim-kremi)
5. [SPF 50+ Nemlendirici Güneş Kremi PA++++ 50 ML](https://www.maruderm.com/urunler/spf-50-nemlendirici-gunes-kremi)
6. [SPF 30+ Nemlendirici Güneş Spreyi PA++++ 200 ML](https://www.maruderm.com/urunler/spf-30-nemlendirici-ve-koruyucu-gunes-spreyi)

Bu kayıtlar ürün tavsiyesi veya alerji sınıflandırması içermez.
Yalnızca `Aqua (Water)` ifadesi `Aqua` olarak normalize edilir; diğer içerik adları kaynakta
görüldüğü biçimde korunur. Benzer yazılmış başka isimler henüz otomatik eşleştirilmez.

Önceki 9 ürünlük paket yüklenmişse 007 dosyası yalnızca o paketteki üç REAL serumu
`is_active=0` yapar; bağlı yorum ve geçmişleri korur. Önceki paket yüklenmemişse bu
işlem sıfır kayıt değiştirir. Serumlar fiziksel olarak silinmediğinden katalog sayısı
`data_label='REAL' AND is_active=1` koşuluyla ölçülmelidir.

## Ürünleri cilt tipiyle birlikte tutma

`008_product_skin_types.sql`, ürün ve cilt tipini çoktan çoğa bağlayan dokuzuncu tabloyu ekler.
Bir ürün tek katalog kaydıdır; üretici açıkça birden fazla cilt tipi belirtiyorsa birkaç
listeye bağlanabilir. `source_url`, `source_statement` ve `checked_on` ilişkiyle birlikte tutulur.
Ürünün hedef cilt tipi, uygulamanın kişisel güvenlik değerlendirmesi değildir.

İlk eşleştirmeler için yukarıda kaynakları bulunan üretici sayfaları esas alınır:
salisilik temizleyici karma/yağlı, nazik temizleyici dört cilt tipi,
hyalüronik krem kuru/normal, SPF50 krem dört cilt tipi. Diğer üç ürünün sayfalarında
dört temel cilt tipine açık bir atama bulunmadığından bu gruplar tahmin edilmedi.
Bu ürünler genel katalogda kalır. Hassasiyet bir temel cilt tipi olarak sayılmaz.

Mevcut doğrulanmış katalog dosyalarını sırayla çalıştıran komut:

```sql
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/009_load_current_catalogue.sql;
```

Bu dosya MySQL istemcisindeki SOURCE komutunu kullanır; Node mysql2 üzerinden doğrudan
tek sorgu olarak çalıştırılmaz. Uygulama hesabı yerine tablo oluşturabilen hesap gerekir.

`010_catalogue_coverage.sql` dört cilt tipi × üç kategori için 12 satır gösterir.
Her satırın hedefi 10 üründür (toplam 120 ürün–cilt tipi ilişkisi). Aynı ürün birden çok
grupta sayılabilir; bu hedef 120 benzersiz ürün anlamına gelmez. Mevcut ilk katalog
7 aktif REAL ürün ve 12 doğrulanmış cilt tipi ilişkisi içerir; 120 hedefi henüz tamamlanmamıştır.
Hedefin 108 ilişkisi hâlâ eksiktir. Katalog eklenirken tekrar kayıt oluşturarak bu sayı doldurulmaz.

Profil hassasiyeti için kullanıcı tarafından seçilecek seçenekler none/low/medium/high
olarak kararlaştırılmıştır. Bu ürün yükleme adımı skin_profiles tablosundaki eski boolean
alanını değiştirmez; profil migration'ı ve Flutter formu ayrı adımda güncellenecektir.

## Onaylanan Caudalie / CeraVe / Nivea paketi

`011_caudalie_cerave_nivea.sql` kullanıcının onayladığı beş ürünü ekler: iki nemlendirici,
iki temizleyici ve bir güneş koruyucu. Resmî kaynaklar ve ham içerik listeleri
`catalogue/dry_sensitive_batch_2026-11-30.json` içinde tutulur. Caudalie ve CeraVe ürünlerinde
üreticinin açık kuru/normal cilt tanımları eklenir. Nivea güneş koruyucusu hassas cilt olarak
tanımlanmıştır; dört temel cilt tipinden birine tahminle atanmaz.

```sql
USE dermosense;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/011_caudalie_cerave_nivea.sql;
SELECT category, COUNT(*) AS aktif_urun_sayisi FROM products
WHERE data_label='REAL' AND is_active=1 GROUP BY category;
```

Mevcut yedi ürüne bu beş ürün eklendiğinde toplam 12 aktif REAL ürün olur:
4 temizleyici, 5 nemlendirici, 3 güneş koruyucu. Her cilt tipi/kategori için on ürün hedefi
henüz tamamlanmaz. Bir ürünün üretici tarafından hassas ciltlere yönelik tanımlanması,
kullanıcıdaki none/low/medium/high hassasiyet derecesini belirlemez.

Bu pakette açık Aqua/Water ve Parfum/Fragrance eş anlamları normalize edilir.
Diğer isimler değiştirilmez. Kaynaktaki tam metin ve varsa formül kodu ürün kaydında korunur.
Virgül içeren INCI adlarının parçalanmaması için ayırıcı virgül+boşluktur.
Bu üretici, kaynak ve formül kodları bu tarihteki web kaydını tanımlar; her fiziksel ambalajın
aynı üretim sürümü olduğu varsayılmaz.
