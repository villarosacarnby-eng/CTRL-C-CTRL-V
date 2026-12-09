-- S4-DBA-04: Audit log query with filters
-- The supplied source schema defines audit_log columns:
-- audit_id, table_name, action, record_key, old_values, new_values,
-- action_by, action_at.
-- Confirm the live audit_log table exists and has these columns first.

SELECT
    audit_id, table_name, action, record_key,
    old_values, new_values, action_by, action_at
FROM public.audit_log
WHERE (NULLIF(:filter_table, '') IS NULL OR table_name = :filter_table)
  AND (NULLIF(:filter_action, '') IS NULL OR action = :filter_action)
  AND (NULLIF(:filter_user, '') IS NULL OR action_by ILIKE '%' || :filter_user || '%')
  AND (:date_from IS NULL OR action_at >= :date_from::timestamptz)
  AND (:date_to IS NULL OR action_at < (:date_to::date + INTERVAL '1 day'))
ORDER BY action_at DESC, audit_id DESC
LIMIT COALESCE(:top_n, 100);

-- Supabase SQL Editor note:
-- Replace named parameters with literal values when testing, e.g.
-- NULLIF('sales', '') and '2026-01-01'::timestamptz.
