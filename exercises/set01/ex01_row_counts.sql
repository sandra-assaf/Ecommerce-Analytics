SELECT COUNT(*) FROM events;

SELECT event_type AS "Event type",
COUNT(event_type) AS Instances
FROM events
GROUP BY event_type;
