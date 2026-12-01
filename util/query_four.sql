With active_manager AS (
    SELECT dm.dept_no, dm.emp_no
    FROM dept_manager dm
    WHERE dm.to_date = '9999-01-01'
)
SELECT e.emp_no, e.first_name, e.last_name, de.dept_no
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no AND de.to_date = '9999-01-01'
WHERE de.dept_no NOT IN (SELECT am.dept_no FROM active_manager am)
ORDER BY de.dept_no;