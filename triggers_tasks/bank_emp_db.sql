CREATE DATABASE bank_emp_tri_db;

USE bank_emp_tri_db;

CREATE TABLE employee
(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employee VALUES
(101, 'Arun', 40000),
(102, 'Meena', 45000),
(103, 'Ravi', 50000);


-- Now create an audit table:

CREATE TABLE salary_audit
(
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Update salary trigger

DELIMITER //

CREATE TRIGGER trg_salary_update
AFTER UPDATE ON employee
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN

        INSERT INTO salary_audit
        (emp_id,old_salary,new_salary)
        VALUES
        (NEW.emp_id,OLD.salary,NEW.salary);

    END IF;

END //
DELIMETER;

-- Update salary and check trigger

UPDATE employee
SET salary = 50000
WHERE emp_id = 101;

-- Now let's make a trigger that prevents invalid salary.

DELIMETER //

CREATE TRIGGER trg_check_salary
BEFORE INSERT ON employee
FOR EACH ROW
BEGIN

    IF NEW.SALARY < 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be negative';

    END IF;

END //

DELIMETER ;

-- Now try inserting negative values

INSERT INTO employee
VALUES
(104, 'Kumar', -10000);


