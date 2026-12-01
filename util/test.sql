-- SELECT
--  @@VERSION AS SQLServerVersion,
--  @@SERVERNAME AS ServerName,
--  DB_NAME() AS CurrentDatabase;

-- --  CREATE DATABASE EmployeeDB;

-- USE EmployeeDB;
-- SELECT * FROM employees;

-- SELECT TABLE_NAME
-- FROM INFORMATION_SCHEMA.TABLES
-- WHERE TABLE_TYPE = 'BASE TABLE'
-- ORDER BY TABLE_NAME;

DELETE FROM dept_manager
WHERE dept_no = 'd003';
SELECT * FROM dept_manager;