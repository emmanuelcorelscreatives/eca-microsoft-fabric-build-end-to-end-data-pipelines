-- Expected: zero rows before claiming the amount comparison complete.
SELECT 'source' AS side, reporting_date, store_id FROM daily_sales_ready WHERE net_amount IS NULL
UNION ALL
SELECT 'target', reporting_date, store_id FROM daily_sales WHERE net_amount IS NULL;
