#!/usr/bin/env bash
# Run manually in Cloud Shell: password entry stays with the account owner.
set -euo pipefail
umask 077
project=dermosense-dshsd-2026
secret=dermosense-db-password
command -v mysql >/dev/null
command -v gcloud >/dev/null
if gcloud secrets describe "$secret" --project="$project" >/dev/null 2>&1; then
  printf 'Secret already exists. Stop and check the existing setup before retrying.\n' >&2
  exit 1
fi
read -r -s -p 'Yeni uygulama DB parolasi (16-128 harf/rakam/_/-): ' app_password
printf '\n'
read -r -s -p 'Yeni uygulama DB parolasini tekrar yaz: ' confirmation
printf '\n'
if [[ "$app_password" != "$confirmation" || ! "$app_password" =~ ^[A-Za-z0-9_-]{16,128}$ ]]; then
  printf 'Parolalar ayni olmali; 16-128 harf/rakam/_/- kullan. Islem yapilmadi.\n' >&2
  exit 1
fi
task_dir=$(mktemp -d "$HOME/dermosense-db-setup.XXXXXXXX")
cleanup() { unset app_password confirmation; rm -f "$task_dir/setup.sql" "$task_dir/client.cnf" "$task_dir/password"; rmdir "$task_dir"; }
trap cleanup EXIT
printf '%s' "$app_password" > "$task_dir/password"
cat > "$task_dir/setup.sql" <<SQL
CREATE USER 'dermosense_app'@'%' IDENTIFIED BY '$app_password';
GRANT SELECT, INSERT, UPDATE, DELETE ON dermosense.* TO 'dermosense_app'@'%';
SQL
printf 'Simdi BULUTTAKI root parolani gir. Yerel Mac/MySQL parolasi degil.\n'
mysql --protocol=TCP --host=127.0.0.1 --port=3307 --user=root --password --get-server-public-key dermosense < "$task_dir/setup.sql"
cat > "$task_dir/client.cnf" <<CFG
[client]
host=127.0.0.1
port=3307
user=dermosense_app
password=$app_password
protocol=TCP
get-server-public-key
CFG
mysql --defaults-extra-file="$task_dir/client.cnf" --batch --skip-column-names dermosense --execute='SELECT COUNT(*) AS product_count FROM products;'
gcloud secrets create "$secret" --project="$project" --replication-policy=user-managed --locations=us-east1 --data-file="$task_dir/password" --quiet
printf '\nDERMOSENSE_DB_ACCOUNT_AND_SECRET_READY\n'
