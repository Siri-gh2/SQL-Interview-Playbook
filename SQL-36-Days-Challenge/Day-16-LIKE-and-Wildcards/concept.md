# Day 16 — LIKE and Wildcards

The MySQL `LIKE` operator is used in a `WHERE` clause to search for a text pattern.

```sql
SELECT *
FROM employees
WHERE emp_name LIKE 'A%';
```

## Wildcards

| Wildcard | Meaning | Example |
|---|---|---|
| `%` | Zero or more characters | `'A%'` |
| `_` | Exactly one character | `'A_'` |

## Common patterns

```sql
-- Starts with A
WHERE emp_name LIKE 'A%';

-- Ends with a
WHERE emp_name LIKE '%a';

-- Contains ri
WHERE emp_name LIKE '%ri%';

-- Exactly 4 characters
WHERE emp_name LIKE '____';

-- Second character is r
WHERE emp_name LIKE '_r%';

-- At least 3 characters
WHERE emp_name LIKE '___%';
```

Use `AND` when all conditions must be true, and `OR` when at least one condition must be true.

Case sensitivity depends on the column's collation. Common MySQL default collations are often case-insensitive.
