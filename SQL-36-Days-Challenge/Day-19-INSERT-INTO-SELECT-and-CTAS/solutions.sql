-- Day 19 — Solutions
-- Run schema.sql first. Run INSERT solutions only once against fresh tables.

-- Q1
INSERT INTO employee_archive
(emp_id, emp_name, department_id, salary, city)
SELECT emp_id, emp_name, department_id, salary, city
FROM employees;

-- Q2
INSERT INTO it_employee_archive
(emp_id, emp_name, department_id, salary, city)
SELECT emp_id, emp_name, department_id, salary, city
FROM employees
WHERE department_id = 10;

-- Q3
INSERT INTO employee_directory (emp_id, emp_name, city)
SELECT emp_id, emp_name, city
FROM employees;

-- Q4
CREATE TABLE high_salary_employees AS
SELECT emp_id, emp_name, salary
FROM employees
WHERE salary > 60000;

-- Q5
CREATE TABLE hyderabad_employees AS
SELECT emp_id, emp_name, salary
FROM employees
WHERE city = 'Hyderabad';

-- Q6
INSERT INTO employee_names (emp_id, emp_name)
SELECT emp_id, emp_name
FROM employees
WHERE department_id = 20;

-- Q7
INSERT INTO department_summary
(department_id, employee_count, avg_salary)
SELECT department_id, COUNT(emp_id), AVG(salary)
FROM employees
GROUP BY department_id;

-- Q8
CREATE TABLE employee_department_details AS
SELECT e.emp_id, e.emp_name, e.salary, d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id;
