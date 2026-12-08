-- Day 18 — Practice Questions
-- Run schema.sql first. Attempt these without opening solutions.sql.

-- Q1. Display employees whose department_id exists in departments.
-- Use EXISTS and a correlated subquery. Show emp_name and department_id.

-- Q2. Display employees whose department_id does not exist in departments.
-- Use NOT EXISTS and a correlated subquery. Show emp_name and department_id.

-- Q3. Display employees whose salary is greater than at least one salary
-- in the HR department. Use > ANY. Show emp_name and salary.

-- Q4. Display employees whose salary is greater than every salary
-- in the HR department. Use > ALL. Show emp_name and salary.

-- Q5. Display employees who belong to a department named IT or Finance.
-- Use EXISTS and a correlated subquery. Show emp_name and salary.
-- Do not use JOIN.

-- Q6. Display employees whose salary is less than at least one salary
-- in the Finance department. Use < ANY. Show emp_name and salary.

-- Q7. Display departments that have no employees assigned to them.
-- Use NOT EXISTS and a correlated subquery. Show department_name and department_id.

-- Q8. Display employees whose salary is greater than every salary
-- in the Sales department. Use > ALL. Show emp_name, salary and department_id.
