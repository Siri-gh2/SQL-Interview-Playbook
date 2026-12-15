-- Reference solutions. Run schema.sql first.
-- Drop an existing procedure before rerunning its CREATE statement.

-- Q1
DELIMITER //
CREATE PROCEDURE show_all_employees()
BEGIN
    SELECT * FROM employees;
END //
DELIMITER ;

-- Q2
DELIMITER //
CREATE PROCEDURE get_employee_by_id(IN emp_id_input INT)
BEGIN
    SELECT * FROM employees
    WHERE emp_id = emp_id_input;
END //
DELIMITER ;

-- Q3
DELIMITER //
CREATE PROCEDURE get_department_employees(
    IN dep_name_input VARCHAR(30),
    IN min_salary DECIMAL(10,2)
)
BEGIN
    SELECT * FROM employees
    WHERE department = dep_name_input
      AND salary >= min_salary;
END //
DELIMITER ;

-- Q4
DELIMITER //
CREATE PROCEDURE count_employees(OUT total INT)
BEGIN
    SELECT COUNT(*) INTO total
    FROM employees;
END //
DELIMITER ;

-- Q5
DELIMITER //
CREATE PROCEDURE increase_salary(INOUT current_salary DECIMAL(10,2))
BEGIN
    SET current_salary = current_salary + 5000;
END //
DELIMITER ;

-- Q6
DELIMITER //
CREATE PROCEDURE check_salary_status(IN emp_id_input INT)
BEGIN
    DECLARE v_salary DECIMAL(10,2);

    SELECT salary INTO v_salary
    FROM employees
    WHERE emp_id = emp_id_input;

    IF v_salary >= 60000 THEN
        SELECT 'High Salary' AS salary_status;
    ELSE
        SELECT 'Low Salary' AS salary_status;
    END IF;
END //
DELIMITER ;

-- Q7
DELIMITER //
CREATE PROCEDURE add_employee(
    IN p_id INT,
    IN p_name VARCHAR(50),
    IN p_department VARCHAR(30),
    IN p_salary DECIMAL(10,2)
)
BEGIN
    INSERT INTO employees (emp_id, emp_name, department, salary)
    VALUES (p_id, p_name, p_department, p_salary);
END //
DELIMITER ;

-- Q8
DELIMITER //
CREATE PROCEDURE department_salary_report(
    IN dep_name VARCHAR(30),
    OUT emp_count INT,
    OUT avg_salary DECIMAL(10,2)
)
BEGIN
    SELECT COUNT(emp_id), AVG(salary)
    INTO emp_count, avg_salary
    FROM employees
    WHERE department = dep_name;
END //
DELIMITER ;

-- Suggested tests:
-- CALL show_all_employees();
-- CALL get_employee_by_id(3);
-- CALL get_department_employees('IT', 55000);
-- CALL count_employees(@total); SELECT @total;
-- SET @salary = 60000; CALL increase_salary(@salary); SELECT @salary;
-- CALL check_salary_status(1); CALL check_salary_status(2);
-- CALL add_employee(9, 'Divya', 'IT', 65000);
-- CALL department_salary_report('IT', @count, @avg); SELECT @count, @avg;
