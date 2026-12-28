
SELECT category_id,
       COUNT(*) AS total_rows,
       COUNT(category_code) AS rows_with_code
FROM events
GROUP BY category_id
HAVING total_rows > rows_with_code AND rows_with_code != 0;
