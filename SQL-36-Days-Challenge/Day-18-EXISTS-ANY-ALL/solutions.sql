-- Day 18 — Reference Solutions
-- Run schema.sql first.

-- Q1. Employees with a matching department
SELECT e.emp_name, e.department_id
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM departments d
    WHERE d.department_id = e.department_id
);

-- Q2. Employees without a matching department
SELECT e.emp_name, e.department_id
FROM employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM departments d
    WHERE d.department_id = e.department_id
);

-- Q3. Salary greater than at least one HR salary
SELECT emp_name, salary
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE department_id = 20
);

-- Q4. Salary greater than every HR salary
SELECT emp_name, salary
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE department_id = 20
);

-- Q5. Employees in IT or Finance
SELECT e.emp_name, e.salary
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM departments d
    WHERE e.department_id = d.department_id
      AND (
          d.department_name = 'IT'
          OR d.department_name = 'Finance'
      )
);

-- Q6. Salary less than at least one Finance salary
SELECT emp_name, salary
FROM employees
WHERE salary < ANY (
    SELECT salary
    FROM employees
    WHERE department_id = 40
);

-- Q7. Departments with no employees
SELECT d.department_name, d.department_id
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);

-- Q8. Salary greater than every Sales salary
SELECT emp_name, salary, department_id
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE department_id = 30
);
