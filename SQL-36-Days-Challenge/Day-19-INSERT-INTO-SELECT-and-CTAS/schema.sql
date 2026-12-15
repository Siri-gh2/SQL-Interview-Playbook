-- Day 19 practice schema (MySQL)

DROP TABLE IF EXISTS employee_department_details;
DROP TABLE IF EXISTS department_summary;
DROP TABLE IF EXISTS employee_names;
DROP TABLE IF EXISTS hyderabad_employees;
DROP TABLE IF EXISTS high_salary_employees;
DROP TABLE IF EXISTS employee_directory;
DROP TABLE IF EXISTS it_employee_archive;
DROP TABLE IF EXISTS employee_archive;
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
    salary DECIMAL(10,2),
    city VARCHAR(50)
);

INSERT INTO employees VALUES
(1, 'Arun', 10, 90000, 'Hyderabad'),
(2, 'Priya', 20, 55000, 'Vizag'),
(3, 'Rahul', 10, 75000, 'Chennai'),
(4, 'Sneha', 30, 60000, 'Hyderabad'),
(5, 'Kiran', 20, 45000, 'Vizag'),
(6, 'Meera', 40, 85000, 'Bangalore'),
(7, 'Vikram', 30, 50000, 'Hyderabad'),
(8, 'Anu', 10, 52000, 'Chennai');

-- Empty target tables for INSERT INTO ... SELECT
CREATE TABLE employee_archive LIKE employees;
CREATE TABLE it_employee_archive LIKE employees;

CREATE TABLE employee_directory (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE employee_names (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50)
);

CREATE TABLE department_summary (
    department_id INT,
    employee_count INT,
    avg_salary DECIMAL(10,2)
);
