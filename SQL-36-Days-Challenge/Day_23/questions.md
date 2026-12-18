# Day 23 — Practice Questions

Use the `courses` table in `sql_day23`.

## Q1 — CREATE TABLE
Create `courses` with `course_id INT`, `course_name VARCHAR(50)`, `duration INT`, and `fee DECIMAL(10,2)`. The submitted solution also defines `course_id` as a PRIMARY KEY.

## Q2 — ALTER ADD
Add `course_level VARCHAR(20)`.

## Q3 — ALTER MODIFY
Change `course_name` from `VARCHAR(50)` to `VARCHAR(100)`.

## Q4 — ALTER DROP
Remove the `course_level` column, keeping the table.

## Q5 — INSERT
Insert all three rows in one statement, specifying column names:

| course_id | course_name | duration | fee |
|---:|---|---:|---:|
| 101 | SQL | 30 | 4999.00 |
| 102 | Python | 45 | 5999.00 |
| 103 | Java | 60 | 6999.00 |

## Q6 — UPDATE
Set the fee to `5499.00` where `course_id = 101`.

## Q7 — DELETE
Delete only the row where `course_id = 103`.

## Q8 — TRUNCATE
Remove all rows while preserving the table structure.
