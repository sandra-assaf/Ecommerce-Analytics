# Notes on the `cleaned_events` view

## Category codes: no filling in needed (checked 2026-12-21)

**Question:** when `category_code` is missing, can it be filled in from other rows with the same `category_id`?

**Check:** I looked for any `category_id` that has a code on some rows and NULL on others, in `events` (October 2019 to February 2020). The query is saved in `tests/category_code_partially_missing.sql`.

**Result:** 0 rows. Every `category_id` either has a code on all of its rows or on none of them.

**Decision:** `cleaned_events` doesn't need to fill in category codes, because there is nothing to fill them from. The missing ones stay NULL.

Rerun the test if new data is loaded.
