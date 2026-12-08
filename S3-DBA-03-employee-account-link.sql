
-- =====================================================
-- S3-DBA-03: Employee Account Link
-- Link login profiles to HR employee records.
-- =====================================================

-- Add employee reference to login profiles.
ALTER TABLE public.profiles
ADD COLUMN IF NOT EXISTS employee_id UUID;

-- Add foreign key to HR employees.
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'profiles_employee_id_fkey'
          AND conrelid = 'public.profiles'::regclass
    ) THEN
        ALTER TABLE public.profiles
        ADD CONSTRAINT profiles_employee_id_fkey
        FOREIGN KEY (employee_id)
        REFERENCES public.employees(id)
        ON DELETE SET NULL;
    END IF;
END $$;

-- Ensure one employee is linked to at most one profile.
CREATE UNIQUE INDEX IF NOT EXISTS uq_profiles_employee_id
ON public.profiles(employee_id)
WHERE employee_id IS NOT NULL;

-- Document the relationship.
COMMENT ON COLUMN public.profiles.employee_id IS
'Optional link from a Supabase login profile to its HR employee record in public.employees.';

-- =====================================================
-- VALIDATION 1: Check duplicate employee links
-- Expected result: 0 rows
-- =====================================================

SELECT
    employee_id,
    COUNT(*) AS linked_accounts
FROM public.profiles
WHERE employee_id IS NOT NULL
GROUP BY employee_id
HAVING COUNT(*) > 1;

-- =====================================================
-- VALIDATION 2: Review employee account links
-- =====================================================

SELECT
    p.id AS profile_id,
    p.first_name,
    p.last_name,
    p.email,
    p.role,
    p.employee_id,
    e.employee_number
FROM public.profiles p
LEFT JOIN public.employees e
    ON e.id = p.employee_id
ORDER BY p.first_name, p.last_name;
