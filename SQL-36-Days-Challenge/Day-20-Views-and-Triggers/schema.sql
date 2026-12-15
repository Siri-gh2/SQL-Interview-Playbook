-- Day 20 practice schema (MySQL)
DROP TRIGGER IF EXISTS check_salary;
DROP TRIGGER IF EXISTS salary_update_audit;
DROP TRIGGER IF EXISTS before_employee_delete;
DROP TRIGGER IF EXISTS prevent_salary_reduction;
DROP VIEW IF EXISTS it_employees;
DROP VIEW IF EXISTS high_salary_employees;
DROP TABLE IF EXISTS deleted_employees;
DROP TABLE IF EXISTS salary_audit;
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

CREATE TABLE salary_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE deleted_employees (
    emp_id INT,
    emp_name VARCHAR(50),
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
