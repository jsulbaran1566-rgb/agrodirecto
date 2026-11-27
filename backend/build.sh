
#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"

echo "==> Instalando dependencias"

python -m pip install \
    --require-hashes \
    --only-binary=:all: \
    -r requirements-ci.lock

echo "==> Verificando dependencias"

python -m pip check

echo "==> Creando tablas, catálogos y administrador inicial (si fue configurado)"

python deploy_init.py

echo "==> Aplicando migraciones Alembic"

python -m alembic upgrade head

echo "==> Construcción de AgroDirecto finalizada"
