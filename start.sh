#!/usr/bin/env bash
set -e

# Lightweight startup: clone Odoo 17 if not present, install deps, then run
ODOO_DIR=odoo
ODOO_BRANCH=17.0

# If Odoo source not present, clone shallow copy
if [ ! -d "$ODOO_DIR" ]; then
  echo "Cloning Odoo $ODOO_BRANCH from GitHub..."
  git clone --depth 1 --branch $ODOO_BRANCH https://github.com/odoo/odoo.git $ODOO_DIR
fi

# Install Python requirements (some are in requirements.txt; Odoo has its own too)
pip install -r requirements.txt || true
# Also install Odoo's requirements if present
if [ -f "$ODOO_DIR/requirements.txt" ]; then
  pip install -r $ODOO_DIR/requirements.txt || true
fi

: ${PORT:=10000}
: ${DATABASE_PORT:=5432}
: ${DATABASE_NAME:=odoo}

mkdir -p filestore

# Ensure env vars present
if [ -z "$DATABASE_HOST" ] || [ -z "$DATABASE_USER" ] || [ -z "$DATABASE_PASSWORD" ]; then
  echo "ERROR: DATABASE_HOST, DATABASE_USER and DATABASE_PASSWORD must be provided by Render's managed DB."
  exit 1
fi

# Run Odoo using default werkzeug server
echo "Starting Odoo..."
exec ./odoo/odoo-bin \
  -d ${DATABASE_NAME} \
  --db_host=${DATABASE_HOST} \
  --db_port=${DATABASE_PORT} \
  --db_user=${DATABASE_USER} \
  --db_password=${DATABASE_PASSWORD} \
  --addons-path=addons,odoo/addons \
  --http-port=${PORT} \
  --without-demo=all \
  --logfile=odoo.log
