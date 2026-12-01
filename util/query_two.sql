WITH dept_manager_salary AS (
    SELECT dm.dept_no, s.salary
    FROM dept_manager dm
    JOIN salaries s ON dm.emp_no = s.emp_no AND s.to_date = '9999-01-01'
    WHERE dm.to_date = '9999-01-01'
)
SELECT e.emp_no, e.first_name, e.last_name
FROM employees e
JOIN salaries s ON e.emp_no = s.emp_no AND s.to_date = '9999-01-01'
JOIN dept_emp de ON e.emp_no = de.emp_no AND de.to_date = '9999-01-01'
JOIN dept_manager_salary dms ON de.dept_no = dms.dept_no
WHERE s.salary > dms.salary
ORDER BY de.dept_no, e.emp_no;
-- assume one manager per department