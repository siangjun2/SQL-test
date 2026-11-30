CREATE TABLE titles (
    emp_no INT FOREIGN KEY REFERENCES employees(emp_no),
    title VARCHAR(50) NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE,

    CONSTRAINT pk_titles PRIMARY KEY (emp_no, title, from_date)
)