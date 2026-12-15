# Day 20 — Practice Notes

## Score
- Questions: 8/8
- Status: Completed

## Key takeaways
- `CREATE VIEW` defines a reusable virtual table/query.
- `CREATE OR REPLACE VIEW` updates a view definition.
- `DROP VIEW` removes the view, not its underlying table.
- Triggers run automatically for INSERT, UPDATE, and DELETE events.
- `BEFORE` runs before the triggering operation; `AFTER` runs after it.
- `NEW` represents incoming/new row values; `OLD` represents existing/old row values.
- `SIGNAL SQLSTATE '45000'` can reject an operation with a custom error.
- `DELIMITER` changes the client-side statement terminator while defining a trigger.

## Suggested tests
Run these after creating the corresponding triggers. Re-run schema.sql to reset the practice database.

### Q5 — BEFORE INSERT
```sql
INSERT INTO employees VALUES (9, 'Ravi', 'IT', -5000);
SELECT * FROM employees WHERE emp_id = 9;
```
Expected salary: `0`.

### Q6 — AFTER UPDATE
```sql
UPDATE employees SET salary = 80000 WHERE emp_id = 1;
SELECT * FROM salary_audit WHERE emp_id = 1;
```
Expected audit row: old salary `60000`, new salary `80000`.

### Q7 — BEFORE DELETE
```sql
DELETE FROM employees WHERE emp_id = 4;
SELECT * FROM deleted_employees WHERE emp_id = 4;
```
Expected: Sneha's ID and name are recorded before her employee row is deleted.

### Q8 — BEFORE UPDATE
```sql
-- Should raise: Salary cannot be reduced
UPDATE employees SET salary = 40000 WHERE emp_id = 1;

-- Should be allowed
UPDATE employees SET salary = 80000 WHERE emp_id = 1;
```

Create both Q6 and Q8 triggers before testing them together. A rejected update is not a successful salary change.

## Next
Day 21 — Stored Procedures.
