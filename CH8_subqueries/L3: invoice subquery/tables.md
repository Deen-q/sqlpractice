## users (small version)

| id | name   | is_admin |
|----|--------|----------|
| 1  | David  | 0        |
| 4  | Ram    | 0        |
| 5  | Hunter | 1        |
| 2  | Samantha | 0      |

## transactions (small version)

| id | sender_id | note                | was_successful |
|----|-----------|---------------------|----------------|
| 1  | 4         | June Invoice        | 1              |
| 3  | 2         | Car problems        | 0              |
| 4  | 5         | Franchise Tax       | 1              |
| 13 | 1         | Landscaping Invoice | 1              |

For ease of use, have this file (in preview mode) opened up next to 002_main.sql.

The breakdown:

- The subquery filters transactions by note and returns only the sender_id column, giving a list of user ids. 
- The outer query uses IN to keep users whose id appears in that list. 
- is_admin = 0 then removes admins from the result.