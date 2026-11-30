CREATE TABLE dept_emp (
    emp_no INT FOREIGN KEY REFERENCES employees(emp_no),
    dept_no CHAR(4) FOREIGN KEY REFERENCES departments(dept_no),
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    CONSTRAINT pk_dept_emp PRIMARY KEY (emp_no, dept_no)
)