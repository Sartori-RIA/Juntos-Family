#!/bin/bash
# Creates the test database on first Postgres volume init (docker-entrypoint-initdb.d).
set -e

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-'EOSQL'
	SELECT 'CREATE DATABASE juntos_family_test'
	WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'juntos_family_test')\gexec
EOSQL
