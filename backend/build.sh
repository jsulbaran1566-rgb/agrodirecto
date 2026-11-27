#!/usr/bin/env bash

set -euo pipefail

echo "==> Instalando dependencias"

python -m pip install --upgrade --only-binary=:all: pip

python -m pip install --only-binary=:all: -r requirements.txt

echo "==> Creando tablas, catalogos y administrador inicial (si fue configurado)"

python deploy_init.py

echo "==> Aplicando migraciones Alembic"

alembic upgrade head

echo "==> Construccion de AgroDirecto finalizada"