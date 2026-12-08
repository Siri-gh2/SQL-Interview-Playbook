# Day 17 — UNION and UNION ALL

## 1. UNION
`UNION` combines the result sets of two or more `SELECT` statements and removes duplicate **complete rows**.

```sql
SELECT column_name FROM table1
UNION
SELECT column_name FROM table2;
```

## 2. UNION ALL
`UNION ALL` combines result sets and retains duplicate rows.

```sql
SELECT column_name FROM table1
UNION ALL
SELECT column_name FROM table2;
```

## 3. Rules
- Every `SELECT` must return the same number of columns.
- Corresponding columns must have compatible data types.
- The output column names are taken from the first `SELECT`.
- `ORDER BY`, when needed, is written once at the end of the entire compound query.
- `UNION` removes duplicate complete rows, not just duplicates in one selected column.

## 4. Counting a combined result
Use a derived table (subquery in the `FROM` clause) and give it an alias:

```sql
SELECT COUNT(*) AS total_rows
FROM (
    SELECT city FROM employees
    UNION ALL
    SELECT city FROM customers
) AS combined;
```

## 5. Adding a source label
A string literal can identify where each row came from:

```sql
SELECT emp_name AS name, 'Employee' AS source
FROM employees
UNION
SELECT customer_name, 'Customer'
FROM customers;
```
