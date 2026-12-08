# Day 18 — Revision Notes

## Quick comparison

| Operator | Meaning |
|---|---|
| EXISTS | Subquery returns at least one row |
| NOT EXISTS | Subquery returns no rows |
| > ANY | Greater than at least one returned value |
| > ALL | Greater than every returned value |
| < ANY | Less than at least one returned value |
| < ALL | Less than every returned value |

## Dataset observations
- Department IDs in `departments`: 10 (IT), 20 (HR), 30 (Sales), 40 (Finance).
- Anu has department_id 50, which has no matching department.
- Ravi has a NULL department_id.
- Finance has no employees in the dataset.
- HR salaries: 55,000 and 45,000.
- Sales salaries: 60,000 and 50,000.

## Important learning points
- `EXISTS` and `NOT EXISTS` are often used with correlated subqueries.
- The expression selected inside EXISTS is immaterial; `SELECT 1` and `SELECT 2` both work.
- A NULL outer key does not match a department ID using `=`, so Ravi is included by the NOT EXISTS query.
- `ANY` and `ALL` compare against the set of values returned by a subquery.
- Empty-set and NULL comparison behavior is an important edge case for further revision.

## Practice result
- Questions completed: 8/8
- Score: 8/8
- Topic: EXISTS, NOT EXISTS, ANY and ALL
