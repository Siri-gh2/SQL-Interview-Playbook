-- Run schema.sql first. Attempt each procedure before checking solutions.sql.

-- Q1. Create show_all_employees() with no parameters. Display all employees.
-- Test: CALL show_all_employees();

-- Q2. Create get_employee_by_id(IN emp_id_input INT).
-- Display the employee whose ID matches the input.
-- Test: CALL get_employee_by_id(3);

-- Q3. Create get_department_employees(IN dep_name_input VARCHAR(30),
--     IN min_salary DECIMAL(10,2)).
-- Display employees in that department with salary >= min_salary.
-- Test: CALL get_department_employees('IT', 55000);

-- Q4. Create count_employees(OUT total INT) and store the row count in total.
-- Test: CALL count_employees(@total); SELECT @total;

-- Q5. Create increase_salary(INOUT current_salary DECIMAL(10,2)).
-- Add 5000 to the passed salary and return the updated value.
-- Test: SET @salary = 60000; CALL increase_salary(@salary); SELECT @salary;

-- Q6. Create check_salary_status(IN emp_id_input INT).
-- Retrieve salary into local variable v_salary. If >= 60000, display
-- 'High Salary'; otherwise display 'Low Salary'.
-- Test: CALL check_salary_status(1); CALL check_salary_status(2);

-- Q7. Create add_employee with IN parameters:
-- p_id INT, p_name VARCHAR(50), p_department VARCHAR(30),
-- p_salary DECIMAL(10,2). Insert the supplied values into employees.
-- Test: CALL add_employee(9, 'Divya', 'IT', 65000);

-- Q8. Create department_salary_report:
-- IN dep_name VARCHAR(30), OUT emp_count INT,
-- OUT avg_salary DECIMAL(10,2).
-- Return the employee count and average salary for that department.
-- Test: CALL department_salary_report('IT', @count, @avg);
-- SELECT @count, @avg;
-- Expected on original data: count = 3, average = 62333.33.
