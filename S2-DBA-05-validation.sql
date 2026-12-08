
-- 1. Validate customer demo data
SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT custno) AS unique_customers,
    COUNT(*) FILTER (WHERE is_deleted = false) AS active_customers
FROM public.customer;

-- 2. Validate product demo data
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT prodcode) AS unique_products,
    COUNT(*) FILTER (WHERE is_deleted = false) AS active_products
FROM public.product;

-- 3. Validate price history demo data
SELECT
    COUNT(*) AS total_price_history,
    COUNT(DISTINCT (prodcode, effdate)) AS unique_price_records
FROM public.pricehist
WHERE is_deleted = false;

-- 4. Check if every product has price history
SELECT
    COUNT(*) AS total_price_history,
    COUNT(DISTINCT ph.prodcode) AS products_with_price,
    COUNT(*) FILTER (WHERE p.prodcode IS NULL) AS products_not_found
FROM public.pricehist ph
LEFT JOIN public.product p
    ON p.prodcode = ph.prodcode
WHERE ph.is_deleted = false;
