SELECT product_id,
      COUNT(*) FILTER (WHERE event_type = 'purchase') AS number_of_units_sold,
      COUNT(DISTINCT user_session) FILTER (WHERE event_type = 'purchase') AS number_of_orders,
      COALESCE(ROUND((SUM(price) FILTER (WHERE event_type = 'purchase')),2),0)  AS revenue_amount,
      monthname(DATE_TRUNC('month', event_time)) AS month
FROM cleaned_events 
GROUP BY product_id, month
QUALIFY NTILE(10) OVER (PARTITION BY month ORDER BY number_of_units_sold DESC) = 1;
