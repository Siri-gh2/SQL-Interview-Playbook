# Day 19 — INSERT INTO SELECT and CTAS

## 1. INSERT INTO ... SELECT
Copies rows returned by a SELECT query into a table that already exists.

```sql
INSERT INTO target_table (column1, column2)
SELECT column1, column2
FROM source_table
WHERE condition;
```

- The target table must already exist.
- The number and order of selected columns must match the target column list.
- Values must be compatible with target column types.
- `WHERE` filters which rows are copied.
- The SELECT may include joins and aggregate expressions.

## 2. CREATE TABLE ... AS SELECT (CTAS)
Creates and populates a new table from a query.

```sql
CREATE TABLE new_table AS
SELECT column1, column2
FROM source_table
WHERE condition;
```

This is the MySQL pattern. SQL Server's `SELECT ... INTO new_table` syntax is not used in these exercises.

## 3. Aggregates and joins
Grouped results can be inserted:

```sql
INSERT INTO department_summary (department_id, employee_count)
SELECT department_id, COUNT(*)
FROM employees
GROUP BY department_id;
```

CTAS can also use joins:

```sql
CREATE TABLE employee_details AS
SELECT e.emp_id, e.emp_name, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id;
```

## 4. Common mistakes
- Selecting a different number of columns from the target list.
- Selecting columns in a different order.
- Forgetting that INSERT appends rows to an existing table.
- Re-running an INSERT when primary keys are already present, causing duplicate-key errors.
- Assuming CTAS automatically reproduces every source constraint and index. Add required keys/indexes separately.
