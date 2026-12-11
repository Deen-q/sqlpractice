### `users`

| id | name | age | country_code | username | password | is_admin |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | David | 34 | US | DavidDev | insertPractice | false |
| 2 | Samantha | 29 | BR | Sammy93 | addingRecords! | false |
| 3 | John | 39 | CA | Jjdev21 | welovebootdev | false |

### `transactions`

| id | user_id | recipient_id | sender_id | note | amount | was_successful |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 1 | NULL | 4 | Testing transaction! | 10.50 | true |
| 2 | 1 | 10 | NULL | Thanks for lunch! | 9.56 | true |
| 3 | 1 | NULL | 2 | Car problems | 256.21 | false |


## Breakdown
1) The database executes the inner query on the users table:
```sql 
SELECT id FROM users WHERE name LIKE 'David%'
```
- Looks up the row where `name` starts with `'David'` and extracts the `id`
- In this db, that returns the value `1` (or a list containing `(1)`)
2) The outer query uses that result, effectively becoming:
```sql 
SELECT * FROM transactions WHERE user_id IN (1);
```
- the db scans `transactions` and grabs every row where `user_id` matches that `1`
