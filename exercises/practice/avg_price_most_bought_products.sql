SELECT ROUND(AVG(avg_price),2)
FROM (
SELECT AVG(price) AS avg_price, 
COUNT(DISTINCT user_session)  AS number_of_orders
FROM cleaned_events 
WHERE event_type = 'purchase'
GROUP BY product_id
QUALIFY NTILE(10) OVER (ORDER BY number_of_orders DESC) = 1);
