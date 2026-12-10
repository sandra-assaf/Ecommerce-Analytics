SELECT CAST(SUM(price) AS DECIMAL(10, 2)) AS "Total revenue"
FROM events
WHERE event_type = 'purchase';
