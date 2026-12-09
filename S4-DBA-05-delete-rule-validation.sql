-- S4-DBA-05: Read-only verification of sales delete rules
-- No DELETE/UPDATE statements are performed.

-- 1. Foreign keys referencing sales
SELECT
    con.conname AS constraint_name,
    child.relname AS child_table,
    pg_get_constraintdef(con.oid) AS definition
FROM pg_constraint con
JOIN pg_class child ON child.oid = con.conrelid
JOIN pg_class parent ON parent.oid = con.confrelid
JOIN pg_namespace ns ON ns.oid = child.relnamespace
WHERE con.contype = 'f'
  AND ns.nspname = 'public'
  AND parent.relname = 'sales'
ORDER BY child.relname, con.conname;

-- 2. Triggers on sales, salesdetail, and payment
SELECT
    c.relname AS table_name,
    t.tgname AS trigger_name,
    pg_get_triggerdef(t.oid) AS trigger_definition
FROM pg_trigger t
JOIN pg_class c ON c.oid = t.tgrelid
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE NOT t.tgisinternal
  AND n.nspname = 'public'
  AND c.relname IN ('sales', 'salesdetail', 'payment')
ORDER BY c.relname, t.tgname;

-- 3. Counts of related rows (legacy schema names)
SELECT
    (SELECT COUNT(*) FROM public.sales) AS sales_count,
    (SELECT COUNT(*) FROM public.salesdetail) AS salesdetail_count,
    (SELECT COUNT(*) FROM public.payment) AS payment_count;

-- Review expected behavior: sales parent rows must not be hard-deleted
-- while referenced by salesdetail or payment. Verify actual FK actions
-- and soft-delete guard triggers; do not add/delete constraints blindly.
