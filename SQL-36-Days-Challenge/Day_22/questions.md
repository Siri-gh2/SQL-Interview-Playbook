# Day 22 — Practice Questions

Use the `employees` table created by `schema.sql`. Attempt the questions before checking `solutions.sql`.

## Question 1/8 — DISTINCT
Retrieve all unique department names from `employees`.

## Question 2/8 — Column aliases
Display:
- `emp_name` as `Employee Name`
- `department` as `Department`
- `salary` as `Monthly Salary`

Use `AS`.

## Question 3/8 — ORDER BY
Display all employee details, sorted by salary from highest to lowest.

## Question 4/8 — LIMIT
Retrieve the top 3 highest-paid employees. Display `emp_name`, `department`, and `salary`. Sort by salary descending and return only 3 records.

## Question 5/8 — Arithmetic expressions
Display `emp_name`, current `salary`, and salary after a 15% increase as `new_salary`.

Formula: `salary * 1.15`

## Question 6/8 — DISTINCT + ORDER BY
Retrieve unique department names and sort them alphabetically from A to Z.

## Question 7/8 — Combined challenge
Display the top 4 highest-paid employees, including:
- employee name
- department
- current salary
- salary after a 10% increase as `increased_salary`

Sort by current salary descending and return 4 employees.

## Question 8/8 — Final challenge
Create a salary report for employees whose salary is greater than 45000.

Display:
- employee name
- department
- salary
- 20% bonus as `bonus`
- salary plus bonus as `total_salary`

Sort by `total_salary` descending and display only the top 3 employees.
