-- Lesson44 schema continuation. Read-only endpoint queries.
-- Assumes the same Completed-only policy as the lesson44 writer.
SELECT 'included_silver' AS table_name, COUNT(*) AS row_count, SUM(net_amount) AS total_net_amount
FROM dbo.validated_order_lines WHERE order_status = 'Completed'
UNION ALL
SELECT 'gold_daily_sales', COUNT(*), SUM(net_sales) FROM dbo.gold_daily_sales
UNION ALL
SELECT 'gold_product_performance', COUNT(*), SUM(net_sales) FROM dbo.gold_product_performance
UNION ALL
SELECT 'gold_store_performance', COUNT(*), SUM(net_sales) FROM dbo.gold_store_performance;
