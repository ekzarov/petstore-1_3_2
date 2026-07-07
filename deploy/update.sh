#!/usr/bin/env bash
# Ship the current PetStore branch to the demo server and restart only PetStore.
set -euo pipefail

SERVER="${SERVER:-root@91.98.17.159}"
KEY="${KEY:-$HOME/.ssh/xplanner_demo}"
BRANCH="${BRANCH:-$(git branch --show-current)}"
TARBALL=/tmp/petstore-deploy.tar.gz

echo "== packaging ${BRANCH} =="
git archive --format=tar.gz -o "${TARBALL}" "${BRANCH}"

echo "== uploading =="
scp -i "${KEY}" -o StrictHostKeyChecking=no "${TARBALL}" "${SERVER}:/tmp/petstore-deploy.tar.gz"

echo "== deploying PetStore =="
ssh -i "${KEY}" -o StrictHostKeyChecking=no "${SERVER}" '
  set -e
  mkdir -p /opt/petstore
  tar xzf /tmp/petstore-deploy.tar.gz -C /opt/petstore
  cd /opt/petstore

  if [ ! -f .env ]; then
    sql_password="Petstore_$(openssl rand -hex 8)!A1"
    jwt_key="$(openssl rand -base64 48)"
    {
      printf "PETSTORE_SQL_PASSWORD=%s\n" "$sql_password"
      printf "PETSTORE_JWT_KEY=%s\n" "$jwt_key"
      printf "PETSTORE_JWT_ISSUER=petstore-demo\n"
    } > .env
    chmod 600 .env
  fi

  if [ ! -f docker-compose.override.yml ]; then
    cp deploy/docker-compose.override.example.yml docker-compose.override.yml
  fi

  docker compose -f docker-compose.demo.yml -f docker-compose.override.yml up -d --build petstore-legacy petstore-sql
  docker compose -f docker-compose.demo.yml -f docker-compose.override.yml --profile migration run --rm petstore-migrator
  docker compose -f docker-compose.demo.yml -f docker-compose.override.yml up -d --build petstore-new-api petstore-new-ui

  curl -fsS --max-time 60 http://127.0.0.1:8081/petstore/Populate >/dev/null
  curl -fsS --max-time 60 http://127.0.0.1:8081/supplier/Populate >/dev/null
  docker ps --format "{{.Names}}: {{.Status}}"
'

echo "== smoke test =="
BASE=https://legacy-transformation-demo.olsys.dev
curl -s -o /dev/null -w "new ui:          %{http_code}\n" --max-time 20 "$BASE/petstore-new/"
curl -s -o /dev/null -w "new api:         %{http_code}\n" --max-time 20 "$BASE/petstore-new/api/catalog/categories"
curl -s -o /dev/null -w "legacy store:    %{http_code}\n" --max-time 20 "$BASE/petstore/"
curl -s -o /dev/null -w "legacy admin:    %{http_code}\n" --max-time 20 "$BASE/admin/"
curl -s -o /dev/null -w "legacy supplier: %{http_code}\n" --max-time 20 "$BASE/supplier/"
echo "done"
