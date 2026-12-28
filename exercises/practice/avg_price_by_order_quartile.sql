SELECT order_group,
       ROUND(AVG(price_Q), 2) AS avg_price
FROM (
  SELECT AVG(price) AS price_Q,
         NTILE(4) OVER (ORDER BY COUNT(DISTINCT user_session)) AS order_group
  FROM cleaned_events
  WHERE event_type = 'purchase'
  GROUP BY product_id
)
GROUP BY order_group
ORDER BY order_group;
