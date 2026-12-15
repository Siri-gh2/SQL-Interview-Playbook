-- Day 14 reference solutions
-- Run schema.sql first.

-- Q1. Running total per employee
SELECT employee, sale_date, amount,
       SUM(amount) OVER (
           PARTITION BY employee
           ORDER BY sale_date
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_total
FROM employee_sales;

-- Q2. Remaining total per employee
SELECT employee, sale_date, amount,
       SUM(amount) OVER (
           PARTITION BY employee
           ORDER BY sale_date
           ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
       ) AS remaining_total
FROM employee_sales;

-- Q3. Centered moving average
SELECT employee, sale_date, amount,
       AVG(amount) OVER (
           PARTITION BY employee
           ORDER BY sale_date
           ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
       ) AS centered_avg
FROM employee_sales;

-- Q4. Current row and next two rows
SELECT employee, sale_date, amount,
       SUM(amount) OVER (
           PARTITION BY employee
           ORDER BY sale_date
           ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING
       ) AS next_three_total
FROM employee_sales;

-- Q5. Running total per department
SELECT department, employee, sale_date, amount,
       SUM(amount) OVER (
           PARTITION BY department
           ORDER BY sale_date
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS department_running_total
FROM employee_sales;

-- Q6. Three-row moving average per department
SELECT department, sale_date, amount,
       AVG(amount) OVER (
           PARTITION BY department
           ORDER BY sale_date
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS department_moving_avg
FROM employee_sales;

-- Q7. Two preceding rows, current row, and one following row
SELECT employee, sale_date, amount,
       SUM(amount) OVER (
           PARTITION BY employee
           ORDER BY sale_date
           ROWS BETWEEN 2 PRECEDING AND 1 FOLLOWING
       ) AS four_row_total
FROM employee_sales;

-- Q8. Running total, remaining total, and two-row moving average
SELECT employee, sale_date, amount,
       SUM(amount) OVER (
           PARTITION BY employee
           ORDER BY sale_date
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_total,
       SUM(amount) OVER (
           PARTITION BY employee
           ORDER BY sale_date
           ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
       ) AS remaining_total,
       AVG(amount) OVER (
           PARTITION BY employee
           ORDER BY sale_date
           ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
       ) AS moving_avg
FROM employee_sales;
