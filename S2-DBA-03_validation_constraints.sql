
-- ============================================================================
-- HOPE ERP
-- Sprint 2 - S2-DBA-03
-- Validation Constraints: payterm and unit
--
-- Original instructor tables:
--   public.customer
--   public.product
--
-- Existing constraints:
--   customer.pay_ck
--   product.unit_ck
--
-- This script verifies existing constraints and data.
-- It does not modify database records or schema.
-- ============================================================================


-- 1. Verify customer payment term constraint

SELECT
    conname AS constraint_name,
    conrelid::regclass AS table_name,
    pg_get_constraintdef(oid) AS constraint_definition
FROM pg_constraint
WHERE conrelid = 'public.customer'::regclass
  AND conname = 'pay_ck';


-- 2. Verify product unit constraint

SELECT
    conname AS constraint_name,
    conrelid::regclass AS table_name,
    pg_get_constraintdef(oid) AS constraint_definition
FROM pg_constraint
WHERE conrelid = 'public.product'::regclass
  AND conname = 'unit_ck';


-- 3. Verify existing customer payment terms

SELECT
    payterm,
    COUNT(*) AS total_records
FROM public.customer
GROUP BY payterm
ORDER BY payterm;


-- 4. Verify existing product units

SELECT
    unit,
    COUNT(*) AS total_records
FROM public.product
GROUP BY unit
ORDER BY unit;


-- 5. Check for invalid customer payment terms

SELECT *
FROM public.customer
WHERE payterm IS NOT NULL
  AND payterm NOT IN ('COD', '30D', '45D');


-- 6. Check for invalid product units

SELECT *
FROM public.product
WHERE unit IS NOT NULL
  AND unit NOT IN ('ea', 'pc');


-- ============================================================================
-- END OF S2-DBA-03
-- ============================================================================
