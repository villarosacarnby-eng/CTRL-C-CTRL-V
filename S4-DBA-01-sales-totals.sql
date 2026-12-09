-- S4-DBA-01: Sales totals and line amounts
-- Reference query using the supplied legacy schema names.
-- Verify live table/column names before using against production.

WITH line_amounts AS (
    SELECT
        s.transno,
        s.salesdate,
        sd.prodcode,
        sd.quantity,
        ph.unitprice,
        ROUND((sd.quantity * ph.unitprice)::numeric, 2) AS line_amount
    FROM public.sales s
    JOIN public.salesdetail sd
      ON sd.transno = s.transno
    JOIN LATERAL (
        SELECT p.unitprice
        FROM public.pricehist p
        WHERE p.prodcode = sd.prodcode
          AND p.effdate <= s.salesdate
        ORDER BY p.effdate DESC
        LIMIT 1
    ) ph ON TRUE
    WHERE COALESCE(s.is_deleted, FALSE) = FALSE
      AND COALESCE(sd.is_deleted, FALSE) = FALSE
)
SELECT
    transno,
    salesdate,
    SUM(line_amount) AS sales_total
FROM line_amounts
GROUP BY transno, salesdate
ORDER BY salesdate, transno;

-- Detail-level query:
-- SELECT transno, prodcode, quantity, unitprice, line_amount
-- FROM line_amounts ORDER BY transno, prodcode;
