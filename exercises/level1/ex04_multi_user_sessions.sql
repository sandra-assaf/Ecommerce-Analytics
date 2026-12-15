SELECT user_session, COUNT(DISTINCT user_id)
FROM events
WHERE user_session IS NOT NULL
GROUP BY user_session
HAVING COUNT(DISTINCT user_id) > 1;

SELECT COUNT(*) AS multi_user_sessions
FROM
(SELECT user_session
FROM events
WHERE user_session IS NOT NULL
GROUP BY user_session
HAVING COUNT(DISTINCT user_id) > 1) AS MultiTable;
