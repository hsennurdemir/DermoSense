#!/usr/bin/env bash
# Prerequisites: approved IAM bindings, database app account, and Secret Manager version 1.
# Source directory is the isolated backend package; never deploy the repository root.
set -euo pipefail
project=dermosense-dshsd-2026
region=us-east1
service=dermosense-api
runtime_account=dermosense-api@dermosense-dshsd-2026.iam.gserviceaccount.com
build_account=dermosense-build@dermosense-dshsd-2026.iam.gserviceaccount.com
source_dir=${1:?Pass the extracted backend package directory}
[[ -f "$source_dir/Dockerfile" && -f "$source_dir/src/server.js" ]]
if [[ -e "$source_dir/.env" ]]; then
  printf 'Refusing to deploy a directory containing .env.\n' >&2
  exit 1
fi
gcloud run deploy "$service" \
  --project="$project" --region="$region" --platform=managed \
  --source="$source_dir" \
  --build-service-account="projects/$project/serviceAccounts/$build_account" \
  --service-account="$runtime_account" \
  --execution-environment=gen2 --cpu=1 --memory=1Gi \
  --cpu-throttling --min-instances=0 --max-instances=1 --concurrency=10 \
  --timeout=60 --port=8080 --ingress=all --allow-unauthenticated \
  --add-cloudsql-instances="$project:$region:dermosense-mysql" \
  --update-env-vars="NODE_ENV=production,HOST=0.0.0.0,DB_NAME=dermosense,DB_USER=dermosense_app,DB_SOCKET_PATH=/cloudsql/$project:$region:dermosense-mysql" \
  --update-secrets=DB_PASSWORD=dermosense-db-password:1 \
  --quiet
gcloud run services describe "$service" --project="$project" --region="$region" --format='value(status.url)'
printf '\nPublic API deployment ready. Validate health, catalogue and application authentication.\n'
