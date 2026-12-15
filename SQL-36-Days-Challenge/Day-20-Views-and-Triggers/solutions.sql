-- Day 20 — Solutions (MySQL). Run schema.sql first.

-- Q1
CREATE VIEW it_employees AS
SELECT emp_id, emp_name, salary
FROM employees
WHERE department = 'IT';

-- Q2
CREATE VIEW high_salary_employees AS
SELECT emp_id, emp_name, department, salary
FROM employees
WHERE salary > 60000;

-- Q3
CREATE OR REPLACE VIEW it_employees AS
SELECT emp_id, emp_name, salary
FROM employees
WHERE department = 'IT' AND salary > 55000;

-- Q4
DROP VIEW high_salary_employees;

-- Q5
DELIMITER //
CREATE TRIGGER check_salary
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    IF NEW.salary < 0 THEN
        SET NEW.salary = 0;
    END IF;
END //
DELIMITER ;

-- Q6
DELIMITER //
CREATE TRIGGER salary_update_audit
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    INSERT INTO salary_audit (emp_id, old_salary, new_salary)
    VALUES (OLD.emp_id, OLD.salary, NEW.salary);
END //
DELIMITER ;

-- Q7
DELIMITER //
CREATE TRIGGER before_employee_delete
BEFORE DELETE ON employees
FOR EACH ROW
BEGIN
    INSERT INTO deleted_employees (emp_id, emp_name)
    VALUES (OLD.emp_id, OLD.emp_name);
END //
DELIMITER ;

-- Q8
DELIMITER //
CREATE TRIGGER prevent_salary_reduction
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    IF NEW.salary < OLD.salary THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be reduced';
    END IF;
END //
DELIMITER ;
