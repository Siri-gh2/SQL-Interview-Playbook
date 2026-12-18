# Day 23 — SQL DDL and DML

## DDL vs DML
**DDL (Data Definition Language)** manages database objects and structure: `CREATE`, `ALTER`, `DROP`, `TRUNCATE`.

**DML (Data Manipulation Language)** manages table records: `INSERT`, `UPDATE`, `DELETE`.

## CREATE
```sql
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    duration INT,
    fee DECIMAL(10,2)
);
```

## ALTER
Add a column:
```sql
ALTER TABLE courses ADD course_level VARCHAR(20);
```

Modify a column:
```sql
ALTER TABLE courses MODIFY course_name VARCHAR(100);
```

Rename a column (MySQL 8.0):
```sql
ALTER TABLE courses RENAME COLUMN course_name TO title;
```

Drop a column:
```sql
ALTER TABLE courses DROP COLUMN course_level;
```

## DROP
Removes the table and its data:
```sql
DROP TABLE courses;
```

## TRUNCATE
Removes all rows but retains the table definition:
```sql
TRUNCATE TABLE courses;
```
It does not support `WHERE`. In MySQL, TRUNCATE is DDL and causes an implicit commit.

## INSERT
```sql
INSERT INTO courses (course_id, course_name, duration, fee)
VALUES
(101, 'SQL', 30, 4999.00),
(102, 'Python', 45, 5999.00);
```

## UPDATE
```sql
UPDATE courses
SET fee = 5499.00
WHERE course_id = 101;
```
Without `WHERE`, every row is updated.

## DELETE
```sql
DELETE FROM courses
WHERE course_id = 103;
```
Without `WHERE`, all rows are deleted but the table remains.

## DELETE vs TRUNCATE vs DROP

| Command | Rows removed | Table structure retained | WHERE |
|---|---|---|---|
| DELETE | Selected or all | Yes | Yes |
| TRUNCATE | All | Yes | No |
| DROP | All, with table | No | No |

### MySQL notes
- `DELETE` can be rolled back before commit when used in a transaction with a transactional table.
- `TRUNCATE` and `DROP` cause implicit commits in MySQL.
- `TRUNCATE` typically resets an `AUTO_INCREMENT` counter.
- `TRUNCATE` does not activate DELETE triggers.
- Check the target table carefully before destructive statements.
