-- Day 18: EXISTS, NOT EXISTS, ANY and ALL
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Sales'),
(40, 'Finance');

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Arun', 10, 90000),
(2, 'Priya', 20, 55000),
(3, 'Rahul', 10, 75000),
(4, 'Sneha', 30, 60000),
(5, 'Kiran', 20, 45000),
(6, 'Meera', 40, 85000),
(7, 'Vikram', 30, 50000),
(8, 'Anu', 50, 52000),
(9, 'Ravi', NULL, 48000);

-- Quick checks
SELECT * FROM departments;
SELECT * FROM employees;
