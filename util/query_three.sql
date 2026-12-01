-- SELECT d.dept_name, MAX(s.salary) AS max_salary
-- FROM employees e
-- JOIN salaries s ON e.emp_no = s.emp_no AND s.to_date = '9999-01-01'
-- JOIN dept_emp de ON e.emp_no = de.emp_no AND de.to_date = '9999-01-01'
-- JOIN departments d ON de.dept_no = d.dept_no
-- GROUP BY d.dept_name, d.dept_no

-- Customer Service	64254
-- Development	88958
-- Human Resources	94692
-- Marketing	99651
-- Production	96646

With department_salaries AS (
    SELECT 
        e.emp_no, 
        e.first_name,
        e.last_name,
        d.dept_no, 
        d.dept_name,
        s.salary, 
        DENSE_RANK() OVER (PARTITION BY d.dept_no ORDER BY s.salary DESC) AS salary_rank,
        -- COUNT(*) OVER (PARTITION BY d.dept_no) AS employee_count
    FROM employees e
    JOIN salaries s ON e.emp_no = s.emp_no AND s.to_date = '9999-01-01'
    JOIN dept_emp de ON de.emp_no = e.emp_no AND de.to_date = '9999-01-01'
    JOIN departments d ON de.dept_no = d.dept_no
)
SELECT *
FROM department_salaries ds
WHERE salary_rank <= 1
ORDER BY ds.dept_no, ds.salary_rank
-- Seems some active dept_emp have no active salary? inconsistent data, but just ignored for now
-- e.g. Finance has no entry