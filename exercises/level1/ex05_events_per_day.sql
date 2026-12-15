SELECT DATE(event_time) AS recorded_date, COUNT(*) AS event_numbers
FROM events
GROUP BY DATE(event_time)
ORDER BY DATE(event_time) ASC;

--are any days missing?
SELECT 31 - COUNT(DISTINCT DATE(event_time)) AS missing_dates
FROM events;

WITH events_per_day AS (
SELECT DATE(event_time) AS recorded_date, COUNT(*) AS event_numbers
FROM events
GROUP BY DATE(event_time)
ORDER BY event_numbers ASC),

q1_value AS (
SELECT MAX(event_numbers) AS q1
FROM (SELECT event_numbers, NTILE(4) OVER (ORDER BY event_numbers) AS bucket1
      FROM events_per_day) AS quartiled_values
WHERE bucket1 = 1
),

q3_value AS (
SELECT MAX(event_numbers) AS q3
FROM (SELECT event_numbers, NTILE(4) OVER (ORDER BY event_numbers) AS bucket3
      FROM events_per_day) AS quartiled_values2
WHERE bucket3 = 3
)


SELECT recorded_date, event_numbers
FROM events_per_day
WHERE event_numbers > (SELECT q3 FROM q3_value) + 1.5 * ((SELECT q3 FROM q3_value) - (SELECT q1 FROM q1_value))
   OR event_numbers < (SELECT q1 FROM q1_value) - 1.5 * ((SELECT q3 FROM q3_value) - (SELECT q1 FROM q1_value));
