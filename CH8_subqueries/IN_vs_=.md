## `IN` vs `=`
IN is not required specifically for "mapping" tables together.

IN is used because the inner query returns a list of values (even if that list happens to have only one match, or could have multiple matches like David, David Jr., etc.).

If you know the subquery will only return a single value, = works just as well:
```sql
WHERE user_id = (SELECT id FROM users WHERE name = 'David')
```
Use IN when the subquery can return multiple rows; use = when it returns exactly one row and one column.