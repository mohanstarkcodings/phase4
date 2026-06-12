CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1,'Tony',50000),
(2,'John',45000),
(3,'Banner',60000);

# Example 1: Simple Function
DELIMITER //
CREATE FUNCTION doubleNumber(num INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN num * 2;
END //
DELIMITER ;

SELECT doubleNumber(10);

# Example 2:calculate bonus.
DELIMITER //
CREATE FUNCTION calculateBonus(
    salary DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN salary * 0.10;
END //
DELIMITER ;

SELECT calculateBonus(50000);

# Example 3: Use Function with Table Data
SELECT
    name,
    salary,
    calculateBonus(salary) AS bonus
FROM employees;

# Example 4: Calculate Tax
DELIMITER //
CREATE FUNCTION calculateTax(
    amount DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN amount * 0.18;
END //
DELIMITER ;

SELECT calculateTax(1000);

# Example 5: Full Name Function
CREATE TABLE users (
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

DELIMITER //
CREATE FUNCTION getFullName(
    fname VARCHAR(50),
    lname VARCHAR(50)
)
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    RETURN CONCAT(fname,' ',lname);
END //
DELIMITER ;

SELECT getFullName('Tony','Stark');

# Example 6: Grade Calculator

DELIMITER //
CREATE FUNCTION getGrade(
    marks INT
)
RETURNS VARCHAR(2)
DETERMINISTIC
BEGIN
    IF marks >= 90 THEN
        RETURN 'A';
    ELSEIF marks >= 75 THEN
        RETURN 'B';
    ELSE
        RETURN 'C';
    END IF;
END //
DELIMITER ;

SELECT getGrade(85);

# View Existing Functions
SHOW FUNCTION STATUS;

# Delete Function
DROP FUNCTION calculateBonus;

















When creating a **Stored Function**, MySQL often asks whether the function is **DETERMINISTIC** or **NOT DETERMINISTIC**.

## What does DETERMINISTIC mean?

It means: For the same input, the function always returns the same output.**

### Example

```sql
doubleSalary(5000)
```
Output:
10000

Again:

doubleSalary(5000)

Output:
10000

Same input → Same output

So this function is **DETERMINISTIC**.

## What is NOT DETERMINISTIC?

It means:The same input can produce different outputs.

### Example

```sql
SELECT NOW();

Output:
2026-06-11 10:00:00

A minute later:

```sql
SELECT NOW();

Output:
2026-06-11 10:01:00

Same query, different result.

So it's **NOT DETERMINISTIC**.