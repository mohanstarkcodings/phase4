Create Database company_db;

USE company_db;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1,'Tony','IT',50000),
(2,'John','HR',45000),
(3,'Banner','IT',60000),
(4,'Stark','Management',100000);

# Example 1: Procedure Without Parameters
DELIMITER //

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM employees;
END //

DELIMITER ;

## Execute Procedure
CALL GetAllEmployees();

# Example 2: Procedure With Input Parameter
DELIMITER //

CREATE PROCEDURE GetEmployeeById(IN emp_id INT)
BEGIN
    SELECT *
    FROM employees
    WHERE id = emp_id;
END //

DELIMITER ;

CALL GetEmployeeById(3);

# Example 3: Insert Data Using Procedure
DELIMITER //

CREATE PROCEDURE AddEmployee(
    IN p_id INT,
    IN p_name VARCHAR(50),
    IN p_department VARCHAR(50),
    IN p_salary DECIMAL(10,2)
)
BEGIN
    INSERT INTO employees
    VALUES (
        p_id,
        p_name,
        p_department,
        p_salary
    );
END //

DELIMITER ;

#execute procedure
CALL AddEmployee(
    5,
    'Peter',
    'Sales',
    55000
);

SELECT * FROM employees;

# Example 4: Update Data Using Procedure
DELIMITER //

CREATE PROCEDURE UpdateSalary(
    IN emp_id INT,
    IN new_salary DECIMAL(10,2)
)
BEGIN
    UPDATE employees
    SET salary = new_salary
    WHERE id = emp_id;
END //

DELIMITER ;

#execute procedure
CALL UpdateSalary(1,70000);

# Example 5: Delete Data Using Procedure
DELIMITER //

CREATE PROCEDURE DeleteEmployee(
    IN emp_id INT
)
BEGIN
    DELETE FROM employees
    WHERE id = emp_id;
END //

DELIMITER ;

#execute procedure
CALL DeleteEmployee(2);

# View Existing Procedures
SHOW PROCEDURE STATUS;

# Delete Procedure
DROP PROCEDURE GetAllEmployees;