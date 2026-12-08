WITH params AS (
    SELECT DATE '2026-12-08' AS as_of_date
)

SELECT
    p.prodcode,
    p.description,
    params.as_of_date,
    ph.effdate AS price_effective_date,
    ph.unitprice AS current_unit_price
FROM public.product_active p
CROSS JOIN params
LEFT JOIN LATERAL (
    SELECT
        h.effdate,
        h.unitprice
    FROM public.pricehist h
    WHERE h.prodcode = p.prodcode
      AND h.is_deleted = false
      AND h.effdate <= params.as_of_date
    ORDER BY h.effdate DESC
    LIMIT 1
) ph ON true
ORDER BY p.prodcode;

SELECT
    prodcode,
    effdate,
    unitprice
FROM public.pricehist
WHERE prodcode = 'YOUR_PRODUCT_CODE'
  AND is_deleted = false
  AND effdate <= DATE '2026-12-08'
ORDER BY effdate DESC;
