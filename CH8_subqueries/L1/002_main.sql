SELECT *
FROM transactions
WHERE user_id IN (
  SELECT id
  FROM users
  WHERE name LIKE 'David%'
)

-- preview tables.md, then see the comments below the tables for more info!