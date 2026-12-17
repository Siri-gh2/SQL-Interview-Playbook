-- SQL 36-Day Challenge — Day 22
-- Reference solutions | MySQL 8.0+

USE sql_36_day_challenge;

-- Q1. DISTINCT
SELECT DISTINCT department
FROM employees;

-- Q2. Column aliases
SELECT
    emp_name AS 'Employee Name',
    department AS 'Department',
    salary AS 'Monthly Salary'
FROM employees;

-- Q3. ORDER BY: highest salary first
SELECT *
FROM employees
ORDER BY salary DESC;

-- Q4. LIMIT: top 3 highest-paid employees
SELECT emp_name, department, salary
FROM employees
ORDER BY salary DESC
LIMIT 3;

-- Q5. Arithmetic expression: 15% increase
SELECT
    emp_name,
    salary,
    salary * 1.15 AS new_salary
FROM employees;

-- Q6. Unique departments in alphabetical order
SELECT DISTINCT department
FROM employees
ORDER BY department;

-- Q7. Top 4 employees with a 10% increase calculation
SELECT
    emp_name,
    department,
    salary,
    salary * 1.10 AS increased_salary
FROM employees
ORDER BY salary DESC
LIMIT 4;

-- Q8. Filter, calculate bonus and total, sort, and limit
SELECT
    emp_name,
    department,
    salary,
    salary * 0.20 AS bonus,
    salary + salary * 0.20 AS total_salary
FROM employees
WHERE salary > 45000
ORDER BY total_salary DESC
LIMIT 3;
