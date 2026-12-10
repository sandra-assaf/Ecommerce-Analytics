SELECT AVG(COALESCE(view_no, 0)) AS avg_views_per_buyer
FROM
(SELECT user_id, COUNT(event_type) AS view_no
FROM events
WHERE event_type='view'
GROUP BY user_id) AS Views
RIGHT JOIN
(SELECT user_id, COUNT(event_type) AS purchase_no
FROM events
WHERE event_type='purchase'
GROUP BY user_id) AS Purchases
ON Purchases.user_id=Views.user_id;
