# Day 13 — Moving Average and Rolling Sum

## Moving average
Calculates the average over a window of rows relative to the current row.

```sql
AVG(amount) OVER (
    ORDER BY sale_id
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
)
```
This includes the current row and up to two preceding rows.

## Rolling sum
Calculates the total over a moving window.

```sql
SUM(amount) OVER (
    ORDER BY sale_id
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
)
```

## Window-frame boundaries
- `2 PRECEDING`: two rows before the current row.
- `3 PRECEDING`: three rows before the current row.
- `CURRENT ROW`: the current row.
- `2 FOLLOWING`: two rows after the current row.
- `UNBOUNDED PRECEDING`: from the first row in the partition.

Examples:
```sql
-- Current row + previous two rows
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW

-- Current row + next two rows
ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING

-- Current row + previous three rows
ROWS BETWEEN 3 PRECEDING AND CURRENT ROW
```

## PARTITION BY
`PARTITION BY` creates separate groups for the window calculation. The calculation restarts for each group.

```sql
AVG(amount) OVER (
    PARTITION BY region
    ORDER BY sale_date
    ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
)
```

## Important distinction
`ROWS` counts physical rows in the ordered result, not calendar days. If dates are missing, a three-row frame does not necessarily represent three consecutive calendar days. Use a deterministic ordering such as `ORDER BY sale_date, sale_id` if dates can tie.
