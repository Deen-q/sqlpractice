
- IIF() is only supported by SQLite (and SQL Server), but not PostgreSQL and MySQL
- instead use the `CASE WHEN END` syntax
- IMPORTANT: the `AS` (which creates an "alias") at the end creates a new column, but only exists for duration of the query
- ...as in, it would be a `discount_percent` column immediately after `is_admin`


## `users` table

| column       | type    | notes                  |
|--------------|---------|------------------------|
| id           | INTEGER | primary key            |
| name         | TEXT    | required               |
| age          | INTEGER | required               |
| country_code | TEXT    | required, e.g. `'CA'`  |
| username     | TEXT    | required, unique       |
| password     | TEXT    | required               |
| is_admin     | BOOLEAN | can be NULL            |

### Sample rows

| id | name   | age | country_code | username | is_admin |
|----|--------|-----|--------------|----------|----------|
| 1  | David  | 34  | US           | DavidDev | false    |
| 3  | John   | 57  | CA           | Jjdev21  | false    |
| 12 | Marta  | 55  | US           | Marta55  | false    |

Password is ignored for sake of ease

### Schema

```sql
CREATE TABLE users (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  age INTEGER NOT NULL,
  country_code TEXT NOT NULL,
  username TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  is_admin BOOLEAN
);
```