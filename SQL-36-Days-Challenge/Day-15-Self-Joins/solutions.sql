-- Day 15: Self Joins — MySQL solutions

-- Q1. Employees with managers.
SELECT e.emp_name AS Employee, m.emp_name AS Manager
FROM employees e
JOIN employees m ON e.manager_id = m.emp_id;

-- Q2. Include employees without managers.
SELECT e.emp_name AS Employee, m.emp_name AS Manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

-- Q3. Employees whose manager is Arun.
SELECT e.emp_name AS Employee, m.emp_name AS Manager
FROM employees e
JOIN employees m ON e.manager_id = m.emp_id
WHERE m.emp_name = 'Arun';

-- Q4. Managers and direct-report counts.
SELECT m.emp_name AS Manager, COUNT(e.emp_id) AS Employee_count
FROM employees m
JOIN employees e ON m.emp_id = e.manager_id
GROUP BY m.emp_id, m.emp_name;

-- Q5. Employees earning more than their direct managers.
SELECT e.emp_name AS Employee, e.salary AS EmployeeSalary,
       m.emp_name AS Manager, m.salary AS ManagerSalary
FROM employees e
JOIN employees m ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;

-- The supplied data correctly returns no rows for Q5.

-- Q6. Unique pairs in the same department.
SELECT e1.emp_name AS Employee1, e2.emp_name AS Employee2,
       e1.department
FROM employees e1
JOIN employees e2
  ON e1.department = e2.department
 AND e1.emp_id < e2.emp_id;

-- Q7. Unique pairs in different departments.
SELECT e1.emp_name AS Employee1, e2.emp_name AS Employee2,
       e1.department AS Department1, e2.department AS Department2
FROM employees e1
JOIN employees e2
  ON e1.department <> e2.department
 AND e1.emp_id < e2.emp_id;

-- Q8. Employees who share the same manager.
SELECT e1.emp_name AS Employee1, e2.emp_name AS Employee2,
       mgr.emp_name AS Manager
FROM employees e1
JOIN employees e2
  ON e1.manager_id = e2.manager_id
 AND e1.emp_id < e2.emp_id
JOIN employees mgr
  ON e1.manager_id = mgr.emp_id;
