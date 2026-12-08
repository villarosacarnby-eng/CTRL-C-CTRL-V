
-- =====================================================
-- S3-DBA-05: HR Demo Data
-- Assign Jaydee Pamplena as CEO.
-- Department: Executive
-- =====================================================

INSERT INTO public.job_history (
    employee_id,
    effective_date,
    job_id,
    department_id,
    annual_salary,
    status,
    created_at,
    updated_at,
    updated_by_name
)
SELECT
    e.id,
    DATE '2026-12-09',
    j.id,
    d.id,
    100000,
    'active',
    NOW(),
    NOW(),
    'S3-DBA-05 Demo Seed'
FROM public.employees e
JOIN public.jobs j
    ON j.job_code = 'J-001'
JOIN public.departments d
    ON d.department_code = 'D-002'
WHERE e.employee_number = 'E-003'
ON CONFLICT (employee_id, effective_date)
WHERE status = 'active'
DO NOTHING;

-- =====================================================
-- VALIDATION: Review Jaydee's current job and department
-- =====================================================

SELECT *
FROM public.employee_current_job_department
WHERE employee_number = 'E-003';
