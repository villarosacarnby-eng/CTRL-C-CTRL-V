
-- =====================================================
-- S3-DBA-02: Job History Validation
-- Prevent duplicate active effective dates per employee.
-- =====================================================

-- Ensure each employee has only one active job history
-- record for a specific effective date.

CREATE UNIQUE INDEX IF NOT EXISTS uq_jobhist_active_date
ON public.job_history (employee_id, effective_date)
WHERE status = 'active';

-- =====================================================
-- VALIDATION 1: Check duplicate active effective dates
-- Expected result: 0 rows
-- =====================================================

SELECT
    employee_id,
    effective_date,
    COUNT(*) AS duplicate_count
FROM public.job_history
WHERE status = 'active'
GROUP BY employee_id, effective_date
HAVING COUNT(*) > 1;

-- =====================================================
-- VALIDATION 2: Review existing job history records
-- =====================================================

SELECT
    id,
    employee_id,
    effective_date,
    job_id,
    department_id,
    annual_salary,
    status
FROM public.job_history
ORDER BY employee_id, effective_date;
