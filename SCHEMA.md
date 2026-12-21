# Database: `analytics.duckdb`

## Table: `events`

One row per user action on a cosmetics shop, October 2019 to February 2020 (UTC, five months). About 20.7 million rows.

| column | type | meaning | watch out for |
|---|---|---|---|
| `event_time` | TIMESTAMP | When the action happened (UTC) | Exact date and time; truncate it to group by day or hour |
| `event_type` | VARCHAR | What the user did | Find the possible values yourself (Exercise 1) |
| `product_id` | BIGINT | Product the action was on | Repeats once per event |
| `category_id` | BIGINT | Numeric category ID | No readable name |
| `category_code` | VARCHAR | Readable category path, e.g. `appliances.environment.vacuum` | Mostly NULL |
| `brand` | VARCHAR | Product brand, e.g. `runail` | Often NULL |
| `price` | DOUBLE | Product price at the time of the event | Some rows are zero or negative; only means money spent on purchase rows |
| `user_id` | BIGINT | Who did it (same all month) | One user can have many sessions |
| `user_session` | VARCHAR | ID of one browsing visit | A few rows have NULL |

## Notes

- No `quantity` column: one purchase row = one item bought.
- Revenue only comes from purchase rows.
- `COUNT(column)` skips NULLs; `COUNT(*)` counts every row.
