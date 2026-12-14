# Composite Primary Keys in Join Tables

## Schema

```sql
CREATE TABLE users_countries (
  country_id INTEGER NOT NULL,
  user_id INTEGER NOT NULL,
  PRIMARY KEY (country_id, user_id),
  FOREIGN KEY (country_id) REFERENCES countries (id),
  FOREIGN KEY (user_id) REFERENCES users (id)
);
```

## Data Visualization (`users_countries`)

| country_id | user_id | Status | Reason |
| :--- | :--- | :--- | :--- |
| `1` | `100` | Allowed | Valid relationship |
| `1` | `101` | Allowed | `country_id` can repeat |
| `2` | `100` | Allowed | `user_id` can repeat |
| `1` | `100` | **Rejected** | Duplicate pair violates `PRIMARY KEY` |
| `NULL`| `102` | **Rejected** | Violates `NOT NULL` |

## Key Concepts

### 1. What a Composite Primary Key Does
- Uses two or more existing columns together as the primary key.
- Ensures the unique combination of the columns identifies each record.
- Allows individual values to appear multiple times across different rows, but blocks identical combinations.

### 2. Composite Key vs. Surrogate `id`
- **Surrogate `id` problem**: Adding an auto-incrementing `id` alone permits duplicate rows (e.g., two distinct rows with different IDs both linking user `100` to country `1`).
- **Composite key benefit**: Naturally prevents duplicate relationships and avoids the disk and memory overhead of an unused `id` column and index.

### 3. Impact on 3NF
- Adding a surrogate `id` does not guarantee 3NF.
- In a pure join table where all columns form the composite primary key, there are zero non-key columns, meaning 3NF is automatically satisfied.