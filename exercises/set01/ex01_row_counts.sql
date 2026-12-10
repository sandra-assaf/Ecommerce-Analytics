SELECT COUNT(*) from events;

SELECT event_type as 'Event type', COUNT(event_type) AS Instances
FROM events,
GROUP by(event_type);
