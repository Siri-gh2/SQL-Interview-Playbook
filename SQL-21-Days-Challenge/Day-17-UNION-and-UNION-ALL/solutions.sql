-- Day 17 — Reference Solutions
-- Run schema.sql first.

-- Q1. Distinct cities
SELECT city FROM employees
UNION
SELECT city FROM customers;

-- Q2. All city rows, including duplicates
SELECT city FROM employees
UNION ALL
SELECT city FROM customers;

-- Q3. Employee and customer names, removing duplicate names
SELECT emp_name AS person_name FROM employees
UNION
SELECT customer_name FROM customers;

-- Q4. Employee and customer names, retaining all rows
SELECT emp_name AS person_name FROM employees
UNION ALL
SELECT customer_name FROM customers;

-- Q5. Distinct cities in alphabetical order
SELECT city FROM employees
UNION
SELECT city FROM customers
ORDER BY city;

-- Q6. Departments and customer cities in one column
SELECT department AS location_or_department FROM employees
UNION
SELECT city FROM customers;

-- Q7. Count all city rows after UNION ALL
SELECT COUNT(*) AS total_rows
FROM (
    SELECT city FROM employees
    UNION ALL
    SELECT city FROM customers
) AS combi;

-- Q8. IT employees and Vizag customers, labelled by source
SELECT emp_name AS name, 'Employee' AS source
FROM employees
WHERE department = 'IT'
UNION
SELECT customer_name, 'Customer'
FROM customers
WHERE city = 'Vizag';
