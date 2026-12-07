# Day 15 — Self Joins

A **Self Join** joins a table with itself. It is useful when rows in one table refer to other rows in that same table. For example, an employee's `manager_id` refers to another employee's `emp_id`.

## Why aliases?
Aliases make each use of the same table act like a separate logical table.

```sql
SELECT e.emp_name AS Employee, m.emp_name AS Manager
FROM employees e
JOIN employees m ON e.manager_id = m.emp_id;
```

- `e` represents the employee.
- `m` represents the manager.

## Important patterns

**Employee and manager**
```sql
e.manager_id = m.emp_id
```

**Employees with the same manager**
```sql
e1.manager_id = e2.manager_id
```

**Avoid duplicate pairs and self-matches**
```sql
e1.emp_id < e2.emp_id
```
The `<` condition keeps each pair once (for example, Priya–Rahul but not Rahul–Priya).

## INNER JOIN vs LEFT JOIN
- `INNER JOIN` returns only employees with a matching manager.
- `LEFT JOIN` keeps every employee, including employees whose `manager_id` is `NULL`.

To display the shared manager's name when finding employees with the same manager, join the manager alias using the shared `manager_id`.
