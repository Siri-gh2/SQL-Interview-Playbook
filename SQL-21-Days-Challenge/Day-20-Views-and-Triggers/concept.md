# Day 20 — Views and Triggers

## Views
A view is a named query that can be queried like a virtual table.

```sql
CREATE VIEW view_name AS
SELECT column1, column2
FROM table_name
WHERE condition;
```

- Query it with `SELECT * FROM view_name;`
- Replace its definition with `CREATE OR REPLACE VIEW view_name AS SELECT ...;`
- Remove it with `DROP VIEW view_name;`
- A view stores its query definition, not ordinarily a separate copy of the underlying rows.

## Triggers
A trigger runs automatically when a specified table event occurs.

Events: `INSERT`, `UPDATE`, `DELETE`.  
Timing: `BEFORE`, `AFTER`.

```sql
DELIMITER //
CREATE TRIGGER trigger_name
BEFORE INSERT ON table_name
FOR EACH ROW
BEGIN
    -- statements
END //
DELIMITER ;
```

`FOR EACH ROW` means the trigger runs once for every affected row.

## OLD and NEW
- `NEW.column_name` refers to incoming/new row values.
- `OLD.column_name` refers to existing/old row values.
- INSERT triggers use `NEW`.
- DELETE triggers use `OLD`.
- UPDATE triggers can use both `OLD` and `NEW`.

## SIGNAL SQLSTATE
Raise a user-defined error with:

```sql
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Your error message';
```

## Why DELIMITER?
The MySQL client normally treats `;` as the end of a statement. A trigger body contains internal statements that also end with semicolons. `DELIMITER //` temporarily changes the client-side statement terminator, allowing those internal semicolons to remain part of the trigger definition. `DELIMITER ;` restores the normal terminator. `DELIMITER` is a client command, not a statement sent to the MySQL server.

## Common mistakes
- Forgetting `FOR EACH ROW`.
- Using `NEW` where only `OLD` is available, or vice versa.
- Forgetting `END IF;` or the final `END`.
- Forgetting to change and restore the delimiter.
- Assuming an AFTER trigger can modify the row that caused it to fire. Use BEFORE to adjust `NEW` values.
