-- S3-DBA-01: Employee Current Job and Department
-- Retrieves each employee's latest active job history record,
-- including job, department, and annual salary information.

CREATE OR REPLACE VIEW public.employee_current_job_department AS
SELECT
    e.id AS employee_id,
    e.employee_number,
    e.first_name,
    e.last_name,
    e.status AS employee_status,
    jh.effective_date AS current_effective_date,
    j.id AS job_id,
    j.job_code,
    j.job_description,
    d.id AS department_id,
    d.department_code,
    d.department_name,
    jh.annual_salary
FROM public.employees e
LEFT JOIN LATERAL (
    SELECT *
    FROM public.job_history
    WHERE employee_id = e.id
      AND status = 'active'
    ORDER BY effective_date DESC
    LIMIT 1
) jh ON TRUE
LEFT JOIN public.jobs j
    ON j.id = jh.job_id
LEFT JOIN public.departments d
    ON d.id = jh.department_id;

-- S3-DBA-01: Validate employee current job and department view

SELECT *
FROM public.employee_current_job_department
ORDER BY employee_number;
