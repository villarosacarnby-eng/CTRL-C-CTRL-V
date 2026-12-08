
-- =====================================================
-- S3-DBA-04: Child-Record Delete Validation
-- Verify foreign key delete rules for HR records.
-- =====================================================

-- Check foreign keys referencing employees,
-- departments, and jobs.

SELECT
    tc.table_name AS child_table,
    kcu.column_name AS child_column,
    ccu.table_name AS parent_table,
    ccu.column_name AS parent_column,
    rc.delete_rule
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.constraint_schema = kcu.constraint_schema
JOIN information_schema.constraint_column_usage ccu
    ON ccu.constraint_name = tc.constraint_name
    AND ccu.constraint_schema = tc.constraint_schema
JOIN information_schema.referential_constraints rc
    ON rc.constraint_name = tc.constraint_name
    AND rc.constraint_schema = tc.constraint_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND ccu.table_schema = 'public'
  AND ccu.table_name IN (
      'employees',
      'departments',
      'jobs'
  )
ORDER BY
    ccu.table_name,
    tc.table_name;

-- =====================================================
-- VALIDATION 2: Review job history references
-- =====================================================

SELECT
    jh.id,
    jh.employee_id,
    e.employee_number,
    jh.job_id,
    j.job_code,
    jh.department_id,
    d.department_code,
    jh.effective_date,
    jh.status
FROM public.job_history jh
LEFT JOIN public.employees e
    ON e.id = jh.employee_id
LEFT JOIN public.jobs j
    ON j.id = jh.job_id
LEFT JOIN public.departments d
    ON d.id = jh.department_id
ORDER BY jh.effective_date DESC;
