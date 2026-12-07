SELECT *,
  CASE
    WHEN age > 55 OR country_code = 'CA' THEN 10
    ELSE 0
  END AS discount_percent
FROM users;