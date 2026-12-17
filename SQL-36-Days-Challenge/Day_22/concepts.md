# Day 22 — Concepts: SELECT Fundamentals

## 1. DISTINCT
Removes duplicate rows from the selected result.

```sql
SELECT DISTINCT department
FROM employees;
```

`DISTINCT` applies to the combination of all selected columns. If more than one column is selected, it removes duplicate combinations.

## 2. Column aliases
Assigns a temporary display name to an output column or expression.

```sql
SELECT emp_name AS employee
FROM employees;
```

For aliases containing spaces, MySQL accepts quoted aliases:

```sql
SELECT emp_name AS 'Employee Name'
FROM employees;
```

Aliases change the result heading, not the underlying table column.

## 3. ORDER BY
Sorts the result set.

```sql
SELECT *
FROM employees
ORDER BY salary DESC;
```

- `ASC`: ascending; default if direction is omitted.
- `DESC`: descending.

## 4. LIMIT
Restricts the number of rows returned.

```sql
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 3;
```

`LIMIT` does not delete or modify rows.

## 5. Arithmetic expressions in SELECT
Calculates values in the query output.

```sql
SELECT
    emp_name,
    salary,
    salary * 1.15 AS new_salary
FROM employees;
```

Common operators include `+`, `-`, `*`, and `/`.

## 6. Combining the concepts
```sql
SELECT
    emp_name,
    department,
    salary,
    salary * 0.20 AS bonus,
    salary + salary * 0.20 AS total_salary
FROM employees
WHERE salary > 45000
ORDER BY total_salary DESC
LIMIT 3;
```

### Important reminders
- `WHERE` filters rows before the final result is returned.
- `ORDER BY` sorts the resulting rows.
- `LIMIT` restricts the number of returned rows.
- A calculated expression in `SELECT` does not modify stored data.
- In MySQL, a `SELECT`-list alias can be used in `ORDER BY`.
