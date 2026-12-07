-- Expected: zero rows. Run both directions; do not omit unexpected target rows.
SELECT reporting_date, store_id, net_amount FROM daily_sales
EXCEPT
SELECT reporting_date, store_id, net_amount FROM daily_sales_ready;
