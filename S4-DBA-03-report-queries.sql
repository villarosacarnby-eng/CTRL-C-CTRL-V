-- S4-DBA-03: Seven report query patterns
-- HR queries use the observed live plural HR schema.
-- Sales/customer/product queries use legacy table/column names from supplied SQL.
-- Confirm the live schema before running those sales reports.

-- 1. Employee Master List
SELECT
    e.employee_number, e.first_name, e.last_name, e.gender,
    e.hire_date, e.separation_date, e.status AS employee_status,
    d.department_name, j.job_code, j.job_description, jh.annual_salary
FROM public.employees e
LEFT JOIN LATERAL (
    SELECT job_id, department_id, annual_salary
    FROM public.job_history
    WHERE employee_id = e.id AND status = 'active'
    ORDER BY effective_date DESC
    LIMIT 1
) jh ON TRUE
LEFT JOIN public.departments d ON d.id = jh.department_id
LEFT JOIN public.jobs j ON j.id = jh.job_id
ORDER BY e.employee_number;

-- 2. Active Employees
SELECT employee_number, first_name, last_name, gender, hire_date,
       separation_date, status
FROM public.employees
WHERE status = 'active'
ORDER BY employee_number;

-- 3. All Employees
SELECT employee_number, first_name, last_name, gender, hire_date,
       separation_date, status
FROM public.employees
ORDER BY employee_number;

-- 4. Employee Job History
SELECT e.employee_number, e.first_name, e.last_name,
       jh.effective_date, j.job_code, j.job_description,
       d.department_name, jh.annual_salary,
       jh.status AS history_status
FROM public.employees e
LEFT JOIN public.job_history jh ON jh.employee_id = e.id
LEFT JOIN public.jobs j ON j.id = jh.job_id
LEFT JOIN public.departments d ON d.id = jh.department_id
ORDER BY e.employee_number, jh.effective_date DESC;

-- 5. Top Customers (legacy mapping; current tested join returned 0 matches)
-- IMPORTANT: Do not present this report as validated until custno-to-customer
-- key mapping is confirmed in the live database.
SELECT c.customer_number, c.customer_name,
       COUNT(DISTINCT s.transno) AS total_transactions,
       SUM(sd.quantity * ph.unitprice)::numeric(12,2) AS total_sales
FROM public.customers c
JOIN public.sales s
  ON TRIM(s.custno::text) = TRIM(c.customer_number::text)
JOIN public.salesdetail sd ON sd.transno = s.transno
JOIN LATERAL (
    SELECT unitprice FROM public.pricehist
    WHERE prodcode = sd.prodcode AND effdate <= s.salesdate
    ORDER BY effdate DESC LIMIT 1
) ph ON TRUE
WHERE s.salesdate BETWEEN DATE '2010-01-01' AND DATE '2026-12-31'
  AND COALESCE(s.is_deleted, FALSE) = FALSE
  AND COALESCE(sd.is_deleted, FALSE) = FALSE
GROUP BY c.customer_number, c.customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 6. Top Products
SELECT sd.prodcode, pr.description,
       SUM(sd.quantity) AS units_sold,
       SUM(sd.quantity * ph.unitprice)::numeric(12,2) AS total_sales
FROM public.sales s
JOIN public.salesdetail sd ON sd.transno = s.transno
JOIN public.product pr ON pr.prodcode = sd.prodcode
JOIN LATERAL (
    SELECT unitprice FROM public.pricehist
    WHERE prodcode = sd.prodcode AND effdate <= s.salesdate
    ORDER BY effdate DESC LIMIT 1
) ph ON TRUE
WHERE s.salesdate BETWEEN DATE '2010-01-01' AND DATE '2026-12-31'
  AND COALESCE(s.is_deleted, FALSE) = FALSE
  AND COALESCE(sd.is_deleted, FALSE) = FALSE
GROUP BY sd.prodcode, pr.description
ORDER BY total_sales DESC
LIMIT 10;

-- 7. Top Sales (transactions)
SELECT s.transno, s.salesdate,
       SUM(sd.quantity * ph.unitprice)::numeric(12,2) AS sales_total
FROM public.sales s
JOIN public.salesdetail sd ON sd.transno = s.transno
JOIN LATERAL (
    SELECT unitprice FROM public.pricehist
    WHERE prodcode = sd.prodcode AND effdate <= s.salesdate
    ORDER BY effdate DESC LIMIT 1
) ph ON TRUE
WHERE s.salesdate BETWEEN DATE '2010-01-01' AND DATE '2026-12-31'
  AND COALESCE(s.is_deleted, FALSE) = FALSE
  AND COALESCE(sd.is_deleted, FALSE) = FALSE
GROUP BY s.transno, s.salesdate
ORDER BY sales_total DESC
LIMIT 10;
