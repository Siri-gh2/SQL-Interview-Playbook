# Day 14 — Advanced ROWS BETWEEN

Day 14 builds on basic window frames by using unbounded boundaries, forward-looking frames, centered windows, partitions, and multiple window calculations.

## 1. UNBOUNDED PRECEDING — running total

```sql
SUM(amount) OVER (
    PARTITION BY employee
    ORDER BY sale_date
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
)
```

Starts at the first row in the current partition and accumulates through the current row.

## 2. UNBOUNDED FOLLOWING — remaining total

```sql
SUM(amount) OVER (
    PARTITION BY employee
    ORDER BY sale_date
    ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
)
```

Starts at the current row and includes every remaining row through the end of the current partition.

## 3. Centered moving window

```sql
AVG(amount) OVER (
    PARTITION BY employee
    ORDER BY sale_date
    ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
)
```

Includes one previous row, the current row, and one following row where available.

## 4. Forward-looking frame

```sql
SUM(amount) OVER (
    PARTITION BY employee
    ORDER BY sale_date
    ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING
)
```

Includes the current row and up to two following rows.

## 5. Department-wise calculation

```sql
SUM(amount) OVER (
    PARTITION BY department
    ORDER BY sale_date
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
)
```

The calculation restarts for each department. `PARTITION BY employee` would instead restart for each employee.

## 6. Combining PRECEDING and FOLLOWING

```sql
SUM(amount) OVER (
    PARTITION BY employee
    ORDER BY sale_date
    ROWS BETWEEN 2 PRECEDING AND 1 FOLLOWING
)
```

Includes up to two previous rows, the current row, and one following row — at most four rows.

## 7. Multiple window calculations

A single `SELECT` can contain several window functions, each with its own frame:

```sql
SELECT
    employee,
    sale_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total,
    SUM(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
    ) AS remaining_total,
    AVG(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date
        ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
    ) AS moving_avg
FROM employee_sales;
```

## Important notes
- `PARTITION BY` divides rows into independent groups; each window calculation restarts for each group.
- `ROWS` counts rows in the ordered partition, not calendar-day intervals.
- At partition boundaries, a frame may contain fewer rows than its maximum size.
- If the ordering column can contain ties, add a unique tie-breaker such as `ORDER BY sale_date, sale_id` for deterministic row order.
