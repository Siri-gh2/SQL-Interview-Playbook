# Day 15 — Notes

## Key patterns
```sql
-- Employee-to-manager relationship
e.manager_id = m.emp_id

-- Employees with the same manager
e1.manager_id = e2.manager_id

-- Prevent duplicate pairs and self-matches
e1.emp_id < e2.emp_id
```

## Key learnings
1. A Self Join joins a table to itself using aliases.
2. Use `INNER JOIN` to return only matching rows.
3. Use `LEFT JOIN` to preserve every employee, including those without managers.
4. `e1.emp_id < e2.emp_id` avoids both self-pairs and reversed duplicate pairs.
5. Join the manager alias to display the shared manager's name.

## Q5 observation
The query is valid, but the supplied dataset returns **zero rows** because no employee earns more than their direct manager. An empty result can be correct.

## Q8 expected output

| Employee1 | Employee2 | Manager |
|---|---|---|
| Priya | Rahul | Arun |
| Priya | Anu | Arun |
| Rahul | Anu | Arun |
| Sneha | Kiran | Priya |
| Meera | Vikram | Rahul |

**Completion:** 8/8 questions  
**Next:** Day 16 — LIKE and Wildcards
