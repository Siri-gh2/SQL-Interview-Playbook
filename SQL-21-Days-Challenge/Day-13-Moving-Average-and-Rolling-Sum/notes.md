# Day 13 — Practice Notes

## Completion
- Guided questions completed: 8/8
- Topic: Moving Average and Rolling Sum

## Key takeaways
1. `AVG()` with a window frame calculates a moving average.
2. `SUM()` with a window frame calculates a rolling sum.
3. `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW` means up to three rows.
4. `ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING` means the current row plus up to two following rows.
5. `PARTITION BY region` restarts the calculation independently for each region.
6. At the beginning or end, a frame can contain fewer than its maximum number of rows.
7. `ROWS` counts rows, not calendar-day intervals.

## Expected results

### Q1 — 3-row moving average
100.00, 110.00, 100.00, 116.67, 143.33, 173.33, 196.67, 193.33

### Q2 — 3-row rolling sum
100, 220, 300, 350, 430, 520, 590, 580

### Q3 — 5-row moving average
100.00, 110.00, 100.00, 112.50, 130.00, 144.00, 164.00, 186.00

### Q4 — Current row + next two rows
300, 350, 430, 520, 590, 580, 410, 190

### Q5 — 4-row moving average
100.00, 110.00, 100.00, 112.50, 137.50, 150.00, 185.00, 195.00

### Q6 — 4-row rolling sum
100, 220, 300, 450, 550, 600, 740, 780

### Q7 — 2-row moving average per region
- North: 100, 150, 250
- South: 150, 200, 300

## Practice vs mastery
All eight questions were solved correctly during guided practice. This demonstrates successful guided application, not guaranteed independent mastery. Reattempt the questions later without consulting the reference solutions.
