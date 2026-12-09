#!/usr/bin/env bash
set -euo pipefail

echo "=== [102137] Trien khai VIMARU News Portal (Production) ==="

if ! command -v docker >/dev/null 2>&1; then
  echo "Cai dat Docker Engine..."
  curl -fsSL https://get.docker.com | sh
  sudo usermod -aG docker "$USER" || true
fi

if [ ! -f .env ]; then
  cp .env_102137.example .env
  echo "Da tao .env tu .env_102137.example - hay cap nhat JWT_SECRET va ADMIN_PASSWORD cho production!"
fi

docker compose -f docker-compose.prod_102137.yml up -d --build
docker compose -f docker-compose.prod_102137.yml ps

echo "Kiem tra reverse proxy:"
curl -fsS "http://localhost:${PROD_PORT:-80}/api/health" && echo ""
curl -fsS "http://localhost:${PROD_PORT:-80}/auth-api/health" && echo ""
echo "Hoan tat trien khai!"
