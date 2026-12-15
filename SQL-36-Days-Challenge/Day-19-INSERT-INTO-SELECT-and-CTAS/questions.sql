-- Day 19 — Questions
-- Run schema.sql first. Attempt each question before checking solutions.sql.

-- Q1. Copy all employee records from employees into employee_archive.
-- Use INSERT INTO ... SELECT and include all five columns.

-- Q2. Copy only IT employees (department_id = 10) into it_employee_archive.

-- Q3. Insert only emp_id, emp_name, and city from employees into employee_directory.

-- Q4. Create high_salary_employees with emp_id, emp_name, and salary
-- for employees whose salary is greater than 60000. Use MySQL CTAS.

-- Q5. Create hyderabad_employees with emp_id, emp_name, and salary
-- for employees from Hyderabad. Use CTAS.

-- Q6. Insert only the IDs and names of HR employees (department_id = 20)
-- into employee_names.

-- Q7. Insert one summary row per department into department_summary:
-- department_id, employee_count, and avg_salary.
-- Use COUNT(), AVG(), and GROUP BY.

-- Q8. Create employee_department_details using CTAS and an INNER JOIN.
-- Include emp_id, emp_name, salary, and department_name.
