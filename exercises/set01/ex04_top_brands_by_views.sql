SELECT brand AS Brand, COUNT(event_type) AS "Number of views"
FROM events
WHERE brand IS NOT NULL AND event_type='view'
GROUP BY brand
ORDER BY COUNT(event_type) DESC LIMIT 10;
