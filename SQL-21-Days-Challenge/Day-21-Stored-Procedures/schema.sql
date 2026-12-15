-- WARNING: Drops the listed procedures and recreates employees.
DROP PROCEDURE IF EXISTS show_all_employees;
DROP PROCEDURE IF EXISTS get_employee_by_id;
DROP PROCEDURE IF EXISTS get_department_employees;
DROP PROCEDURE IF EXISTS count_employees;
DROP PROCEDURE IF EXISTS increase_salary;
DROP PROCEDURE IF EXISTS check_salary_status;
DROP PROCEDURE IF EXISTS add_employee;
DROP PROCEDURE IF EXISTS department_salary_report;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Arun', 'IT', 60000),
(2, 'Priya', 'HR', 45000),
(3, 'Rahul', 'IT', 75000),
(4, 'Sneha', 'Sales', 50000),
(5, 'Kiran', 'HR', 40000),
(6, 'Meera', 'Finance', 85000),
(7, 'Vikram', 'Sales', 70000),
(8, 'Anu', 'IT', 52000);
