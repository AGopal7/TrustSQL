-- Creates the read-only role used by src/evaluate_*.py. Run as a superuser against the target DB.
-- Passwordless local (trust/peer) auth is assumed, as in the existing setup.
DO $$ BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'trustsql_reader') THEN
    CREATE ROLE trustsql_reader LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
  END IF;
END $$;
GRANT CONNECT ON DATABASE trustsql TO trustsql_reader;
GRANT USAGE ON SCHEMA public TO trustsql_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO trustsql_reader;
