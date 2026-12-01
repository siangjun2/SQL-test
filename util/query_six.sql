WITH active_managers AS (
    SELECT dm.dept_no, dm.emp_no, e.hire_date
    FROM dept_manager dm
    JOIN employees e ON e.emp_no = dm.emp_no
    WHERE dm.to_date = '9999-01-01'
)
SELECT e.emp_no, e.first_name, e.last_name, de.dept_no, e.hire_date, am.hire_date AS manager_hire_date
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN active_managers am ON am.dept_no = de.dept_no
WHERE e.hire_date < am.hire_date
ORDER BY de.dept_no;