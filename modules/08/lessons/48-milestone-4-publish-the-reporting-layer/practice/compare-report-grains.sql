-- Read-only lesson 44 schema check. Use one stable silver/gold snapshot.
-- Returns mismatched row signatures and their multiplicities, not just totals.
WITH eligible AS (
    SELECT reporting_date, order_id, product_id, store_id, quantity, net_amount
    FROM dbo.validated_order_lines WHERE order_status = 'Completed'
), expected AS (
    SELECT 'daily' AS report, reporting_date, CAST(NULL AS varchar(200)) AS member_key,
           COUNT(*) AS order_lines, COUNT(DISTINCT order_id) AS orders,
           SUM(quantity) AS units_sold, SUM(net_amount) AS net_sales
    FROM eligible GROUP BY reporting_date
    UNION ALL
    SELECT 'product', reporting_date, product_id, COUNT(*), COUNT(DISTINCT order_id),
           SUM(quantity), SUM(net_amount)
    FROM eligible GROUP BY reporting_date, product_id
    UNION ALL
    SELECT 'store', reporting_date, store_id, COUNT(*), COUNT(DISTINCT order_id),
           SUM(quantity), SUM(net_amount)
    FROM eligible GROUP BY reporting_date, store_id
), actual AS (
    SELECT 'daily' AS report, reporting_date, CAST(NULL AS varchar(200)) AS member_key,
           order_lines, orders, units_sold, net_sales FROM dbo.gold_daily_sales
    UNION ALL
    SELECT 'product', reporting_date, product_id, order_lines, orders, units_sold, net_sales
    FROM dbo.gold_product_performance
    UNION ALL
    SELECT 'store', reporting_date, store_id, order_lines, orders, units_sold, net_sales
    FROM dbo.gold_store_performance
), signatures AS (
    SELECT report, reporting_date, member_key, order_lines, orders, units_sold, net_sales,
           1 AS expected_copy, 0 AS actual_copy FROM expected
    UNION ALL
    SELECT report, reporting_date, member_key, order_lines, orders, units_sold, net_sales,
           0, 1 FROM actual
)
SELECT report, reporting_date, member_key, order_lines, orders, units_sold, net_sales,
       SUM(expected_copy) AS expected_copies, SUM(actual_copy) AS actual_copies
FROM signatures
GROUP BY report, reporting_date, member_key, order_lines, orders, units_sold, net_sales
HAVING SUM(expected_copy) <> SUM(actual_copy)
ORDER BY report, reporting_date, member_key, expected_copies DESC;
