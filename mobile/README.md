# DermoSense demo

Flutter prototype for the system analysis project. The default catalogue now comes from the Node.js/MySQL API. Real registration, login and logout use the Node.js/MySQL API. Profiles, private history and shared rated reviews now use the API after SQL migration 032.

## Run

```sh
flutter pub get
flutter run
```

The default API is `https://dermosense-api-331728448156.us-east1.run.app`.
The catalogue, authentication, profiles, reviews and private history all use this
HTTPS endpoint. The Mac backend and a shared Wi-Fi network are no longer required
for this version. Existing installations must be rebuilt and installed to use it.

For optional local development, start the local backend and override the address:

```sh
flutter run --dart-define=API_BASE_URL=http://127.0.0.1:3000
```

For a local Android emulator:

```sh
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000
```

For optional local development on a real phone, set backend `HOST=0.0.0.0`
and use the Mac's LAN IP as `API_BASE_URL`; that local configuration requires the
same network. Local HTTP is for development only. The Android HTTP exception is debug-only.

To explicitly return to the fictional local demo: `flutter run --dart-define=USE_DEMO_CATALOGUE=true`. Its records use a separate storage key. API failures display an error and retry; they never substitute fictional products.

## Implemented

- Server skin profile and four sensitivity levels (none/low/medium/high)
- Product name / brand search and category filtering
- Discovery toggle: saved skin type or all products, using catalogue skin tags
- General reviews and same-skin-type filtering
- Shared 1–5 star reviews; owner-only editing and deletion
- Optional, private product history with positive / negative experiences
- Exact ingredient comparison against previously recorded products
- Standard cautions, missing-history and empty-result states
- MySQL persistence in normal mode; shared_preferences only for the explicit fictional demo

## Demo boundaries

Gemini, camera recognition, medical prediction is not connected. User-reported ingredient allergies and sensitivities now have a separate private entry flow. Sensitivity is stored and shown on reviews; the mobile similar-profile filter currently uses skin type only. API review filters also support sensitivity level. Reviews preserve the skin profile snapshot from publication. Real product photos are served by the backend. Normal mode never imports or publishes previous local demo records automatically. Private history is visible only to its owner; guests can read shared reviews. Closing the app requires signing in again because tokens remain memory-only. Do not use this prototype to assess real product safety.

## Validation

`flutter analyze`

`flutter build web --no-tree-shake-icons`

`flutter test` (requires a host-compatible Flutter test engine; the installed macOS SDK currently provides an incompatible x64 tester on this machine).

Widget tests cover narrow-screen search and saving history before ingredient comparison.

## Interface versions

The current interface uses bundled Manrope and DM Serif Display fonts (SIL OFL licences in `assets/fonts/`), locally drawn packaging illustrations, and a cream/pastel palette. The catalogue is loaded through the API; profiles, shared reviews and private history use the API in normal mode.

The complete previous pastel interface is backed up in `design_backups/main_pastel_before_editorial.dart.txt`. To restore that interface, replace `lib/main.dart` with this backup; existing saved demo records use the same storage schema. Earlier colour versions are also retained in `design_backups/`.

## Bu Mac’ten gerçek iPhone’a yükleme

```sh
bash /Users/sennur/Documents/Codex/2026-10-21/kan/outputs/dermosense_demo/scripts/run_iphone.sh
```

Yükleme sırasında telefon kabloyla bağlı ve ekran kilidi açık olmalıdır.
Script varsayılan olarak buluttaki HTTPS API'yi kullanır, MySQL bağlantısını
kontrol eder ve release sürümünü derleyip yükler. Mac'te backend açmak veya aynı
Wi-Fi ağına bağlanmak gerekmez. Günlük `.dart_tool/iphone-install.log` dosyasındadır.
Bu yol, doğrudan Xcode Run sırasında görülen farklı Swift paket derleme klasörü
sorununu önler; canlı iPhone yüklemesinin başarılı olduğu ayrıca doğrulanmalıdır.
`IPHONE_ID` ve `API_BASE_URL` ortam değişkenleriyle varsayılanlar değiştirilebilir.

## Registration and login

Google sign-in uses the official mobile `google_sign_in` plugin. Configure the
public iOS and server OAuth client IDs in `lib/google_config.dart`, and register
the iOS client's reversed ID under `CFBundleURLTypes` in `ios/Runner/Info.plist`.
The backend must have migration 035 and the same server client ID configured.
No client secret belongs in the mobile app. Only identity/basic profile/email
are used, with no Gmail, contacts or Drive permissions.

Google ID tokens are exchanged for ordinary DermoSense sessions and never
stored in SharedPreferences. An existing email account requires its current
DermoSense password once before the Google identity can be linked; its profile,
reviews and history remain under the same user ID. Canceling Google's picker
leaves the ordinary login form available. Google sign-in stays hidden when the
platform's OAuth configuration is absent. Actual device verification is required
after OAuth clients have been created.

Run `backend/sql/031_user_sessions.sql` and `backend/sql/032_community_profile.sql` in MySQL and restart the backend before
installing this version. In the app, open Cilt profilim → Giriş yap / Kayıt ol.
Users can browse products without an account. Adding a review or experience
requires login. Private notes are stored under the authenticated account; signing out clears
in-memory user data and revokes the server session when reachable. Published reviews stay visible to guests.
Tokens are memory-only in this initial step, never saved to SharedPreferences.
Closing the app requires signing in again. Save a skin profile before publishing a review. Private notes and public comments
are separate fields; only explicit sharing publishes the comment and rating.
User-reported ingredient entry is available under Cilt profilim → Bildirdiğim içerikler.
Email verification and password reset are not implemented.
Use test-only credentials over local HTTP; use HTTPS before public deployment.

## Skin-specific discovery

Normal mode defaults to the saved profile’s skin type after login. Guests and
accounts without a saved/loaded profile see all products. “Cilt tipime göre” guides
these users to save their profile; “Tüm ürünler” keeps the full catalogue accessible.
Search and category filters combine with the skin filter. Multi-skin products are
listed once. Unsaved profile edits do not change the discovery filter. Sensitivity
and allergies are not used to claim that these products are personally safe.

Run the independent filter checks without the Flutter test engine:

```sh
dart tool/check_discovery_filter.dart
```

## Private ingredient reports and comparison

Normal mode: Cilt profilim → Bildirdiğim içerikler opens the private list. Users
search catalogue ingredient names, explicitly select reported sensitivity/allergy,
and optionally save a private note. Saving the same ingredient/type updates its
note. Deleting a report leaves product history untouched. The API must include
migration 033; no ingredient is automatically declared an allergen from history.

İçerikleri incele requires login and shows two separate groups: matches with
explicit user reports and overlaps with the account’s previous negative product
experiences. Positive experiences are excluded from that warning group. Incomplete
lists are flagged; absent matches never guarantee safety. A service failure shows
an error/retry, not a reassuring empty result. Groq is not called in this step.

New screen tests are in test/ingredient_care_test.dart. They were statically checked
but not executed here because the installed Flutter test engine is incompatible
with this host. Live iPhone verification remains required.

## Ingredient highlights on product details

The product ingredient list independently loads the signed-in owner's explicit
reports. Exact ingredient-name matches (ignoring case and surrounding whitespace)
get an underline, a warm background, an icon and a report-type caption. Substrings
and history overlaps are never highlighted as reported sensitivities. No other
account's reports are requested. Changing accounts clears the state immediately;
late responses are ignored. Returning from comparison/ingredient management
refreshes highlights, including report deletions. A failed lookup shows retry.

Static analysis passed. Highlight/privacy widget tests were added but could not
be executed with this host's incompatible Flutter test engine; device verification
is still required.

## Favorites and usage dates

Requires backend migration 034 before this app version is used. Product card and
detail hearts save owner-only favorites. The Keşfet Favorites chip combines with
current skin/category/search filters; choose Tüm ürünler to include favorites for
other skin types. Requests update hearts only after server confirmation. Logout
clears the private cache and login fetches it again.

Normal-mode experience dialogs offer optional start/end dates or ongoing usage.
A separate, default-off checkbox publishes only the duration in days with the
review. Exact dates remain private. Ongoing public duration is a snapshot as of
posting, not a dynamically inferred duration. The private journal displays the
saved dates. Existing undated records remain undated.

Static analysis is clean; 36 backend tests passed. This release still requires
live MySQL migration and iPhone checks for the new UI.
