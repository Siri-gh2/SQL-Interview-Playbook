-- Day 14: Advanced ROWS BETWEEN
-- Run schema.sql before attempting these questions.

-- Q1. Calculate cumulative sales for each employee.
-- Display employee, sale_date, amount, running_total.
-- Use UNBOUNDED PRECEDING and CURRENT ROW.

-- Q2. Calculate total sales from the current row to the last row
-- of each employee's partition.
-- Display employee, sale_date, amount, remaining_total.
-- Use CURRENT ROW and UNBOUNDED FOLLOWING.

-- Q3. Calculate the average of one previous row, current row,
-- and one following row for each employee.
-- Display employee, sale_date, amount, centered_avg.

-- Q4. Calculate the sum of the current row and next two rows
-- for each employee.
-- Display employee, sale_date, amount, next_three_total.

-- Q5. Calculate the cumulative sales for each department.
-- Display department, employee, sale_date, amount,
-- department_running_total.

-- Q6. Calculate a 3-row moving average for each department.
-- Display department, sale_date, amount, department_moving_avg.

-- Q7. Calculate the sum of two previous rows, current row,
-- and one following row for each employee.
-- Display employee, sale_date, amount, four_row_total.

-- Q8. In one query, calculate for each employee:
-- (1) running total from first row to current row,
-- (2) remaining total from current row to last row,
-- (3) moving average of current row and previous row.
-- Display employee, sale_date, amount, running_total,
-- remaining_total, moving_avg.
