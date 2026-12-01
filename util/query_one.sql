SELECT
    e.first_name,
    e.last_name,
    e.emp_no,
    d.dept_no,
    d.dept_name
FROM employees AS e
JOIN dept_emp AS de ON e.emp_no = de.emp_no
JOIN departments AS d ON de.dept_no = d.dept_no
WHERE de.to_date = '9999-01-01'
ORDER BY d.dept_no, e.emp_no;
-- I assume list all current employees? Otherwise old records may cause one employee to appear in multiple departments.
