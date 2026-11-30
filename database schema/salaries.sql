CREATE TABLE salaries (
    emp_no INT FOREIGN KEY REFERENCES employees(emp_no),
    from_date DATE NOT NULL,
    salary INT NOT NULL,
    to_date DATE NOT NULL,
    CONSTRAINT pk_salaries PRIMARY KEY (emp_no, from_date)
)