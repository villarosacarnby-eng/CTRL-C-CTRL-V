
-- ============================================================================
-- HOPE ERP
-- Sprint 2 - S2-DBA-04
-- Verify Child-Record Delete Protection
--
-- Original instructor tables:
--   customer
--   product
--   sales
--   pricehist
--   salesdetail
--
-- Verification only. No records or schema are modified.
-- ============================================================================


-- 1. Verify foreign key relationships and delete rules

SELECT
    tc.table_name AS child_table,
    kcu.column_name AS child_column,
    ccu.table_name AS parent_table,
    ccu.column_name AS parent_column,
    rc.constraint_name,
    rc.delete_rule
FROM information_schema.referential_constraints rc
JOIN information_schema.table_constraints tc
    ON tc.constraint_name = rc.constraint_name
   AND tc.constraint_schema = rc.constraint_schema
JOIN information_schema.key_column_usage kcu
    ON kcu.constraint_name = tc.constraint_name
   AND kcu.constraint_schema = tc.constraint_schema
JOIN information_schema.constraint_column_usage ccu
    ON ccu.constraint_name = rc.constraint_name
   AND ccu.constraint_schema = rc.constraint_schema
WHERE tc.constraint_schema = 'public'
  AND ccu.table_name IN ('customer', 'product')
ORDER BY ccu.table_name, tc.table_name;


-- 2. Verify DELETE-blocking triggers

SELECT
    event_object_table AS table_name,
    trigger_name,
    action_timing,
    event_manipulation,
    action_statement
FROM information_schema.triggers
WHERE trigger_schema = 'public'
  AND event_object_table IN ('customer', 'product')
  AND event_manipulation = 'DELETE'
ORDER BY event_object_table, trigger_name;


-- 3. Verify hard-delete protection function

SELECT
    p.proname AS function_name,
    pg_get_functiondef(p.oid) AS function_definition
FROM pg_proc p
JOIN pg_namespace n
    ON n.oid = p.pronamespace
WHERE n.nspname = 'public'
  AND p.proname = 'trg_block_hard_delete';


-- ============================================================================
-- EXPECTED VERIFIED RELATIONSHIPS
--
-- sales.custno       -> customer.custno  (NO ACTION)
-- pricehist.prodcode -> product.prodcode (NO ACTION)
-- salesdetail.prodcode -> product.prodcode (NO ACTION)
--
-- Existing DELETE triggers:
-- customer_bd_block
-- product_bd_block
--
-- No DELETE or UPDATE statements are executed by this script.
-- ============================================================================
