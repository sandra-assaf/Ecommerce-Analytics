SELECT category_id ,
      brand,
      ROUND((SUM(price)),2)  AS revenue_amount
FROM cleaned_events 
WHERE event_type = 'purchase' AND brand IS NOT NULL
GROUP BY brand, category_id
QUALIFY RANK() OVER (PARTITION BY category_id ORDER BY revenue_amount DESC) <= 3
ORDER BY category_id, revenue_amount DESC;
