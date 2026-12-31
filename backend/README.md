# DermoSense backend

## Google ile giriş — 035

`sql/035_google_sign_in.sql` yönetici hesabıyla uygulanmalıdır. Mevcut kullanıcı,
yorum ve geçmiş kayıtları korunur; Google kimliği kullanıcıya ayrı bir tabloda
bağlanır. Yeni Google hesaplarının yerel parola özeti NULL olur. Backend'in
`GOOGLE_SERVER_CLIENT_ID` ayarı Google Auth Platform'daki Web application OAuth
client ID ile aynı olmalıdır. OAuth client secret bu akışta kullanılmaz.

`POST /auth/google` yalnızca `idToken` ve gerektiğinde mevcut DermoSense
`password` alanını alır. Google'ın resmi doğrulama kütüphanesi imza, issuer,
audience ve süreyi kontrol eder; e-posta doğrulanmış olmalıdır. Kullanıcı
kimliğinde Google'ın kalıcı `sub` alanı kullanılır. Google ID tokenı veritabanına
yazılmaz; mevcut 24 saatlik DermoSense oturumu üretilir.

Aynı e-posta mevcutsa otomatik hesap birleştirilmez: ilk istekte
`409 GOOGLE_ACCOUNT_LINK_REQUIRED` döner. Mevcut DermoSense şifresiyle aynı
isteğin tekrarı, kimliği aynı kullanıcı ID'sine bağlar ve geçmişi korur. Yeni
hesap, kimlik bağlantısı ve oturum kaydı aynı transaction içindedir. Google
yapılandırması eksikse 503, geçersiz kimlikte 401; giriş denemeleri sınırlıdır.
Gmail/posta kutusu, kişiler veya Drive erişimi istenmez.

Node.js + Express sunucusu, MySQL bağlantı kontrolü ve Flutter ürün kataloğu API'si.
Kayıt, giriş, cilt profili, puanlı ortak yorumlar ve özel ürün geçmişi MySQL API’sine bağlıdır.
Yeni profil/yorum işlevleri için 032 numaralı geçiş çalıştırılmalıdır. Gemini henüz bağlı değildir.

## Çalıştırma

Terminalde:

```sh
cd /Users/sennur/Documents/ChatGPT/Dermosense/backend
npm install
npm start
```

Tarayıcıda http://127.0.0.1:3000/health adresini aç.

Beklenen yanıt:

```json
{
  "status": "ok",
  "message": "DermoSense API çalışıyor"
}
```

Bu yanıt yalnızca API'nin çalıştığını gösterir; veritabanını kontrol etmez.
Varsayılan host 127.0.0.1’dir. Bu Mac’te telefon erişimi için HOST=0.0.0.0 kullanılır.

Terminalden kontrol:

```sh
curl -i http://127.0.0.1:3000/health
```

Yanıtın HTTP durum kodu `200` olmalı.
Sunucuyu durdurmak için çalıştığı terminalde `Ctrl+C` kullan.
Dosyaları düzenlerken otomatik yeniden başlatmak için `npm run dev` kullanabilirsin.

## MySQL bağlantısı — Adım 2

MySQL sunucusunun çalışması ve `dermosense` veritabanının oluşturulmuş olması gerekir.
Bağlantı ayarlarını `.env.example` dosyasına göre `.env` içinde tut.
Uygulama hesabına yalnızca `dermosense.*` üzerinde SELECT, INSERT, UPDATE ve DELETE izni ver.
Bu dosyalara şifre ekledikten sonra paylaşma veya Git'e ekleme.

Bu bilgisayardaki ilk kurulum için hazırlanan `.local/setup-db-user.sql` dosyasını
MySQL'de yönetici hesabıyla bir kez çalıştır. Bu dosya ve `.env` Git tarafından yok sayılır.
Dosya mevcut bir uygulama hesabının şifresini değiştirmez; hesap zaten varsa kurulum durdurulup kontrol edilmelidir.

Sunucuyu yeniden başlattıktan sonra http://127.0.0.1:3000/health/db adresini aç.
Başarılı yanıtta `status: ok` ve `MySQL bağlantısı başarılı` mesajı görülür.
Bağlantı yoksa bu adres HTTP 503 döner; `/health` çalışmaya devam eder.

Bu Mac'teki MySQL için `.env` içinde `DB_SOCKET_PATH=/tmp/mysql.sock` kullanılır.
Bu ayar varsa TCP host/port yerine yerel socket kullanılır ve
`PUBLIC_KEY_RETRIEVAL_NOT_ALLOWED` hatasına yol açan TCP anahtar isteği gerekmez.
Uzak MySQL sunucusuna geçildiğinde bu ayar kaldırılmalı ve TLS yapılandırılmalıdır.

## Ürün kataloğu

`GET /products` cilt tipi etiketi olan aktif REAL nemlendirici, temizleyici ve güneş koruyucuları döndürür.
Yanıtta benzersiz ürün kimliği, marka, ad, kategori, sıralı içerikler, üretici cilt
tipleri, kaynak URL'si ve kontrol tarihi bulunur. Ortak cilt etiketleri ürünü çoğaltmaz.
SAMPLE kayıtları ve pasif ürünler gösterilmez; özel kullanıcı verisi döndürülmez.

İsteğe bağlı filtreler: `category=cleanser|moisturizer|sunscreen`,
`skinType=dry|oily|combination|normal`, `q=ürün veya marka` (en fazla 100 karakter).
Geçersiz filtre 400, bağlantı/sorgu hatası 503 döner; sonuç bulunamazsa boş liste döner.

Kontrol: http://127.0.0.1:3000/products

Filtre örneği: http://127.0.0.1:3000/products?skinType=combination&category=cleanser

`npm test` veritabanı yerine kontrollü sorgu yanıtları kullanarak Express uçlarını
test eder. Canlı MySQL kontrolünün yerine geçmez.

Flutter projesi: `/Users/sennur/Documents/Codex/2026-10-21/kan/outputs/dermosense_demo`.
Ürünler uygulama açılışında yüklenir; ad/marka ve kategori filtreleri cihazda uygulanır.
Bağlantı hatasında tekrar deneme sunulur. Normal modda profil, özel geçmiş ve
puanlı yorumlar MySQL’de saklanır. Kurgusal demo ayrı ve yereldir.

Android emülatöründe Flutter'a `--dart-define=API_BASE_URL=http://10.0.2.2:3000`
ver. iOS simülatöründe varsayılan `http://127.0.0.1:3000` kullanılabilir.
Gerçek telefon için `.env` içinde `HOST=0.0.0.0` ayarla; aynı Wi-Fi'deki Mac'in
yerel IP'sini Flutter `API_BASE_URL` olarak kullan. Yerel HTTP geliştirme içindir;
yayında HTTPS kullanılmalıdır.

## Ürün fotoğrafları

`npm run images:sync` `.env` ayarlarıyla MySQL'deki aktif, cilt tipi etiketli REAL
ürünleri okur; bunların üretici sayfalarından Product JSON-LD / Open Graph
fotoğraflarını indirir. SQL veya veritabanı şeması değişmez.
JPEG/PNG/WebP dosyaları `.local/product-images` içinde, kaynak URL ve kontrol tarihi
`catalogue/product_images.json` içinde tutulur. Aynı ürün her cilt grubu için tekrar
indirilmez. Yeniden çalıştırma mevcut fotoğrafları atlar. İndirilemeyenler
`.local/product-images/missing-images.json` içinde raporlanır; bunların kaynağı ve
varyantı elle kontrol edilerek tamamlanmalıdır. Otomatik eşleştirmelerin de ürün
adı, ambalajı, ton ve hacim bakımından görsel kontrolü gerekir.

Backend yeniden başlatıldığında `/products` yanıtında `imageUrl` alanı da bulunur.
Yalnızca gerçekten diskte bulunan fotoğraflar için URL döner. Dosyalar
`/product-images/:catalogueKey` adresinden sunulur. Yeni fotoğraf manifesti backend
çalışırken de okunur. Flutter fotoğrafı kartta, geçmişte ve detayda gösterir;
eksik veya yüklenemeyen fotoğraf yerine yer tutucu gösterir.

## Kayıt ve giriş — mevcut adım

Önce yönetici MySQL oturumunda `031_user_sessions.sql` çalıştırılmalıdır.
Mevcut `users` tablosu kullanılır; kullanıcı veya ürün verisi silinmez.

- `POST /auth/register`: `displayName`, `email`, `password` → 201, kullanıcı ve token.
- `POST /auth/login`: `email`, `password` → 200, kullanıcı ve yeni token.
- `GET /auth/me`: `Authorization: Bearer <token>` → yalnızca oturum sahibinin kimliği.
- `POST /auth/logout`: aynı başlık → sunucudaki bu oturumu iptal eder.

Şifreler rastgele tuzla scrypt (N=131072, r=8, p=1) kullanılarak özetlenir.
Rastgele 256 bit oturum tokenının yalnızca SHA-256 özeti veritabanında saklanır.
Oturum 24 saat geçerlidir; doğrulama sırasında süre denetlenir. Kayıt ve oturum
oluşturma aynı transaction içinde yapılır. Kimlik girişteki kullanıcı ID'sinden
değil, doğrulanan oturumdan belirlenir. Giriş/kayıt denemeleri IP başına 15 dakikada
30 ile sınırlıdır. Aynı anda en fazla iki parola özeti hesaplanır.

Flutter'da Cilt profilim → Giriş yap / Kayıt ol ekranı kullanılır. Ürünler misafir
olarak gezilebilir. Yorum/deneyim eklemek giriş ister. Şifre/token SharedPreferences'a
yazılmaz: bu ilk adımda token yalnızca bellektedir; uygulama tamamen kapatılınca
yeniden giriş gerekir. Eski cihaz kayıtları otomatik olarak paylaşılmaz veya
silinmez; normal mod sunucu verilerini esas alır. Bilinen alerjiler için ayrı
giriş/uyarı akışı ve kalıcı güvenli oturum saklama henüz uygulanmamıştır. E-posta doğrulama/şifre sıfırlama yoktur.

Yerel HTTP geliştirmesinde yalnızca test hesapları/parolaları kullan; gerçek
kullanıma açılmadan HTTPS yapılandırılmalıdır.

Kontrol: iki farklı test hesabı aç, çıkış yapıp yeniden giriş yap, yanlış şifreyi
dene ve ikinci hesabın ilk hesabın özel geçmişini görmediğini doğrula.
`npm test` gerçek kripto işlemlerini ve Express akışlarını kontrollü bir veri
deposuyla sınar; canlı MySQL/telefon doğrulamasının yerine geçmez.

## Ortak yorumlar ve özel geçmiş — 032 geçişi

Yönetici MySQL oturumunda:

```sql
USE dermosense;
SOURCE /Users/sennur/Documents/ChatGPT/Dermosense/backend/sql/032_community_profile.sql;
```

Geçiş mevcut ürünleri/kullanıcıları silmez; tekrar çalıştırılabilir. Profilin
hassasiyet seviyesi none/low/medium/high olarak kaydedilir. Önceki yalnızca boolean
kayıtlara tahmini seviye atanmaz; null kalır. Ardından backend yeniden başlatılmalı
(ya da npm run dev açık kalmalı), güncel Flutter sürümü telefona yüklenmelidir.

- `GET/PUT /me/profile`: yalnızca oturum sahibinin adı, cilt tipi, hassasiyet seviyesi.
- `GET /me/history`, `PUT/DELETE /me/history/:productId`: yalnızca özel geçmiş.
- `GET /me/reviews`: kendi paylaşılan yorumları.
- `GET /products/:id/reviews`: misafirlere de açık; skinType ve sensitivityLevel filtreleri,
  en fazla 200 sonuç. Yorum yazıldığı sıradaki cilt profili kullanılır.
- `PUT /products/:id/review`: ürün başına hesap başına tek puanlı yorum; profil gerektirir.
- `PUT/DELETE /reviews/:id`: yalnızca yorum sahibi; başka hesap için 404.

Özel not ve herkese açık yorum Flutter’da ayrı alanlardır. Puan 1–5 ve boş olmayan
yorum paylaşım için zorunludur. Deneyim + paylaşım aynı transaction içindedir;
yorum kaydı başarısızsa özel deneyim de kısmen kaydedilmez. Yorum silmek geçmişi,
geçmiş silmek yorumu silmez. Deneyimde paylaşımı kaldırmak yalnızca bu deneyim
üzerinden paylaşılmış yorumu kaldırır; bağımsız yorum korunur. E-posta veya özel
not, halka açık yorum yanıtına eklenmez. Kimlik her zaman sunucudaki oturumdan alınır.

Telefon kontrolü: profil kaydet → özel not + farklı bir açık yorum + puan ekle →
çıkış yap → aynı ürünün tüm yorumlarında paylaşımı gör → başka hesapta özel geçmişin
boş olduğunu kontrol et → ilk hesapta yeniden girişle notun geri geldiğini doğrula.
Kendi yorumunu düzenleyip sil; başka hesaptan düzenleme/silme seçeneği olmamalıdır.
Sunucu kapalıyken kayıt denemesi hata göstermeli; kaydedilmiş gibi davranmamalıdır.

`npm test` kontrollü veri deposuyla kimlik, görünürlük, yetkisiz düzenleme, filtre ve
transaction geri alma senaryolarını denetler. Canlı MySQL/telefon testi ayrıca gerekir.

## Bildirilen içerikler ile deneyim eşleşmelerini ayırma — 033

`033_reported_ingredient_reactions.sql`, ilk şemadaki `allergies_sensitivities`
tablosunu yoksa oluşturur, varsa korur. Mevcut kayıtları değiştirmez. Bu tabloda
sadece kullanıcının açıkça bildirdiği `reported_allergy` / `reported_sensitivity`
ve kendisine özel notu bulunur. Tıbbi doğrulama veya uygulamanın teşhisi değildir.
Aynı kullanıcı/içerik/tür için tekrar kayıt notu günceller; çoğaltmaz.

- `GET /me/ingredient-options?q=par`: gerçek aktif katalogdaki içerik seçenekleri (en fazla 40).
- `GET /me/ingredient-reactions`: yalnızca giriş yapan kullanıcının bildirimleri.
- `PUT /me/ingredient-reactions/:ingredientId`: `type` ve `note` ile açık kullanıcı bildirimi.
- `DELETE /me/ingredient-reactions/:reactionId`: yalnızca sahibinin bildirimi silinir.
- `GET /products/:id/ingredient-signals`: yalnızca giriş yapan hesap için iki ayrı sonuç:
  `reportedMatches` (source=user_report) ve `experienceMatches`
  (source=negative_product_overlap).

Ürün eşleşmeleri, sadece bu kullanıcının olumsuz ürün geçmişinden hesaplanır.
Olumlu geçmişten ve başka hesapların özel geçmişinden alerji çıkarımı yapılmaz.
Hesaplanan sonuçlar `allergies_sensitivities` tablosuna yazılmaz. Bir içerik hem
bildirilen listede hem ortak içeriklerde bulunabilir; kaynaklar ayrı kalır.
Özel notlar ürün analiz yanıtına veya genel yorumlara eklenmez. Eksik içerik listesi
`ingredientListStatus` ile belirtilir. Boş sonuç güvenlik garantisi değildir.

Flutter’da Cilt profilim → Bildirdiğim içerikler ekranı ekleme ve kaldırma akışına
bağlanmıştır. Normal modda İçerikleri incele, bu API’nin iki ayrı sonuç grubunu
gösterir. Oturum gerektirir; bağlantı hatası boş eşleşme olarak gösterilmez.
Kurgusal demo önceki yerel karşılaştırmasını korur. Yeni ekranların telefon testi beklenmektedir.
Groq'a herhangi bir veri gönderilmez. Kontrollü depo testleri geçti; canlı MySQL
ve telefon doğrulaması bu testlerin yerine geçmez.

## Favoriler ve kullanım tarihleri — 034

Önce yönetici MySQL oturumunda `034_favorites_and_usage_dates.sql` çalıştır.
Mevcut private `used_from` ve `used_until` alanları kullanılır; geçmişin devam
bilgisi nullable `is_ongoing` ile eklenir. Eski kayıtlara tarih veya devam bilgisi
uydurulmaz. `user_favorites` kullanıcı/ürün birleşik birincil anahtarıyla aynı
ürünün aynı hesapta çoğalmasını engeller; kullanıcıya özel son eklenme indeksi
vardır. Kullanıcı ve ürün yabancı anahtarları tanımlıdır.

- `GET /me/favorites` → yalnızca oturum sahibinin `productIds` listesi.
- `PUT/DELETE /me/favorites/:productId` → yalnızca oturum sahibinin favorisi.
- `PUT /me/history/:productId` isteğe bağlı `usedFrom`, `usedUntil` (YYYY-MM-DD/null),
  `isOngoing` ve `shareUsage` alanlarını alır. Tarihler gelecekte olamaz; bitiş
  başlangıçtan önce olamaz. Devam ediyorsa bitiş tarihi boş olmalıdır. Tarih
  alanlarını hiç göndermeyen eski istemci mevcut özel tarihleri korur.

`shareUsage` açık ve `shareReview` true ise sunucu, başlangıç ve bitiş günleri
dahil kullanım gün sayısını hesaplar. Devam eden kullanımın hesap günü İstanbul
takvimine göre alınır. Public reviews yalnızca `usageDays` ve `usageOngoing`
anlık görüntüsünü alır; tam kullanım tarihleri veya özel not paylaşılmaz.
Yorumda tarih paylaşımı varsayılan olarak kapalıdır. Genel yorum düzenleme süre
anlık görüntüsünü değiştirmez; geçmişten yeniden paylaşım açık tercihi uygular.

Flutter: ürün kartı/detayındaki kalp favoriye ekler/çıkarır. Keşfet’te Favorilerim
filtresi diğer arama/kategori/cilt filtreleriyle birlikte çalışır. Çıkışta özel
favoriler temizlenir, girişte sunucudan geri yüklenir. Başarısız kayıt kalbi
kaydedilmiş gibi değiştirmez. Deneyim formu isteğe bağlı tarih seçimi, Hâlâ
kullanıyorum ve Kullanım süremi de yorumda paylaş seçeneklerini sunar.

36 backend testi geçti; tarihler, sınır günleri, opt-in gizliliği ve favori hesap
ayrımı kontrollü veri deposuyla sınandı. Canlı MySQL geçişi ve yeni iPhone sürümü
üzerinde doğrulama ayrıca yapılmalıdır.

## Fotoğraf tarama ve etiket doğrulama

`POST /product-scans/scan` DermoSense oturumu ve `consent:true` ister. Bir veya iki
JPEG/PNG fotoğrafı (her biri en fazla 1,5 MiB) kabul eder. Her görüntünün `role`
alanı `front` veya `ingredients` olur. Groq yalnızca ambalajdaki marka, tam ürün
adı ve kategoriyi okur. AI yanıtındaki bütün `ingredients` alanları yok sayılır.

İçerik etiketinin metni iPhone'da Apple Vision ile (`dermosense/label_ocr`)
okunur. Bu metin `labelText` ile gönderilir; metin ayrıştırıcısı
Ingredients/İçindekiler/INCI ve Fransızca Ingrédients başlıklarını destekler.
Başlık kadraj dışında kaldıysa yalnızca açıkça içerik etiketi olarak seçilen
fotoğrafın en az üç öğeli, virgül/noktalı virgülle ayrılmış metni kullanılabilir.
Ambalaj metninden başlıksız bir liste tahmin edilmez. Eksik/ayrıştırılamayan metinde içerik tahmin edilmez. Kullanıcı ham
metni ve fotoğrafı birlikte inceleyerek listeyi düzeltmeli ve onaylamalıdır.
OCR doğruluğu veya listenin eksiksizliği garanti edilmez. Önceki uygulama
sürümlerinde `role`/`labelText` bulunmadığında otomatik içerik listesi boş kalır.

`POST /product-scans/confirm` zorunlu `confirmed:true` ile düzenlenmiş ürünü,
normalize INCI kayıtlarını ve ilişki sırasını aynı MySQL transaction içinde
kaydeder. Tekrar gönderim aynı marka/ad/kategoride ortak ürün sayfasını çoğaltmaz. Etiket formülü farklıysa mevcut katalog içerikleri değiştirilmez; kişisel kontrol okunan liste üzerinden yapılır.
Kayıtlar kullanıcı onaylı ve içerik listesi eksik olabilecek kayıtlar olarak
etiketlenir; cilt tipine uygunluk otomatik atanmaz.

## İnternetten ürün görseli

Görseller Google Cloud Storage'da, `PRODUCT_IMAGE_BUCKET` ile verilen özel kovada
`products/<ürün id>` adıyla tutulur (Cloud Run diski her yeniden başlatmada silinir).
Kova herkese açık değildir; API görseli `GET /product-web-images/:id` ile sunar.
Cloud Run hizmet hesabının kovada `roles/storage.objectAdmin` yetkisi olmalıdır.
Kova ayarlı değilse veya erişilemiyorsa görseller kapalı kalır, katalog çalışmaya
devam eder, 5 dakika sonra yeniden denenir. `PRODUCT_WEB_IMAGES_ENABLED=0` görselleri
tamamen kapatır. (`sql/036_product_image_assets.sql` artık kullanılmıyor.)

Ürün eklenirken görsel kendiliğinden bulunur ve kaydedilir: tarama sonrası önizleme
gösterilir ("Bu görsel yanlış, kullanma" ile çıkarılabilir); önizleme yoksa
`POST /product-scans/confirm` aramayı kendisi yapar (`imageDeclined:true` hariç,
en fazla 10 sn). Taranan ürün katalogda zaten varsa ve fotoğrafı yoksa, ürün sayfası
açılmadan önce fotoğrafı eklenir (`existingProduct.imageAdded`). Var olan fotoğraf
hiçbir zaman değiştirilmez.

Etiketten içerik okunamazsa liste kendiliğinden internetten doldurulur: önce
üreticinin sitesi, sonra Open Beauty Facts (`ingredients_text`, yalnızca marka + ad
benzerliği ≥ 0,75 ve uyumlu varyant). Kaynak bağlantısı gösterilir, kişisel alerji
kontrolü bu liste üzerinden hemen yapılır; kayıt yine genel ürün onayıyla yapılır.

`POST /product-scans/image-search` oturumdaki kullanıcının kontrol ettiği
`brand` ve `name` alanlarıyla üretici kaynaklarını arar. Desteklenen kaynaklar:
La Roche-Posay, Avene, Caudalie, CeraVe, Bioderma, Nivea, Maruderm, Cream Co.
Önceden indirilen resmi katalog görselleri yeniden kullanılır; yeni ürünler için
üreticinin site haritası ve ürün sayfası metaverisi okunur. Üretici kaynağı yoksa
veya eşleşme bulunamazsa açık ürün veritabanı Open Beauty Facts (anahtarsız,
yalnızca `world/images/static.openbeautyfacts.org`) aranır; marka, ad benzerliği
ve SPF/B5 varyantı tutmayan sonuçlar atlanır. Kaynak sayfası kullanıcıya gösterilir
(Open Beauty Facts görselleri CC BY-SA lisanslıdır).

Tarama yanıtındaki `existingProduct`, marka ve ürün adı (büyük/küçük harf, tire,
Türkçe harf, ad başındaki marka tekrarı ve "200 mL"/"200ml" farkları yok sayılarak)
katalogdaki bir ürünle aynıysa döner; uygulama yeni kayıt formu yerine doğrudan o
ürün sayfasını açar. Onay sırasındaki tekrar kontrolü de aynı kuralı kullanır.

Sitelere erişim
engellenebilir veya ürün bulunamayabilir; bu durumda rastgele resim eklenmez.
Groq'a görsel URL'si uydurtulmaz ve yeni bir arama API anahtarı gerekmez.

Sonuçta kaynak sayfa, kaynak başlığı, önizleme ve 10 dakika geçerli kullanıcıya
özel görsel belirteci döner. Kullanıcı ürün/varyant eşleşmesini görselden ayrıca
onaylar. `confirm` isteğindeki `imageToken` ve `imageConfirmed:true` ile görsel
ürüne bağlanır. Marka/ad değişmiş, süresi dolmuş veya başka kullanıcıya ait
belirteç reddedilir. JPEG/PNG/WebP dosyaları 1 MiB sınırıyla MySQL'deki ayrı
`product_image_assets` tablosunda saklanır; Cloud Run dosya sistemine bağlı
değildir. Başka ürünün mevcut görselini değiştirme uç noktası yoktur.

İndirmeler sabit HTTPS alan adı listesi, her yönlendirmede yeniden doğrulama,
halka açık IPv4 kontrolü ve DNS sabitlemesi kullanır. Yanıt boyutu/süre sınırı
vardır; HTML/SVG görsel olarak kabul edilmez. Fotoğraf, kimlik bilgileri, OCR
metni veya model cevabı hata günlüklerine yazılmaz; yalnızca sabit hata kodu
ve üst hizmet HTTP durumu kaydedilir.


## Tarama → kişisel uyarı → ortak ürün sayfası

Tarama, cihazın okuduğu içerikleri oturum sahibinin kayıtlı alerji/hassasiyet
bildirimleriyle karşılaştırır. `personalAlerts` yalnızca kimliği doğrulanmış
isteğin yanıtındadır; hiçbir kişisel bildirim ya da özel not Groq'a gönderilmez
ve ortak ürün kaydına yazılmaz. Groq erişilemezse okunmuş INCI metniyle standart
karşılaştırma devam eder, ürün adı ve marka elle tamamlanabilir.

`POST /product-scans/check` düzenlenen `ingredients` listesini yeniden kontrol
eder. Kullanıcı kimliği yalnızca oturumdan alınır. Birebir INCI adı (büyük/küçük
harf ve boşluk farkları normalize edilerek) karşılaştırılır; benzer sözcüklerden
ve eski olumsuz deneyimlerden otomatik alerji üretilmez. Eşleşme olmaması güvenlik
garantisi değildir. İçerik listesi boşsa karşılaştırma yapılmadığı açıkça döner.

Onaydan önce güncel liste kontrol edilir; bildirilen içerik varsa kullanıcı
uyarısı ayrıca gösterilir. Kataloğa kaydetmek ürünü kullanma tavsiyesi değildir.
Kaydetme, ortak ürün detay/yorum sayfasını açar; diğer kullanıcılar mevcut yorum
ve puan uç noktalarını aynı `productId` ile kullanır. Cilt etiketi doğrulanmayan
yeni kayıtlar genel katalogda görünür; cilde uygunluk otomatik atanmaz.

Etiket okuma düzeltmesi: iPhone iki fotoğrafı da INCI başlığı için inceler.
İçerik etiketi slotu başlık okunmasa da OCR metni sunabilir. Sonuçta labelStatus
alanı missing_photo/no_text/unparsed/parsed durumlarını ayırır. Uygulama ham
OCR metnini ve seçilen etiket fotoğrafını birlikte gösterir; bu sayede okuma
hatası ile liste ayrıştırma hatası birbirinden anlaşılır.

## Üretici sitesinden içerik bulma

Etiket OCR listesi boş ve marka/ad okunmuşsa sunucu `web-ingredients.js` ile
üretici kaynağını arar. Dolu OCR listesi internet listesiyle değiştirilmez.
Kaynak alan adları sabittir; DNS ve yönlendirmeler public-image-fetch korumasıyla
kontrol edilir. Tam INCI başlıkları ve Product ingredient özellikleri kullanılır;
aktif içerik pazarlama özetleri veya çelişkili listeler kullanılmaz. Üretici sayfası
alınamazsa yalnızca aynı ad/varyanttaki, kaynak URL'si olan önceki üretici katalog
kaydı kullanılabilir; cached ve kaynak tarihi gösterilir. Tarama ile eklenen
kullanıcı kayıtları bu önbelleğe kaynak sayılmaz.

Sonuç URL, tarih, kaynak ürün adı ve 20 dakika geçerli kullanıcıya bağlı belirteç
ile döner. Kullanıcı ürün/varyant eşleşmesini onaylamadan kişisel karşılaştırma
çalıştırılmaz. Güncel ambalaj ve ülke/formül değişiklikleri ayrıca kontrol edilmelidir.
Onaylı paylaşımda gerçek kaynak URL'si ve orijinal kaynak INCI metni saklanır;
ürün içerikleri yine kullanıcı onaylı/eksik olabilecek veri olarak kalır.
`POST /product-scans/ingredient-search` marka/ad elle düzeltildikten sonra da
kullanılabilir. Gönderilen bilgiler ürün kimliğidir; kişisel reaksiyon/geçmiş
üretici sitelerine gönderilmez.

Tekrar ürün kaydı kontrolünde marka/ad boşluk, harf ve ayırıcı farkları normalize
edilir; B5/B5+, yüzdeler ve ondalık değerler aynılaştırılmaz. Var olan kayıtlar
yorum sayısına ve ID'ye göre tercih edilir. Kayıtlar ve yorumlar silinmez.
