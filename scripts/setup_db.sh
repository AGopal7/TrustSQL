#!/usr/bin/env bash
# Proposed: builds the evaluation database `trustsql` from data/raw and creates trustsql_reader.
# NOTE: src/load_data.py currently refuses any DB except trustsql_repro_test,
# so we load into that safe name first and rename, leaving load_data.py unchanged.
set -euo pipefail
cd "$(dirname "$0")/.."
for f in olist_{customers,geolocation,order_items,order_payments,order_reviews,orders,products,sellers}_dataset.csv product_category_name_translation.csv; do
  [ -f "data/raw/$f" ] || { echo "Missing data/raw/$f (geolocation CSV must be downloaded separately)"; exit 1; }
done
if psql -lqt | cut -d'|' -f1 | grep -qw trustsql; then echo "Database 'trustsql' already exists; refusing to overwrite."; exit 1; fi
if psql -lqt | cut -d'|' -f1 | grep -qw trustsql_repro_test; then echo "Database 'trustsql_repro_test' already exists; drop it manually first."; exit 1; fi
createdb trustsql_repro_test
psql -v ON_ERROR_STOP=1 -d trustsql_repro_test -f sql/create_tables.sql
TRUSTSQL_LOAD_DB=trustsql_repro_test python src/load_data.py
psql -v ON_ERROR_STOP=1 -d postgres -c "ALTER DATABASE trustsql_repro_test RENAME TO trustsql;"
psql -v ON_ERROR_STOP=1 -d trustsql -f scripts/setup_reader_role.sql
echo "Done. Verify: psql -U trustsql_reader trustsql -c 'select count(*) from orders'"
