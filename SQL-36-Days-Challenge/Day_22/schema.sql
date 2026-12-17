-- SQL 36-Day Challenge — Day 22
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS sql_36_day_challenge;
USE sql_36_day_challenge;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL
);

INSERT INTO employees (emp_id, emp_name, department, salary) VALUES
(1, 'Arun',   'IT',      60000.00),
(2, 'Priya',  'HR',      45000.00),
(3, 'Rahul',  'IT',      75000.00),
(4, 'Sneha',  'Sales',   50000.00),
(5, 'Kiran',  'HR',      40000.00),
(6, 'Meera',  'Finance', 85000.00),
(7, 'Vikram', 'Sales',   70000.00),
(8, 'Anu',    'IT',      52000.00);

-- Verify the sample data
SELECT * FROM employees;
