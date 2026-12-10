SELECT
COUNT(DISTINCT user_id) AS "No of distinct users",
COUNT(DISTINCT user_session) AS "No of distinct sessions" 
FROM events;
