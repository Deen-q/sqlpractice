-- run select * on people that match xyz conditions
SELECT *
FROM users
WHERE id IN (
  SELECT sender_id
  FROM transactions -- filters transactions by note
  WHERE note LIKE '%tax%' OR note LIKE '%invoice%'
) AND is_admin = 0

-- SELECT sender_id returns say, (4, 10, 5, 1, 14, 15, 16, 8)
-- returns/passes it to the outer query, which keeps only these users by their ids
-- then finally, the admins are removed at the very end

-- find notes, collect their sender_id's, send those (as user ids) to the outer query!
-- see tables.md for more