# Day 17 — Revision Notes

## Key differences

| Feature | UNION | UNION ALL |
|---|---|---|
| Combines result sets | Yes | Yes |
| Removes duplicate complete rows | Yes | No |
| Retains repeated rows | No | Yes |

## Important rules
1. Each `SELECT` must return the same number of columns.
2. Corresponding columns need compatible data types.
3. Output column names come from the first `SELECT`.
4. Put one `ORDER BY` at the end of the complete UNION query.
5. `UNION` compares the entire selected row when removing duplicates.
6. A derived table in `FROM` must have an alias in MySQL.

## Common mistakes
- Using `ORDER BY` between the two SELECT statements instead of at the end.
- Returning a different number of columns from each SELECT.
- Assuming `UNION` removes duplicates based on only one column when multiple columns are selected.
- Forgetting the alias after a subquery in the `FROM` clause.

## Practice result
- Questions completed: 8/8
- Score: 8/8
- Topic: UNION and UNION ALL
