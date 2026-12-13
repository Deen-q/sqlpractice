# Many to Many

## Core Idea

A many-to-many relationship means many rows in one table can link to many rows in another. Users can have many countries, and countries can have many users.

Use a joining table to store the links.

## Schema

```sql
CREATE TABLE countries (
  id INTEGER PRIMARY KEY,
  country_code TEXT,
  name TEXT
);

CREATE TABLE users_countries (
  country_id INTEGER,
  user_id INTEGER,
  UNIQUE (country_id, user_id),
  FOREIGN KEY (country_id) REFERENCES countries (id),
  FOREIGN KEY (user_id) REFERENCES users (id)
);
```

- `UNIQUE (country_id, user_id)` applies to the pair. A single number can repeat, but the same pair cannot.

## Visualising the UNIQUE Pair Rule

Rows are `country_id`, columns are `user_id`. An `X` marks a stored pair:

```
              user_id
              1    2    3
country 1     X    X    .
country 2     .    X    X
country 3     .    .    X
country 4     .    .    X
```

- Row 1 has two `X`s: country 1 is linked to two different users. Allowed.
- Column 2 has two `X`s: user 2 is linked to two different countries. Allowed.
- Each cell holds at most one `X`. Inserting `(1, 1)` again fails with `UNIQUE constraint failed`.

## Why Not Put `user_id` in `countries`?

A one-to-many design (`countries.user_id`) duplicates country data:

```
countries
id | country_code | name           | user_id
1  | US           | United States  | 1      -- David
2  | US           | United States  | 2      -- Sam
```

- Name and code are stored once per user.
- Updating the US name means changing every US row. Missing one leaves conflicting names.

The joining table fixes this:

```
countries
id | country_code | name
1  | US           | United States

users_countries
country_id | user_id
1          | 1        -- David
1          | 2        -- Sam
```

- The US record exists once. One update changes it for everyone.

## Storage Trade-off

- The main goal is avoiding duplicated data. Lower storage is a side effect.
- With 1,000,000 US users, the joining table stores one country text row plus 1,000,000 rows of two small integers, such as `(1, 1)`.
- The one-to-many design repeats `'US'` and `'United States'` for each of those users.
- For very small datasets, the extra table can use slightly more space.
- Exact sizes depend on how SQLite stores data, so treat this as a general pattern.