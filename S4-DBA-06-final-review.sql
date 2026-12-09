-- S4-DBA-06: Final database review (read-only checks)
-- Run these against the target environment before preparing a rebuild.
-- This file intentionally does not DROP, CREATE, ALTER, DELETE, or TRUNCATE.

-- 1. Tables in public schema
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- 2. Views in public schema
SELECT table_name
FROM information_schema.views
WHERE table_schema = 'public'
ORDER BY table_name;

-- 3. Constraints and delete/update rules
SELECT
    conrelid::regclass AS table_name,
    conname,
    contype,
    pg_get_constraintdef(oid) AS definition
FROM pg_constraint
WHERE connamespace = 'public'::regnamespace
ORDER BY conrelid::regclass::text, conname;

-- 4. Migration tracking table, if present
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'supabase_migrations'
ORDER BY table_name;

-- 5. Index inventory
SELECT schemaname, tablename, indexname, indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;
