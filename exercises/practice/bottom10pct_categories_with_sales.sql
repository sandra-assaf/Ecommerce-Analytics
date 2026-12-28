SELECT category_id,
       COUNT(DISTINCT user_session) FILTER (WHERE event_type = 'purchase') AS number_of_orders,
       COALESCE(ROUND((SUM(price) FILTER (WHERE event_type = 'purchase')),2),0)  AS revenue_amount
FROM cleaned_events
GROUP BY category_id
HAVING revenue_amount > 0
QUALIFY NTILE(10) OVER (ORDER BY revenue_amount ASC) = 1;
