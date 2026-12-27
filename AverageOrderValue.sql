SELECT 
    COUNT(DISTINCT transaction_id) AS total_orders,
    SUM(transaction_qty) AS total_units_sold,
    SUM(total_revenue) AS total_revenue,
    CAST(SUM(total_revenue) / COUNT(DISTINCT transaction_id) AS DECIMAL(10, 2)) AS avg_order_value
FROM vw_coffee_sales;
