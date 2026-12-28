
SELECT monthname(DATE_TRUNC('month', event_time)) AS month,
       category_id,
       ROUND(SUM(price), 2) AS categ_revenue
FROM cleaned_events
WHERE event_type = 'purchase'
GROUP BY month, category_id
QUALIFY NTILE(10) OVER (PARTITION BY month ORDER BY SUM(price) DESC) = 1
ORDER BY month, categ_revenue DESC;
