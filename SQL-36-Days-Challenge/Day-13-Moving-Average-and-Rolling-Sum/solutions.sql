-- Day 13 reference solutions
-- Run schema.sql first.

-- Q1. Three-row moving average
SELECT sale_id, sale_date, amount,
       AVG(amount) OVER (
           ORDER BY sale_date
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS moving_avg
FROM daily_sales;

-- Q2. Three-row rolling sum
SELECT sale_id, amount,
       SUM(amount) OVER (
           ORDER BY sale_id
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS rolling_sum
FROM daily_sales;

-- Q3. Five-row moving average
SELECT sale_id, amount,
       AVG(amount) OVER (
           ORDER BY sale_id
           ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
       ) AS five_row_avg
FROM daily_sales;

-- Q4. Current row and next two rows
SELECT sale_id, amount,
       SUM(amount) OVER (
           ORDER BY sale_id
           ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING
       ) AS next_three_rolling_sum
FROM daily_sales;

-- Q5. Current row and previous three rows
SELECT sale_id, amount,
       AVG(amount) OVER (
           ORDER BY sale_id
           ROWS BETWEEN 3 PRECEDING AND CURRENT ROW
       ) AS four_row_moving_avg
FROM daily_sales;

-- Q6. Current row and previous three rows
SELECT sale_id, amount,
       SUM(amount) OVER (
           ORDER BY sale_id
           ROWS BETWEEN 3 PRECEDING AND CURRENT ROW
       ) AS four_row_rolling_sum
FROM daily_sales;

-- Q7. Two-row moving average per region
SELECT region, sale_date, amount,
       AVG(amount) OVER (
           PARTITION BY region
           ORDER BY sale_date
           ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
       ) AS moving_avg
FROM regional_sales;

-- Q8. Moving average and rolling sum in the same query
SELECT sale_id, sale_date, amount,
       AVG(amount) OVER (
           ORDER BY sale_id
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS moving_avg,
       SUM(amount) OVER (
           ORDER BY sale_id
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS rolling_sum
FROM daily_sales;
