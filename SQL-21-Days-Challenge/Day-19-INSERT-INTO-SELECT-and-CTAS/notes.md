# Day 19 — Practice Notes

## Score
- Questions: 8/8
- Status: Completed

## Key takeaways
- `INSERT INTO ... SELECT` copies query results into an existing table.
- Explicit target and source column lists make column mapping clear.
- `WHERE` filters rows being copied.
- `CREATE TABLE ... AS SELECT` creates and populates a new table in MySQL.
- `GROUP BY` can be used to insert aggregate summaries.
- CTAS can use joins to create a combined result table.

## Important reminders
- Re-running an INSERT can cause duplicate primary-key errors if rows were already inserted.
- Re-running CTAS with the same table name fails if that table already exists. Drop it first if you intentionally want to recreate it.
- CTAS does not necessarily copy source-table constraints and indexes. Add keys/indexes separately when required.
- INNER JOIN excludes employees whose department ID has no matching row. In this dataset, Anu (department_id 50) is excluded from Q8.

## Next
Day 20 — Views and Triggers.
