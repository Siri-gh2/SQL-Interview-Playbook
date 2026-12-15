# Day 16 — Notes and Key Learnings

## Wildcard patterns

| Pattern | Meaning |
|---|---|
| `'A%'` | Starts with A |
| `'%A'` | Ends with A |
| `'%A%'` | Contains A |
| `'____'` | Exactly 4 characters |
| `'_r%'` | Second character is r |
| `'___%'` | At least 3 characters |

## Key learnings
1. `%` matches zero or more characters.
2. `_` matches exactly one character.
3. Use `AND` when every condition must be satisfied.
4. Use `OR` when either condition can be satisfied.
5. `LIKE` case sensitivity depends on column collation.

## Q4 result
`LIKE '____'` matches exactly four characters. Only **Arun** matches in the supplied data; Anu has three characters.

## Q8 expected output

| emp_name | department | salary |
|---|---|---:|
| Arun | IT | 60000 |

## Completion
- Questions completed: 8/8
- Challenge progress: 16/21 days
- Guided questions completed: 128
- Next topic: Day 17 — UNION and UNION ALL
