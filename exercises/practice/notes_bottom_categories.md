# Bottom 10% of categories by revenue

Data: `cleaned_events`, October 2019 to February 2020, all months together.

## What I found (2026-12-23)

I ranked all categories by purchase revenue, counting no sales as 0, and took the bottom 10%. Every category in the result had 0 revenue.

```sql
SELECT category_id,
       COUNT(DISTINCT user_session) FILTER (WHERE event_type = 'purchase') AS number_of_orders,
       COALESCE(ROUND((SUM(price) FILTER (WHERE event_type = 'purchase')),2),0)  AS revenue_amount
FROM cleaned_events
GROUP BY category_id
QUALIFY NTILE(10) OVER (ORDER BY revenue_amount ASC) = 1;
```

## Was that the full list? No

If prices of 0 are kept, 57 of 525 categories had no sales. With only prices above 0, it is 55 of 523. Either way a 10% bucket only holds 53. They all tie at 0, so which ones got left out was arbitrary. That's why I split it into two queries.

## Results of the split

- [x] **All categories that had no sales:** 55 or 57, depending on whether `cleaned_events` keeps prices of 0 (to confirm). Query saved in `categories_no_purchases.sql`.
- [x] **Bottom 10% of the categories with at least one sale:** 47 of 468. Revenue runs from 3.27 to 161.50 per category over five months, about 2,780 in total. Six of them had a single order, and one had 107.

```sql
SELECT category_id,
       COUNT(DISTINCT user_session) FILTER (WHERE event_type = 'purchase') AS number_of_orders,
       COALESCE(ROUND((SUM(price) FILTER (WHERE event_type = 'purchase')),2),0)  AS revenue_amount
FROM cleaned_events
GROUP BY category_id
HAVING revenue_amount > 0
QUALIFY NTILE(10) OVER (ORDER BY revenue_amount ASC) = 1;
```

These figures were calculated from the CSV files with exact duplicates and negative prices removed, not from the `cleaned_events` view itself.
