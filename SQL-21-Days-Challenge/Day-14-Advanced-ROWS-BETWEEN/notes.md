# Day 14 — Practice Notes

## Completion
- Guided questions completed: 8/8
- Topic: Advanced `ROWS BETWEEN`

## Key takeaways
1. `UNBOUNDED PRECEDING` starts the frame at the first row in the partition.
2. `UNBOUNDED FOLLOWING` ends the frame at the last row in the partition.
3. A centered frame such as `1 PRECEDING AND 1 FOLLOWING` uses the previous, current, and next rows where available.
4. A forward-looking frame such as `CURRENT ROW AND 2 FOLLOWING` includes the current row and up to two future rows.
5. `PARTITION BY department` resets the calculation for each department.
6. `2 PRECEDING AND 1 FOLLOWING` includes at most four rows.
7. Multiple window functions can be calculated in the same `SELECT`, each with its own frame.

## Expected results

### Q1 — Running total per employee
- Ravi: 100, 250, 450, 570
- Priya: 180, 400, 560, 800

### Q2 — Remaining total per employee
- Ravi: 570, 470, 320, 120
- Priya: 800, 620, 400, 240

### Q3 — Centered moving average
- Ravi: 125.00, 150.00, 156.67, 160.00
- Priya: 200.00, 186.67, 206.67, 200.00

### Q4 — Current row + next two rows
- Ravi: 450, 470, 320, 120
- Priya: 560, 620, 400, 240

### Q5 — Department running total
- HR: 180, 400, 560, 800
- IT: 100, 250, 450, 570

### Q6 — Department 3-row moving average
- HR: 180.00, 200.00, 186.67, 206.67
- IT: 100.00, 125.00, 150.00, 156.67

### Q7 — Two preceding + current + one following
- Ravi: 450, 570, 570, 470
- Priya: 560, 800, 620, 620

### Q8 — Three calculations together
- Ravi running total: 100, 250, 450, 570
- Ravi remaining total: 570, 470, 320, 120
- Ravi moving average: 100.00, 125.00, 175.00, 160.00
- Priya running total: 180, 400, 560, 800
- Priya remaining total: 800, 620, 400, 240
- Priya moving average: 180.00, 200.00, 190.00, 200.00

## Practice vs mastery
All eight questions were solved correctly during guided practice. This confirms guided application, not guaranteed independent mastery. Reattempt the queries later without looking at the reference solutions.
