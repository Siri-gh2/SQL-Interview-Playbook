# Day 18 — EXISTS, NOT EXISTS, ANY and ALL

## 1. EXISTS
`EXISTS` checks whether a subquery returns at least one row. It is commonly used with a correlated subquery.

```sql
SELECT *
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM departments d
    WHERE d.department_id = e.department_id
);
```

## 2. NOT EXISTS
`NOT EXISTS` checks whether the subquery returns no rows.

```sql
SELECT *
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);
```

## 3. ANY
`ANY` makes a comparison true if it is true for at least one value returned by the subquery.

```sql
SELECT emp_name, salary
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE department_id = 20
);
```

## 4. ALL
`ALL` makes a comparison true only if it is true for every value returned by the subquery.

```sql
SELECT emp_name, salary
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE department_id = 20
);
```

## 5. Important reminders
- `EXISTS` checks for the presence of rows; the selected expression (such as `1` or `2`) does not matter.
- A correlated subquery refers to a column from the outer query.
- `> ANY` means greater than at least one returned value.
- `> ALL` means greater than every returned value.
- The same ANY/ALL logic applies to `<`, `=`, and other comparison operators.
- NULL values and empty subquery results can affect comparisons; study these edge cases separately.
