# Day 21 — Stored Procedures

## What is a stored procedure?
A named group of SQL statements stored in the database and executed using `CALL`.

## Basic MySQL syntax
```sql
DELIMITER //
CREATE PROCEDURE procedure_name()
BEGIN
    -- SQL statements
END //
DELIMITER ;
```
`DELIMITER //` temporarily changes the MySQL client delimiter so semicolons can appear inside the procedure. Restore it with `DELIMITER ;`.

## Execute and remove
```sql
CALL procedure_name();
DROP PROCEDURE IF EXISTS procedure_name;
```

## Parameter modes

| Mode | Purpose |
|---|---|
| `IN` | Pass a value into the procedure. |
| `OUT` | Return a value from the procedure. |
| `INOUT` | Pass a value in, modify it, and return the updated value. |

### IN
```sql
CREATE PROCEDURE get_employee(IN p_id INT)
BEGIN
    SELECT * FROM employees WHERE emp_id = p_id;
END;
```
Call: `CALL get_employee(3);`

### OUT
```sql
CREATE PROCEDURE count_employees(OUT p_total INT)
BEGIN
    SELECT COUNT(*) INTO p_total FROM employees;
END;
```
Call:
```sql
CALL count_employees(@total);
SELECT @total;
```

### INOUT
```sql
CREATE PROCEDURE add_bonus(INOUT p_salary DECIMAL(10,2))
BEGIN
    SET p_salary = p_salary + 5000;
END;
```
Call:
```sql
SET @salary = 60000;
CALL add_bonus(@salary);
SELECT @salary;
```

## Local variables and SELECT INTO
Declare local variables immediately after `BEGIN`, before executable statements.
```sql
DECLARE v_salary DECIMAL(10,2);
SELECT salary INTO v_salary
FROM employees
WHERE emp_id = p_id;
```

## IF-ELSE
```sql
IF condition THEN
    -- statements
ELSE
    -- statements
END IF;
```

## INSERT inside a procedure
```sql
INSERT INTO employees (emp_id, emp_name, department, salary)
VALUES (p_id, p_name, p_department, p_salary);
```

## Important points
- Match parameter types to column types where practical.
- Use distinct parameter names to avoid ambiguity with column names.
- `OUT` and `INOUT` calls commonly use session variables such as `@total`.
- `SELECT ... INTO` returning no row raises a no-data condition; production code should handle missing IDs deliberately.
- Drop an existing procedure before recreating it.
- `DELIMITER` is a client command, not part of the procedure body.
