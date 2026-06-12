CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50)
);

CREATE TABLE employee_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    message VARCHAR(255)
);


DELIMITER //
CREATE TRIGGER trg_after_insert
AFTER INSERT
ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employee_logs(message)
    VALUES ('New employee added');
END //
DELIMITER ;

## Insert Employee
INSERT INTO employees VALUES (1,'Tony','IT');

## Check Logs
SELECT * FROM employee_logs;

# Example 2: Log Employee Name
### NEW Keyword
`NEW` refers to the row being inserted.

DELIMITER //
CREATE TRIGGER trg_employee_insert
AFTER INSERT
ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employee_logs(message)
    VALUES (
        CONCAT(
            NEW.name,
            ' joined the company'
        )
    );
END //
DELIMITER ;

INSERT INTO employees VALUES (2,'John','HR');

## Check Logs
SELECT * FROM employee_logs;

# Example 3: AFTER UPDATE Trigger
CREATE TABLE salary_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    message VARCHAR(255)
);

ALTER TABLE employees ADD salary DECIMAL(10,2);

DELIMITER //
CREATE TRIGGER trg_after_update
AFTER UPDATE
ON employees
FOR EACH ROW
BEGIN
    INSERT INTO salary_logs(message)
    VALUES (
        CONCAT(
            OLD.name,
            ' salary changed from ',
            OLD.salary,
            ' to ',
            NEW.salary
        )
    );
END //

DELIMITER ;

## Update Salary
UPDATE employees SET salary = 70000 WHERE id = 1;

## Check Logs
SELECT * FROM salary_logs;

### OLD and NEW
OLD = Before Update
NEW = After Update

Example:
OLD.salary = 50000
NEW.salary = 70000

# Example 4: AFTER DELETE Trigger
CREATE TABLE deleted_employee_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    message VARCHAR(255)
);

DELIMITER //
CREATE TRIGGER trg_after_delete
AFTER DELETE
ON employees
FOR EACH ROW
BEGIN
    INSERT INTO deleted_employee_logs(message)
    VALUES (
        CONCAT(
            OLD.name,
            ' was deleted'
        )
    );
END //

DELIMITER ;

DELETE FROM employees WHERE id = 2;

# Show Existing Triggers
SHOW TRIGGERS;

# Delete Trigger
DROP TRIGGER trg_after_insert;

# Memory Trick
Trigger = Automatic Event Handler

# Most Important Keywords
| Keyword      | Meaning                             |
| ------------ | ----------------------------------- |
| BEFORE       | Before operation                    |
| AFTER        | After operation                     |
| NEW          | New row values                      |
| OLD          | Previous row values                 |
| FOR EACH ROW | Trigger runs for every affected row |