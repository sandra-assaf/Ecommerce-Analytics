SELECT product_id,
      COUNT(DISTINCT user_session) FILTER (WHERE event_type = 'view') AS number_of_views,
      COALESCE (COUNT(DISTINCT user_session) FILTER (WHERE event_type = 'purchase'),0) AS number_of_purchases,
      number_of_purchases/number_of_views AS vpr,
      ROUND (vpr, 2) AS view_purchase_ratio
FROM cleaned_events 
GROUP BY product_id
HAVING number_of_views >= 100
QUALIFY NTILE(10) OVER (ORDER BY vpr DESC) = 1
ORDER BY vpr DESC;
