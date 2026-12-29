#!/bin/sh
# one schema and one login role per service; each role can only use its own schema
set -eu
run() { psql -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB" "$@"; }

run -c "REVOKE ALL ON SCHEMA public FROM PUBLIC;" -c "REVOKE ALL ON DATABASE ${POSTGRES_DB} FROM PUBLIC;"

for service in identity stats; do
  eval "password=\$DB_PASSWORD_$(echo "$service" | tr a-z A-Z)"
  run -v role="bidbowl_${service}" -v schema="$service" -v password="$password" -v db="$POSTGRES_DB" <<'SQL'
CREATE ROLE :"role" LOGIN PASSWORD :'password';
CREATE SCHEMA :"schema" AUTHORIZATION :"role";
GRANT CONNECT ON DATABASE :"db" TO :"role";
ALTER ROLE :"role" SET search_path = :"schema";
SQL
done
