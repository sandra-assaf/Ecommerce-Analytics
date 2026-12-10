SELECT COUNT(*) AS "Events with no category" FROM events
WHERE category_code IS NULL;
