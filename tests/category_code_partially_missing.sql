-- Data test: no category_id should have a category_code on some rows and NULL on others.
-- Expected result: 0 rows. Any rows returned are category_ids with partially missing codes.
-- Last checked: 2026-12-21, on events (Oct 2019 to Feb 2020): 0 rows.

SELECT category_id,
       COUNT(*) AS total_rows,
       COUNT(category_code) AS rows_with_code
FROM events
GROUP BY category_id
HAVING total_rows > rows_with_code AND rows_with_code != 0;
