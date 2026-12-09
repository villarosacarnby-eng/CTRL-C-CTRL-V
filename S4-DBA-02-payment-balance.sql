-- S4-DBA-02: Payment balance view
-- Reference query using supplied legacy names.
-- Run only after confirming the live schema and whether this view already exists.

CREATE OR REPLACE VIEW public.payment_balance AS
WITH line_amounts AS (
    SELECT
        s.transno,
        SUM(sd.quantity * ph.unitprice)::numeric(12,2) AS sales_total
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
    GROUP BY s.transno
),
payments AS (
    SELECT
        p.transno,
        SUM(p.amount)::numeric(12,2) AS total_paid
    FROM public.payment p
    WHERE COALESCE(p.is_deleted, FALSE) = FALSE
    GROUP BY p.transno
)
SELECT
    s.transno,
    COALESCE(la.sales_total, 0)::numeric(12,2) AS sales_total,
    COALESCE(py.total_paid, 0)::numeric(12,2) AS total_paid,
    (COALESCE(la.sales_total, 0) - COALESCE(py.total_paid, 0))::numeric(12,2) AS balance
FROM public.sales s
LEFT JOIN line_amounts la ON la.transno = s.transno
LEFT JOIN payments py ON py.transno = s.transno
WHERE COALESCE(s.is_deleted, FALSE) = FALSE;

-- Validation:
-- SELECT COUNT(*) FROM public.payment_balance;
-- SELECT * FROM public.payment_balance ORDER BY transno LIMIT 20;
