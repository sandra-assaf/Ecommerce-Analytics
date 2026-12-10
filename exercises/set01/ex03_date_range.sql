SELECT
MIN(event_time) AS "Earliest event",
MAX(event_time) AS "Latest event"
from events;
