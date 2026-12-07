-- Expected: zero rows. Add other business columns if your snapshot has them.
SELECT reporting_date, store_id, net_amount FROM daily_sales_ready
EXCEPT
SELECT reporting_date, store_id, net_amount FROM daily_sales;
