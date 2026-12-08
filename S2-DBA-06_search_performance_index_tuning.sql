
-- =====================================================
-- S2-DBA-06: Search Performance Check and Index Tuning
-- Role: Database Administrator
-- Database: HOPE ERP
-- =====================================================

-- 1. Inspect existing indexes
SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
  AND tablename IN (
      'customer',
      'product',
      'pricehist',
      'sales',
      'salesdetail'
  )
ORDER BY tablename, indexname;


-- 2. Check customer search performance
EXPLAIN
SELECT custno, custname
FROM public.customer
WHERE is_deleted = false
  AND custno = (
      SELECT custno
      FROM public.customer
      WHERE is_deleted = false
      LIMIT 1
  );


-- 3. Check product search performance
EXPLAIN
SELECT prodcode, description
FROM public.product
WHERE is_deleted = false
  AND prodcode = (
      SELECT prodcode
      FROM public.product
      WHERE is_deleted = false
      LIMIT 1
  );


-- 4. Check price history search performance
EXPLAIN
SELECT prodcode, effdate, unitprice
FROM public.pricehist
WHERE is_deleted = false
  AND prodcode = 'AD0001'
ORDER BY effdate DESC
LIMIT 1;


-- 5. Check table statistics
SELECT
    relname AS table_name,
    n_live_tup AS estimated_rows,
    n_dead_tup AS estimated_dead_rows
FROM pg_stat_user_tables
WHERE schemaname = 'public'
  AND relname IN ('customer', 'product', 'pricehist');


-- =====================================================
-- FINDINGS:
-- Customer and product searches use existing indexes.
-- Price history uses sequential scan and sorting.
-- The price history table contains only 79 estimated rows.
-- All three tables have zero estimated dead rows.
--
-- RECOMMENDATION:
-- Retain existing indexes.
-- No additional indexes are justified at this time.
-- No database structure or original records were changed.
-- =====================================================
