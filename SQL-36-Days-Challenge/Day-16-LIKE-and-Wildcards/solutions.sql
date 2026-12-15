-- Day 16: LIKE and Wildcards — MySQL solutions

-- Q1
SELECT emp_name, department
FROM employees
WHERE emp_name LIKE 'A%';

-- Q2
SELECT emp_name, email
FROM employees
WHERE emp_name LIKE '%A';

-- Q3
SELECT emp_name, department, salary
FROM employees
WHERE emp_name LIKE '%ri%';

-- Q4
SELECT emp_name, email
FROM employees
WHERE emp_name LIKE '____';

-- Q5
SELECT emp_name, department
FROM employees
WHERE emp_name LIKE '_r%';

-- Q6
SELECT emp_name, email
FROM employees
WHERE email LIKE '%gmail.com';

-- Q7
SELECT emp_name, department
FROM employees
WHERE emp_name LIKE 'A%'
   OR emp_name LIKE '%i';

-- Q8
SELECT emp_name, department, salary
FROM employees
WHERE emp_name LIKE 'A%'
  AND emp_name LIKE '___%'
  AND department = 'IT';
