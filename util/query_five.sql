WITH active_managers AS (
    SELECT dm.emp_no, dm.dept_no
    FROM dept_manager dm
    WHERE dm.to_date = '9999-01-01'
)
SELECT e.emp_no, e.first_name, e.last_name
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN active_managers am ON de.dept_no = am.dept_no
WHERE e.emp_no = am.emp_no