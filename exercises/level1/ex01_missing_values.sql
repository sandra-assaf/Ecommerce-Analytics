SELECT COUNT(*)-COUNT(event_time) AS "Number of NULL event times",
COUNT(*)-COUNT(event_type) AS "Number of NULL event types",
COUNT(*)-COUNT(product_id) AS "Number of NULL product ids",
COUNT(*)-COUNT(category_id) AS "Number of NULL categ ids",
COUNT(*)-COUNT(brand) AS "Number of NULL brands",
COUNT(*)-COUNT(price) AS "Number of NULL prices",
COUNT(*)-COUNT(user_id) AS "Number of NULL user ids",
COUNT(*)-COUNT(user_session) AS "Number of NULL user sessions",
COUNT(*)-COUNT(category_code) AS "Number of NULL categ codes"
FROM events;
