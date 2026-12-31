#!/bin/bash
# Önce derle, sonra doğrulanan paketi açık yolla yükle.
set -euo pipefail
project_dir="$(cd "$(dirname "$0")/.." && pwd)"
cd "$project_dir"

iphone_id="${IPHONE_ID:?Set IPHONE_ID to your connected development device identifier}"
catalogue_url="${API_BASE_URL:-https://dermosense-api-331728448156.us-east1.run.app}"

if ! curl --fail --silent --max-time 30 "$catalogue_url/health/db" >/dev/null; then
  echo "API'ye ulaşılamadı. İnternet bağlantısını ve sunucu adresini kontrol et: $catalogue_url"
  exit 1
fi

mkdir -p .dart_tool
{
  echo 'DermoSense iPhone yüklemesi — RELEASE'
  echo "Sunucu: $catalogue_url"
  echo 'Telefon bağlı ve ekran kilidi açık kalsın.'
  # Bu SDK'daki font-subset x86_64; Apple Silicon'da bu isteğe bağlı
  # optimizasyon yerine ikon fontunu bütünüyle paketle.
  flutter build ios --release --no-tree-shake-icons --dart-define="API_BASE_URL=$catalogue_url"

  # Xcode/Flutter sürümüne göre çıktı bu iki konumdan birinde olabilir.
  app_bundle=''
  for candidate in build/ios/Release-iphoneos/Runner.app build/ios/iphoneos/Runner.app; do
    if [[ -f "$candidate/Info.plist" && -f "$candidate/Runner" &&
          -f "$candidate/Frameworks/App.framework/App" &&
          -f "$candidate/Frameworks/Flutter.framework/Flutter" &&
          -f "$candidate/shared_preferences_foundation_shared_preferences_foundation.bundle/PrivacyInfo.xcprivacy" ]]; then
      app_bundle="$project_dir/$candidate"
      break
    fi
  done
  if [[ -z "$app_bundle" ]]; then
    echo 'Eksiksiz release uygulaması bulunamadı. Telefona yükleme başlatılmadı.'
    exit 1
  fi
  echo "Doğrulanan uygulama: $app_bundle"
  # Bu Flutter seçeneği mevcut .app paketini kullanır; yeniden derlemez.
  flutter run --release -d "$iphone_id" --use-application-binary="$app_bundle"
} 2>&1 | tee .dart_tool/iphone-install.log
