CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Tony', 'IT', 50000),
(2, 'John', 'HR', 45000),
(3, 'Banner', 'IT', 60000),
(4, 'Stark', 'Management', 100000);

CREATE VIEW employee_view AS
SELECT name, department
FROM employees;

SELECT * FROM employee_view;

CREATE VIEW it_employees AS
SELECT *
FROM employees
WHERE department = 'IT';

SELECT * FROM it_employees;

-- Check Existing Views
SHOW FULL TABLES WHERE Table_type = 'VIEW';

-- Delete View
DROP VIEW employee_view;

drop database company_db;
