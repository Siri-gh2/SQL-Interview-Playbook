# Day 21 — Notes

## Key syntax
- Create: `CREATE PROCEDURE ... BEGIN ... END`
- Execute: `CALL procedure_name(...)`
- Remove: `DROP PROCEDURE IF EXISTS procedure_name`
- Use `DELIMITER //` while defining a procedure in MySQL Workbench; restore `DELIMITER ;` afterward.

## Parameter modes
- `IN`: input only.
- `OUT`: output only.
- `INOUT`: input and output.

## Variables and conditions
- Declare local variables immediately after `BEGIN`.
- Assign query results with `SELECT ... INTO`.
- Assign or update values with `SET`.
- Close an IF block with `END IF;`.

## Original dataset checks
- IT: Arun 60000, Rahul 75000, Anu 52000.
- HR: Priya 45000, Kiran 40000.
- Sales: Sneha 50000, Vikram 70000.
- Finance: Meera 85000.
- IT report: employee count = 3; average salary = 62333.33.

## Execution cautions
1. `schema.sql` drops and recreates the practice table. Use a practice schema.
2. `add_employee(9, ...)` succeeds once. Repeating ID 9 causes a duplicate primary-key error; use another unused ID or reset the table.
3. `check_salary_status` assumes the employee ID exists. Production code should explicitly handle a missing employee.
4. Creating a procedure does not execute it; use `CALL` to test it.
5. Drop an existing procedure before recreating it.

## Completion
The 21-day guided sequence is complete: 21/21 days and 168/168 guided questions. This is guided completion, not proof of independent mastery. A mixed-topic assessment with unfamiliar data is the next useful test.
