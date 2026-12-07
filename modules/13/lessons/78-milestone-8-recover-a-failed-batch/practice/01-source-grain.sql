-- Expected: zero rows. Scope: day/store snapshot example only.
SELECT reporting_date, store_id, COUNT(*) AS rows_at_grain
FROM daily_sales_ready
GROUP BY reporting_date, store_id
HAVING COUNT(*) > 1 OR reporting_date IS NULL OR store_id IS NULL;
