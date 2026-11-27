
#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "==> Instalando dependencias"
python -m pip install --require-hashes --only-binary=:all: -r requirements-ci.lock

echo "==> Creando tablas, catálogos y administrador inicial (si fue configurado)"
python deploy_init.py

echo "==> Aplicando migraciones Alembic"
alembic upgrade head

echo "==> Build de AgroDirecto finalizado"
