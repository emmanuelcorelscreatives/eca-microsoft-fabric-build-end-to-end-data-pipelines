-- Expected: zero rows. A NULL key is not a valid reporting identity.
SELECT reporting_date, store_id, COUNT(*) AS rows_at_grain
FROM daily_sales
GROUP BY reporting_date, store_id
HAVING COUNT(*) > 1 OR reporting_date IS NULL OR store_id IS NULL;
